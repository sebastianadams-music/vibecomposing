"""Scaffold a new Vibe Composing piece folder in pieces/NNN-slug/."""

from __future__ import annotations

import argparse
import datetime as dt
import json
import re
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO_ROOT / "scripts"))

from calc_metrics import resolve_model_pricing  # noqa: E402
from vibe_lib.lily import UNLICENSE_COPYRIGHT, render_header, render_score, render_staff, write_lilypond  # noqa: E402

PIECES_DIR = REPO_ROOT / "pieces"


def _slugify(raw: str) -> str:
    cleaned = re.sub(r"[^a-z0-9-]+", "-", raw.strip().lower()).strip("-")
    if not cleaned:
        raise ValueError("Slug must contain at least one alphanumeric character.")
    return cleaned


def _next_piece_number(pieces_dir: Path) -> int:
    max_num = 0
    if pieces_dir.is_dir():
        for entry in pieces_dir.iterdir():
            if entry.is_dir():
                match = re.match(r"^(\d+)-", entry.name)
                if match:
                    max_num = max(max_num, int(match.group(1)))
    return max_num + 1


def create_piece(
    slug: str,
    title: str,
    instrumentation: str = "Solo instrument",
    subtitle: str = "",
    model: str = "gemini-2.5-pro",
    pieces_dir: Path = PIECES_DIR,
) -> Path:
    """Create a complete starter directory for a new piece."""
    clean_slug = _slugify(slug)
    match = re.match(r"^(\d+)-(.+)$", clean_slug)
    if match:
        number = int(match.group(1))
        folder_name = f"{number:03d}-{match.group(2)}"
    else:
        number = _next_piece_number(pieces_dir)
        folder_name = f"{number:03d}-{clean_slug}"

    piece_dir = pieces_dir / folder_name
    if piece_dir.exists():
        raise FileExistsError(f"Piece directory already exists: {piece_dir}")

    (piece_dir / "scripts").mkdir(parents=True, exist_ok=True)
    today = dt.date.today().isoformat()
    pricing_snapshot = resolve_model_pricing(model)

    prompt_template = (
        f"# Prompt — {title}\n\n"
        "<!-- Paste the exact, verbatim prompt(s) used to generate this piece below. -->\n\n"
        "[Prompt text goes here]\n"
    )
    (piece_dir / "prompt.md").write_text(prompt_template, encoding="utf-8")

    report_template = (
        f"# AI Report — {title}\n\n"
        "<!-- Summarize the compositional choices, rules, and build steps used to create this piece. -->\n"
    )
    (piece_dir / "report.md").write_text(report_template, encoding="utf-8")

    metadata = {
        "id": folder_name,
        "slug": folder_name,
        "number": number,
        "title": title,
        "subtitle": subtitle,
        "date": today,
        "instrumentation": instrumentation,
        "license": "The Unlicense",
        "license_url": "https://unlicense.org/",
        "master_prompt_version": "1.2",
        "prompt_file": "prompt.md",
        "report_file": "report.md",
        "thinking_file": "thinking.md",
        "generator_script": None,
        "scripts_used": [],
        "ai": {
            "model": model,
            "provider": "Google" if "gemini" in model.lower() else ("Anthropic" if "claude" in model.lower() else "OpenAI"),
            "generation_time_sec": 0,
            "tokens": {
                "input": 0,
                "cached_input": 0,
                "output": 0,
                "thinking": 0,
            },
            "pricing_per_1m": pricing_snapshot,
            "cost_eur": 0.0,
            "environmental_impact": {},
        },
        "score_stats": {
            "duration_sec": 0.0,
            "measures": 0,
            "num_parts": 1,
            "note_count": 0,
            "tempo_changes": 0,
            "meter_changes": 0,
            "complexity_multiplier": 1.0,
        },
        "human_estimate": {},
        "build": {
            "built_at": None,
            "lilypond_version": None,
            "musicxml_converter": None,
            "soundfont": None,
        },
    }
    (piece_dir / "metadata.json").write_text(json.dumps(metadata, indent=2) + "\n", encoding="utf-8")

    header = render_header(
        title=title,
        subtitle=subtitle,
        composer="Sebastian Adams",
        date=today,
        model=model,
        instrumentation=instrumentation,
        copyright_text=UNLICENSE_COPYRIGHT,
        tagline=UNLICENSE_COPYRIGHT,
    )
    starter_staff = render_staff(
        music="\\tempo 4 = 84\n\\time 4/4\nc'4 d' e' f' | g'2 e' | c'1 \\bar \"||\"",
        name=instrumentation,
        midi_instrument="acoustic grand",
    )
    score_ly = render_score(staves=[starter_staff], header=header)
    write_lilypond(piece_dir / "score.ly", score_ly)

    return piece_dir


def main() -> int:
    parser = argparse.ArgumentParser(description="Scaffold a new piece directory.")
    parser.add_argument("slug", help="Short URL slug (e.g. nocturnal-study)")
    parser.add_argument("--title", required=True, help="Piece title")
    parser.add_argument("--instrumentation", default="Solo instrument", help="Acoustic instrumentation")
    parser.add_argument("--subtitle", default="", help="Optional subtitle")
    parser.add_argument("--model", default="gemini-2.5-pro", help="Model identifier for pricing snapshot")
    args = parser.parse_args()

    piece_dir = create_piece(
        slug=args.slug,
        title=args.title,
        instrumentation=args.instrumentation,
        subtitle=args.subtitle,
        model=args.model,
    )
    print(f"Created new piece scaffold at {piece_dir}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
