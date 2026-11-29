"""End-to-end build pipeline for a single Vibe Composing piece."""

from __future__ import annotations

import argparse
import ast
import datetime as dt
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET
from pathlib import Path
from typing import Any

REPO_ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO_ROOT / "scripts"))

from calc_metrics import (  # noqa: E402
    DEFAULT_ENV_PATH,
    DEFAULT_PRICING_PATH,
    DEFAULT_RATES_PATH,
    analyze_midi,
    calculate_ai_cost,
    estimate_environmental_impact,
    estimate_human_composer,
    load_json,
    resolve_model_pricing,
)
from convert_musicxml import convert_musicxml  # noqa: E402
from fetch_soundfont import resolve_soundfont  # noqa: E402

PDF_SETTINGS_ILY = REPO_ROOT / "shared" / "ly" / "pdf_settings.ily"
SCROLL_SETTINGS_ILY = REPO_ROOT / "shared" / "ly" / "scroll_settings.ily"
SHARED_PY_DIR = REPO_ROOT / "shared" / "python"


def _run(cmd: list[str], cwd: Path | None = None, env: dict[str, str] | None = None) -> subprocess.CompletedProcess[str]:
    result = subprocess.run(
        cmd,
        cwd=str(cwd) if cwd else None,
        env=env,
        capture_output=True,
        text=True,
        check=False,
    )
    if result.returncode != 0:
        raise RuntimeError(
            f"Command failed ({result.returncode}): {' '.join(cmd)}\n"
            f"--- STDOUT ---\n{result.stdout}\n"
            f"--- STDERR ---\n{result.stderr}"
        )
    return result


def _discover_scripts(piece_dir: Path, existing_scripts: list[str] | None = None) -> list[str]:
    """Discover piece-local scripts/*.py and any imported shared vibe_lib/*.py modules."""
    discovered: list[str] = []

    def _add(rel_path: str) -> None:
        if rel_path not in discovered:
            discovered.append(rel_path)

    for entry in existing_scripts or []:
        _add(entry)

    local_scripts_dir = piece_dir / "scripts"
    py_files: list[Path] = []
    if local_scripts_dir.is_dir():
        for py_file in sorted(local_scripts_dir.glob("*.py")):
            py_files.append(py_file)
            _add(f"scripts/{py_file.name}")

    # Scan AST imports for shared vibe_lib modules
    for py_file in py_files:
        try:
            tree = ast.parse(py_file.read_text(encoding="utf-8"))
        except SyntaxError:
            continue
        for node in ast.walk(tree):
            if isinstance(node, ast.ImportFrom) and node.module:
                if node.module == "vibe_lib":
                    init_file = SHARED_PY_DIR / "vibe_lib" / "__init__.py"
                    if init_file.is_file():
                        _add("shared/python/vibe_lib/__init__.py")
                    # Also include submodules imported via __init__.py if lily is referenced
                    lily_file = SHARED_PY_DIR / "vibe_lib" / "lily.py"
                    if lily_file.is_file():
                        _add("shared/python/vibe_lib/lily.py")
                elif node.module.startswith("vibe_lib."):
                    sub = node.module.split(".", 1)[1].replace(".", "/")
                    candidate = SHARED_PY_DIR / "vibe_lib" / f"{sub}.py"
                    if candidate.is_file():
                        _add(f"shared/python/vibe_lib/{sub}.py")
            elif isinstance(node, ast.Import):
                for alias in node.names:
                    if alias.name == "vibe_lib":
                        for candidate_name in ("__init__.py", "lily.py"):
                            if (SHARED_PY_DIR / "vibe_lib" / candidate_name).is_file():
                                _add(f"shared/python/vibe_lib/{candidate_name}")
                    elif alias.name.startswith("vibe_lib."):
                        sub = alias.name.split(".", 1)[1].replace(".", "/")
                        candidate = SHARED_PY_DIR / "vibe_lib" / f"{sub}.py"
                        if candidate.is_file():
                            _add(f"shared/python/vibe_lib/{sub}.py")

    return discovered


