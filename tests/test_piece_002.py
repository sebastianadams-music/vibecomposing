"""Verification tests for Piece 002: An Raibh Tu ag an gCarraig?."""

from __future__ import annotations

import json
import xml.etree.ElementTree as ET
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
PIECE_DIR = REPO_ROOT / "pieces" / "002-an-raibh-tu-ag-an-gcarraig"


def test_piece_002_outputs_and_invariants() -> None:
    assert PIECE_DIR.is_dir()

    meta = json.loads((PIECE_DIR / "metadata.json").read_text(encoding="utf-8"))
    sync = json.loads((PIECE_DIR / "sync.json").read_text(encoding="utf-8"))

    assert meta["score_stats"]["num_parts"] == 1
    assert meta["human_estimate"]["ensemble_category"] == "solo"
    assert meta["score_stats"]["measures"] == 68
    assert meta["score_stats"]["duration_sec"] > 180.0
    assert len(sync["tempo_map"]) == 3
    assert len(sync["measures"]) == 68

    assert (PIECE_DIR / "score.pdf").read_bytes().startswith(b"%PDF-")
    assert (PIECE_DIR / "score.mp3").stat().st_size > 100_000
    assert (PIECE_DIR / "score.midi").stat().st_size > 500

    score_ly = (PIECE_DIR / "score.ly").read_text(encoding="utf-8")
    assert 'composer = "Sebastian Adams (2026-11-27, gemini-2.5-pro)"' in score_ly
    assert '\\bar "||"' in score_ly

    svg_root = ET.parse(PIECE_DIR / "score.scroll.svg").getroot()
    assert svg_root.tag.endswith("svg")

    xml_root = ET.parse(PIECE_DIR / "score.musicxml").getroot()
    assert xml_root.tag in ("score-partwise", "score-timewise")

    assert meta["ai"]["cost_eur"] > 0
    assert "cost_usd" not in meta["ai"]
    assert meta["ai"]["environmental_impact"]["energy_wh"] > 0

    dist_piece = REPO_ROOT / "dist" / "pieces" / "002-an-raibh-tu-ag-an-gcarraig"
    assert (dist_piece / "score.pdf").is_file()
    assert (dist_piece / "score.mp3").is_file()
    piece_html = (dist_piece / "index.html").read_text(encoding="utf-8")
    assert 'id="report-body"' in piece_html
    assert 'class="piece-columns"' in piece_html
    assert "<span>Time taken</span><strong>5m 29s</strong>" in piece_html
    assert "styles.css?v=" in piece_html
    assert "&euro;" in piece_html and "$" not in piece_html and "USD" not in piece_html
