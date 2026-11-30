"""Tests for Piece 010: Shards of Ecstasy (Piano Trio)."""

import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PIECE_DIR = ROOT / "pieces" / "010-shards-of-ecstasy"
DIST_CATALOG = ROOT / "dist" / "data" / "catalog.json"


def test_piece_010_files_and_metadata():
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

    meta = json.loads((PIECE_DIR / "metadata.json").read_text())
    assert meta["number"] == 10
    assert meta["id"] == "010-shards-of-ecstasy"
    assert meta["score_stats"]["measures"] == 60
    assert meta["score_stats"]["duration_sec"] == 120.0
    assert meta["score_stats"]["num_parts"] == 3
    assert meta["human_estimate"]["ensemble_category"] == "duo_trio"
    assert meta["build"]["musicxml_converter"] == "python-ly"
    assert "shared/python/vibe_lib/lily.py" in meta["scripts_used"]
    assert "shared/python/vibe_lib/rhythm.py" in meta["scripts_used"]


def test_piece_010_generator_invariants():
    proc = subprocess.run(
        ["uv", "run", "python", str(PIECE_DIR / "scripts" / "generate.py")],
        cwd=ROOT,
        capture_output=True,
        text=True,
        check=True,
    )
    assert "All invariants verified" in proc.stdout


def test_piece_010_published_in_dist():
    assert DIST_CATALOG.exists(), "dist/data/catalog.json not built"
    data = json.loads(DIST_CATALOG.read_text())
    entries = [p for p in data["pieces"] if p["slug"] == "010-shards-of-ecstasy"]
    assert len(entries) == 1
    entry = entries[0]
    assert entry["duration_sec"] == 120.0
    assert entry["has_preview"] is True
    assert entry["scripts_count"] == 3
    assert (ROOT / "dist" / "pieces" / "010-shards-of-ecstasy" / "preview.png").exists()
