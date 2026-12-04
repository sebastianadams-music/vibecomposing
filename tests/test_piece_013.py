"""Tests for Piece 013: 2026.13 (Hollow Toccata)."""

import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PIECE_DIR = ROOT / "pieces" / "013-hollow-toccata"
DIST_CATALOG = ROOT / "dist" / "data" / "catalog.json"


def test_piece_013_files_and_metadata():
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
    assert "church organ" in score_ly
    assert "\\new PianoStaff" in score_ly
    assert "Pedal" in score_ly
    assert '\\bar "||"' in score_ly

    meta = json.loads((PIECE_DIR / "metadata.json").read_text())
    assert meta["number"] == 13
    assert meta["id"] == "013-hollow-toccata"
    assert meta["score_stats"]["measures"] == 56
    assert meta["score_stats"]["num_parts"] == 1
    assert meta["human_estimate"]["ensemble_category"] == "solo"
    assert meta["build"]["musicxml_converter"] == "python-ly"
    assert "shared/python/vibe_lib/lily.py" in meta["scripts_used"]
    assert "shared/python/vibe_lib/pitch.py" in meta["scripts_used"]
    assert "shared/python/vibe_lib/sequences.py" in meta["scripts_used"]


def test_piece_013_generator_invariants():
    proc = subprocess.run(
        ["uv", "run", "python", str(PIECE_DIR / "scripts" / "generate.py")],
        cwd=ROOT,
        capture_output=True,
        text=True,
        check=True,
    )
    assert "All invariants verified" in proc.stdout


def test_piece_013_published_in_dist():
    assert DIST_CATALOG.exists(), "dist/data/catalog.json not built"
    data = json.loads(DIST_CATALOG.read_text())
    entries = [p for p in data["pieces"] if p["slug"] == "013-hollow-toccata"]
    assert len(entries) == 1
    entry = entries[0]
    assert entry["has_preview"] is True
    assert (ROOT / "dist" / "pieces" / "013-hollow-toccata" / "preview.png").exists()