def _postprocess_svg(
    svg_text: str,
    total_moments: float | None = None,
) -> tuple[str, int, list[dict[str, Any]]]:
    """Normalize fonts for web viewing and extract measure/moment anchors."""
    # Replace LilyPond-only font names with portable web font stacks
    svg_text = svg_text.replace(
        '"LilyPond Serif"',
        "\"'EB Garamond', Georgia, 'Times New Roman', serif\"",
    ).replace(
        "'LilyPond Serif'",
        "'EB Garamond', Georgia, 'Times New Roman', serif",
    ).replace(
        "LilyPond Serif",
        "Georgia, 'Times New Roman', serif",
    ).replace(
        "LilyPond Sans Serif",
        "-apple-system, BlinkMacSystemFont, 'Inter', sans-serif",
    )

    moment_count = len(re.findall(r'data-moment="[^"]+"', svg_text))

    # Extract distinct measure numbers and their earliest moment
    measures_seen: dict[int, float] = {}
    root = ET.fromstring(svg_text)
    for elem in root.iter():
        mom_raw = elem.attrib.get("data-moment")
        bar_raw = elem.attrib.get("data-measure")
        if mom_raw and bar_raw and "/" in mom_raw:
            try:
                num, den = mom_raw.split("/", 1)
                mom_val = float(num) / float(den)
                bar_num = int(bar_raw)
                if total_moments is not None and mom_val >= total_moments - 1e-6:
                    continue
                if bar_num not in measures_seen or mom_val < measures_seen[bar_num]:
                    measures_seen[bar_num] = mom_val
            except ValueError:
                continue

    measures_list = [
        {"measure": bar, "moment": round(mom, 6)}
        for bar, mom in sorted(measures_seen.items())
    ]
    return svg_text, moment_count, measures_list


def _lilypond_version() -> str:
    res = subprocess.run(["lilypond", "--version"], capture_output=True, text=True, check=False)
    first = (res.stdout or res.stderr).strip().splitlines()[0] if (res.stdout or res.stderr) else ""
    match = re.search(r"(\d+\.\d+\.\d+)", first)
    return match.group(1) if match else first


def generate_preview_png(pdf_path: Path, out_path: Path) -> bool:
    """Render a cropped opening-screen thumbnail from Page 1 of `score.pdf`."""
    gs_bin = shutil.which("gs")
    ffmpeg_bin = shutil.which("ffmpeg")
    if not gs_bin or not ffmpeg_bin or not pdf_path.is_file():
        return False

    with tempfile.TemporaryDirectory(prefix="vc_prev_") as tmp_str:
        page1_png = Path(tmp_str) / "page1.png"
        gs_res = subprocess.run(
            [
                gs_bin,
                "-dSAFER",
                "-dBATCH",
                "-dNOPAUSE",
                "-dFirstPage=1",
                "-dLastPage=1",
                "-sDEVICE=png16m",
                "-r120",
                f"-sOutputFile={page1_png}",
                str(pdf_path),
            ],
            capture_output=True,
            text=True,
            check=False,
        )
        if gs_res.returncode != 0 or not page1_png.is_file():
            return False

        ff_res = subprocess.run(
            [
                ffmpeg_bin,
                "-y",
                "-i",
                str(page1_png),
                "-vf",
                "crop=iw*0.92:ih*0.36:iw*0.04:ih*0.11,scale=640:-1",
                "-frames:v",
                "1",
                str(out_path),
            ],
            capture_output=True,
            text=True,
            check=False,
        )
        return ff_res.returncode == 0 and out_path.is_file() and out_path.stat().st_size > 0


