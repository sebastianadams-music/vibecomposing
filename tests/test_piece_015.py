"""Tests for Piece 015: Ich ruf zu dir (Pointillistic Refractions)."""

import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PIECE_DIR = ROOT / "pieces" / "015-ich-ruf-zu-dir"
DIST_CATALOG = ROOT / "dist" / "data" / "catalog.json"


def test_piece_015_files_and_metadata():
    for fname in (
        "prompt.md",
        "report.md",
        "thinking.md",
        "metadata.json",
        "score.ly",
        "score.pdf",
        "score.midi",
        "score.musicxml",
        "score.mp3",
        "score.scroll.svg",
        "sync.json",
        "preview.png",
        "scripts/generate.py",
    ):
        assert (PIECE_DIR / fname).exists(), f"Missing {fname}"

    score_ly = (PIECE_DIR / "score.ly").read_text(encoding="utf-8")
    assert "electric guitar (clean)" in score_ly
    assert "vibraphone" in score_ly
    assert "\\flageolet" in score_ly
    assert "\\key f \\minor" in score_ly
    assert "sul tasto" in score_ly
    assert '\\bar "||"' in score_ly

    meta = json.loads((PIECE_DIR / "metadata.json").read_text())
    assert meta["number"] == 15
    assert meta["id"] == "015-ich-ruf-zu-dir"
    assert meta["score_stats"]["measures"] == 44
    assert meta["score_stats"]["num_parts"] == 9
    assert meta["human_estimate"]["ensemble_category"] == "chamber_large"
    assert meta["build"]["musicxml_converter"] == "python-ly"
    assert "shared/python/vibe_lib/lily.py" in meta["scripts_used"]
    assert "shared/python/vibe_lib/pitch.py" in meta["scripts_used"]
    assert "shared/python/vibe_lib/sequences.py" in meta["scripts_used"]


def test_piece_015_generator_invariants():
    proc = subprocess.run(
        ["uv", "run", "python", str(PIECE_DIR / "scripts" / "generate.py")],
        cwd=ROOT,
        capture_output=True,
        text=True,
        check=True,
    )
    assert "All invariants verified" in proc.stdout


def test_piece_015_published_in_dist():
    assert DIST_CATALOG.exists(), "dist/data/catalog.json not built"
    data = json.loads(DIST_CATALOG.read_text())
    entries = [p for p in data["pieces"] if p["slug"] == "015-ich-ruf-zu-dir"]
    assert len(entries) == 1
    entry = entries[0]
    assert entry["has_preview"] is True
    assert (ROOT / "dist" / "pieces" / "015-ich-ruf-zu-dir" / "preview.png").exists()
