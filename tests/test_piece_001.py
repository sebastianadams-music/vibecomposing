"""Verification tests for Piece 001: Speculum Aureum."""

from __future__ import annotations

import json
import xml.etree.ElementTree as ET
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
PIECE_DIR = REPO_ROOT / "pieces" / "001-speculum-aureum"


def test_piece_001_outputs_and_invariants() -> None:
    assert PIECE_DIR.is_dir()

    meta = json.loads((PIECE_DIR / "metadata.json").read_text(encoding="utf-8"))
    sync = json.loads((PIECE_DIR / "sync.json").read_text(encoding="utf-8"))

    assert meta["score_stats"]["num_parts"] == 4
    assert meta["score_stats"]["measures"] == 108
    assert abs(meta["score_stats"]["duration_sec"] - 360.0) < 0.05
    assert abs(sync["duration_sec"] - 360.0) < 0.05
    assert len(sync["measures"]) == 108

    assert (PIECE_DIR / "score.pdf").read_bytes().startswith(b"%PDF-")
    assert (PIECE_DIR / "score.mp3").stat().st_size > 100_000
    assert (PIECE_DIR / "score.midi").stat().st_size > 500

    score_ly = (PIECE_DIR / "score.ly").read_text(encoding="utf-8")
    assert 'composer = "Sebastian Adams (2026-11-27, gemini-2.5-pro)"' in score_ly
    assert '\\bar "||"' in score_ly

    assert meta["ai"]["cost_eur"] > 0
    assert "cost_usd" not in meta["ai"]
    assert "pay_usd_mid" not in meta["human_estimate"]
    assert meta["ai"]["environmental_impact"]["energy_wh"] > 0
    assert meta["ai"]["environmental_impact"]["co2_grams"] > 0
    assert meta["ai"]["environmental_impact"]["water_ml"] > 0

    # Scrolling SVG must be valid XML with data-moment/data-measure tags
    svg_root = ET.parse(PIECE_DIR / "score.scroll.svg").getroot()
    assert svg_root.tag.endswith("svg")

    # MusicXML must be valid XML
    xml_root = ET.parse(PIECE_DIR / "score.musicxml").getroot()
    assert xml_root.tag in ("score-partwise", "score-timewise")

    # Generated dist bundle must include PDF, MP3, report, rating widget, Euro currency, and all 5 Python scripts
    dist_piece = REPO_ROOT / "dist" / "pieces" / "001-speculum-aureum"
    assert (dist_piece / "score.pdf").is_file()
    assert (dist_piece / "score.mp3").is_file()
    piece_html = (dist_piece / "index.html").read_text(encoding="utf-8")
    index_html = (REPO_ROOT / "dist" / "index.html").read_text(encoding="utf-8")

    assert 'id="report-body"' in piece_html
    assert 'id="composer-body"' not in piece_html
    assert piece_html.index('id="prompt-body"') < piece_html.index('id="report-body"')
    assert 'id="rating-widget"' in piece_html
    assert 'data-star="5"' in piece_html
    assert 'class="piece-columns"' in piece_html
    assert 'value="135"' in piece_html
    assert "API cost at time of creation" in piece_html
    assert "<span>Time taken</span><strong>8m 15s</strong>" in piece_html
    assert "Estimated energy" in piece_html
    assert "&euro;" in piece_html and "$" not in piece_html and "USD" not in piece_html
    assert "&euro;" in index_html and "$" not in index_html and "USD" not in index_html
    assert 'data-rating-slug="001-speculum-aureum"' in index_html
    assert 'data-rating-slug="002-an-raibh-tu-ag-an-gcarraig"' in index_html
    assert 'data-rating-slug="003-eamonn-an-chnoic"' in index_html
    assert "assets/app.js?v=" in index_html

    piece_data = json.loads((dist_piece / "piece-data.json").read_text(encoding="utf-8"))
    script_ids = {s["id"] for s in piece_data["scripts"]}
    assert "scripts/generate.py" in script_ids
    assert "shared/python/vibe_lib/sequences.py" in script_ids
    assert "shared/python/vibe_lib/pitch.py" in script_ids
    assert "shared/python/vibe_lib/rhythm.py" in script_ids
    assert "shared/python/vibe_lib/lily.py" in script_ids
