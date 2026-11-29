"""Verification tests for Piece 008: BATSODY!"""

from __future__ import annotations

import json
import xml.etree.ElementTree as ET
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
PIECE_DIR = REPO_ROOT / "pieces" / "008-batsody"


def test_piece_008_outputs_and_invariants() -> None:
    assert PIECE_DIR.is_dir()

    meta = json.loads((PIECE_DIR / "metadata.json").read_text(encoding="utf-8"))
    sync = json.loads((PIECE_DIR / "sync.json").read_text(encoding="utf-8"))

    assert meta["score_stats"]["num_parts"] == 1
    assert meta["human_estimate"]["ensemble_category"] == "solo"
    assert meta["score_stats"]["measures"] == 40
    assert abs(meta["score_stats"]["duration_sec"] - 160.0) < 0.05
    assert abs(sync["duration_sec"] - 160.0) < 0.05
    assert len(sync["measures"]) == 40
    assert meta["build"]["musicxml_converter"] == "python-ly"
    assert meta["build"]["musicxml_warning"] is None

    assert (PIECE_DIR / "score.pdf").read_bytes().startswith(b"%PDF-")
    assert (PIECE_DIR / "score.mp3").stat().st_size > 100_000
    assert (PIECE_DIR / "score.midi").stat().st_size > 500

    score_ly = (PIECE_DIR / "score.ly").read_text(encoding="utf-8")
    assert 'composer = "Sebastian Adams (2026-11-29, gemini-2.5-pro)"' in score_ly
    assert '\\bar "||"' in score_ly
    assert "line-count = #3" in score_ly
    assert "proportionalNotationDuration" in score_ly
    assert "\\postscript" not in score_ly

    svg_text = (PIECE_DIR / "score.scroll.svg").read_text(encoding="utf-8")
    svg_root = ET.fromstring(svg_text)
    assert svg_root.tag.endswith("svg")
    assert "data-moment=" in svg_text
    assert ("fill=" in svg_text or "rgb(" in svg_text)
    assert ("<polygon" in svg_text or "<path" in svg_text)
    for comic in ("BAM!", "POW!", "KA-POWWW!!", "HOLY FINALE!"):
        assert comic in svg_text

    xml_root = ET.parse(PIECE_DIR / "score.musicxml").getroot()
    assert xml_root.tag in ("score-partwise", "score-timewise")

    assert meta["ai"]["cost_eur"] > 0
    assert meta["ai"]["generation_time_sec"] > 0
    assert "cost_usd" not in meta["ai"]
    assert meta["ai"]["environmental_impact"]["energy_wh"] > 0

    dist_piece = REPO_ROOT / "dist" / "pieces" / "008-batsody"
    assert (dist_piece / "score.pdf").is_file()
    assert (dist_piece / "score.mp3").is_file()
    piece_html = (dist_piece / "index.html").read_text(encoding="utf-8")
    index_html = (REPO_ROOT / "dist" / "index.html").read_text(encoding="utf-8")
    assert 'id="report-body"' in piece_html
    assert "<span>Time taken</span>" in piece_html
    assert 'data-rating-slug="008-batsody"' in index_html
    assert "&euro;" in piece_html and "$" not in piece_html and "USD" not in piece_html

    piece_data = json.loads((dist_piece / "piece-data.json").read_text(encoding="utf-8"))
    script_ids = {s["id"] for s in piece_data["scripts"]}
    assert "scripts/generate.py" in script_ids
    assert "shared/python/vibe_lib/graphics.py" in script_ids
    assert "shared/python/vibe_lib/lily.py" in script_ids