def build_piece(
    piece_dir: Path,
    soundfont_path: Path | None = None,
    skip_generator: bool = False,
) -> dict[str, Any]:
    """Run all build stages for a piece directory and return updated metadata."""
    piece_dir = piece_dir.resolve()
    metadata_path = piece_dir / "metadata.json"
    if not metadata_path.is_file():
        raise FileNotFoundError(f"Missing metadata.json in {piece_dir}")

    metadata = load_json(metadata_path)
    score_ly = piece_dir / "score.ly"

    # 1. Optional Python score generator
    gen_rel = metadata.get("generator_script")
    if not gen_rel and (piece_dir / "scripts" / "generate.py").is_file():
        gen_rel = "scripts/generate.py"
        metadata["generator_script"] = gen_rel

    if gen_rel and not skip_generator:
        gen_path = piece_dir / gen_rel
        if not gen_path.is_file():
            raise FileNotFoundError(f"Configured generator_script not found: {gen_path}")
        env = os.environ.copy()
        existing_pp = env.get("PYTHONPATH", "")
        env["PYTHONPATH"] = f"{SHARED_PY_DIR}{os.pathsep}{existing_pp}" if existing_pp else str(SHARED_PY_DIR)
        _run([sys.executable, str(gen_path)], cwd=piece_dir, env=env)

    if not score_ly.is_file():
        raise FileNotFoundError(f"Missing score.ly in {piece_dir}")

    # 2. Discover scripts used
    metadata["scripts_used"] = _discover_scripts(piece_dir, metadata.get("scripts_used"))

    # 3. Pass 1 — Printable PDF + MIDI
    pdf_path = piece_dir / "score.pdf"
    midi_path = piece_dir / "score.midi"
    mid_alt_path = piece_dir / "score.mid"
    for p in (pdf_path, midi_path, mid_alt_path):
        if p.exists():
            p.unlink()

    _run(
        [
            "lilypond",
            f"-dinclude-settings={PDF_SETTINGS_ILY}",
            "-o",
            str(piece_dir / "score"),
            str(score_ly),
        ],
        cwd=piece_dir,
    )

    if not midi_path.is_file() and mid_alt_path.is_file():
        mid_alt_path.replace(midi_path)
    if not pdf_path.is_file() or not pdf_path.read_bytes().startswith(b"%PDF-"):
        raise RuntimeError(f"LilyPond failed to produce a valid PDF at {pdf_path}")
    if not midi_path.is_file() or midi_path.stat().st_size == 0:
        raise RuntimeError(
            f"LilyPond did not emit MIDI at {midi_path}. Ensure score.ly contains a \\midi {{ }} block."
        )

    generate_preview_png(pdf_path, piece_dir / "preview.png")

    # 4. Pass 2 — Scrolling SVG with Sync_moment_engraver
    with tempfile.TemporaryDirectory(prefix="vc_build_") as tmp_str:
        tmp_dir = Path(tmp_str)
        _run(
            [
                "lilypond",
                "-dbackend=svg",
                "-dno-point-and-click",
                f"-dinclude-settings={SCROLL_SETTINGS_ILY}",
                "-o",
                str(tmp_dir / "scroll"),
                str(score_ly),
            ],
            cwd=piece_dir,
        )
        svg_candidates = sorted(tmp_dir.glob("scroll*.svg"))
        if not svg_candidates:
            raise RuntimeError("LilyPond SVG pass produced no SVG output.")
        if len(svg_candidates) > 1:
            raise RuntimeError(
                f"Expected single continuous scrolling SVG, got {len(svg_candidates)} pages. "
                "Do not override page-breaking in score.ly."
            )

        midi_info = analyze_midi(midi_path)
        raw_svg = svg_candidates[0].read_text(encoding="utf-8")
        processed_svg, moment_count, measures_list = _postprocess_svg(
            raw_svg,
            total_moments=midi_info["total_moments"],
        )
        if moment_count == 0:
            raise RuntimeError(
                "Scrolling SVG contains no data-moment attributes; Sync_moment_engraver did not fire."
            )
        (piece_dir / "score.scroll.svg").write_text(processed_svg, encoding="utf-8")

        # 5. Write sync.json from MIDI analysis + SVG measure anchors
        sync_data = {
            "duration_sec": midi_info["duration_sec"],
            "total_moments": midi_info["total_moments"],
            "ticks_per_beat": midi_info["ticks_per_beat"],
            "tempo_map": midi_info["tempo_map"],
            "measures": measures_list,
        }
        (piece_dir / "sync.json").write_text(json.dumps(sync_data, indent=2) + "\n", encoding="utf-8")

        # 6. MusicXML conversion
        xml_result = convert_musicxml(score_ly, midi_path, piece_dir / "score.musicxml")

        # 7. Audio render via FluidSynth -> WAV -> MP3
        resolved_sf = resolve_soundfont(soundfont_path)
        wav_path = tmp_dir / "score.wav"
        mp3_path = piece_dir / "score.mp3"
        _run(
            [
                "fluidsynth",
                "-ni",
                "-g",
                "1.0",
                "-r",
                "44100",
                "-F",
                str(wav_path),
                str(resolved_sf),
                str(midi_path),
            ],
            cwd=piece_dir,
        )
        _run(
            [
                "ffmpeg",
                "-y",
                "-i",
                str(wav_path),
                "-codec:a",
                "libmp3lame",
                "-qscale:a",
                "2",
                str(mp3_path),
            ],
            cwd=piece_dir,
        )
        if not mp3_path.is_file() or mp3_path.stat().st_size == 0:
            raise RuntimeError(f"Failed to render MP3 at {mp3_path}")

    # 8. Update AI cost, environmental impact & Human composer estimate in metadata.json
    pricing_cfg = load_json(DEFAULT_PRICING_PATH)
    rates_cfg = load_json(DEFAULT_RATES_PATH)
    env_cfg = load_json(DEFAULT_ENV_PATH)

    ai_block = metadata.setdefault("ai", {})
    model_name = ai_block.get("model", "gemini-2.5-pro")
    if not ai_block.get("pricing_per_1m") or not any(
        float(ai_block["pricing_per_1m"].get(k) or 0) for k in ("input", "output")
    ):
        ai_block["pricing_per_1m"] = resolve_model_pricing(model_name, pricing_cfg)
    tokens_block = ai_block.setdefault("tokens", {"input": 0, "cached_input": 0, "output": 0, "thinking": 0})
    ai_block.pop("cost_usd", None)
    ai_block.pop("eur_per_usd", None)
    ai_block["cost_eur"] = calculate_ai_cost(tokens_block, ai_block["pricing_per_1m"])
    ai_block["environmental_impact"] = estimate_environmental_impact(tokens_block, env_cfg)

    score_stats = metadata.setdefault("score_stats", {})
    score_stats["duration_sec"] = midi_info["duration_sec"]
    score_stats["measures"] = max((m["measure"] for m in measures_list), default=0)
    if "num_parts_override" in score_stats and score_stats["num_parts_override"] is not None:
        score_stats["num_parts"] = int(score_stats["num_parts_override"])
    else:
        score_stats["num_parts"] = midi_info["num_parts"]
    score_stats["note_count"] = midi_info["note_count"]
    score_stats["tempo_changes"] = midi_info["tempo_changes"]
    score_stats["meter_changes"] = midi_info["meter_changes"]
    # Respect an explicit user override if set in metadata.json, else use MIDI heuristic
    if "complexity_override" in score_stats and score_stats["complexity_override"] is not None:
        complexity = float(score_stats["complexity_override"])
    else:
        complexity = midi_info["complexity_multiplier"]
    score_stats["complexity_multiplier"] = complexity

    human_est = estimate_human_composer(
        duration_sec=midi_info["duration_sec"],
        num_parts=score_stats["num_parts"],
        complexity_multiplier=complexity,
        rates_config=rates_cfg,
    )
    if ai_block["cost_eur"] > 0:
        human_est["human_to_ai_cost_ratio"] = round(human_est["pay_eur_mid"] / ai_block["cost_eur"], 1)
    else:
        human_est["human_to_ai_cost_ratio"] = None
    metadata["human_estimate"] = human_est

    metadata["build"] = {
        "built_at": dt.datetime.now(dt.timezone.utc).replace(microsecond=0).isoformat(),
        "lilypond_version": _lilypond_version(),
        "musicxml_converter": xml_result["converter"],
        "musicxml_warning": xml_result["warning"],
        "soundfont": resolved_sf.name,
        "svg_sync_markers": moment_count,
    }

    metadata_path.write_text(json.dumps(metadata, indent=2) + "\n", encoding="utf-8")
    return metadata


def main() -> int:
    parser = argparse.ArgumentParser(description="Build a Vibe Composing piece end-to-end.")
    parser.add_argument("piece_dir", type=Path, help="Path to pieces/NNN-slug")
    parser.add_argument("--soundfont", type=Path, default=None, help="Explicit .sf3/.sf2/.dls SoundFont path")
    parser.add_argument("--skip-generator", action="store_true", help="Do not run generator_script before building")
    args = parser.parse_args()

    meta = build_piece(args.piece_dir, soundfont_path=args.soundfont, skip_generator=args.skip_generator)
    print(
        f"Built {meta['slug']}: {meta['score_stats']['duration_sec']}s, "
        f"{meta['score_stats']['measures']} bars, "
        f"AI=€{meta['ai']['cost_eur']:.4f}, "
        f"Human={meta['human_estimate']['hours_mid']}h (€{meta['human_estimate']['pay_eur_mid']})"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
