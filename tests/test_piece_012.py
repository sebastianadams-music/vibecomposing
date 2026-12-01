"""Tests for Piece 012: Lied des Skibidi."""

import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PIECE_DIR = ROOT / "pieces" / "012-lied-des-skibidi"
DIST_CATALOG = ROOT / "dist" / "data" / "catalog.json"


def test_piece_012_files_and_metadata():
    for fname in (
        "prompt.md",
        "report.md",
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
    assert '\\new Lyrics \\lyricsto "vocal"' in score_ly
    assert "Ski" in score_ly

    meta = json.loads((PIECE_DIR / "metadata.json").read_text())
    assert meta["number"] == 12
    assert meta["id"] == "012-lied-des-skibidi"
    assert meta["score_stats"]["measures"] == 72
    assert meta["score_stats"]["num_parts"] == 2
    assert meta["human_estimate"]["ensemble_category"] == "duo_trio"
    assert meta["build"]["musicxml_converter"] == "python-ly"
    assert "shared/python/vibe_lib/lily.py" in meta["scripts_used"]


def test_piece_012_generator_invariants():
    proc = subprocess.run(
        ["uv", "run", "python", str(PIECE_DIR / "scripts" / "generate.py")],
        cwd=ROOT,
        capture_output=True,
        text=True,
        check=True,
    )
    assert "All invariants verified" in proc.stdout


def test_piece_012_published_in_dist():
    assert DIST_CATALOG.exists(), "dist/data/catalog.json not built"
    data = json.loads(DIST_CATALOG.read_text())
    entries = [p for p in data["pieces"] if p["slug"] == "012-lied-des-skibidi"]
    assert len(entries) == 1
    entry = entries[0]
    assert entry["has_preview"] is True
    assert (ROOT / "dist" / "pieces" / "012-lied-des-skibidi" / "preview.png").exists()
