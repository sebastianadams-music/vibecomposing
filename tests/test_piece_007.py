"""Verification tests for Piece 007: L'Escalier du Diable (Orchestral)."""

from __future__ import annotations

import json
import xml.etree.ElementTree as ET
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
PIECE_DIR = REPO_ROOT / "pieces" / "007-lescalier-du-diable"


def test_piece_007_outputs_and_invariants() -> None:
    assert PIECE_DIR.is_dir()

    meta = json.loads((PIECE_DIR / "metadata.json").read_text(encoding="utf-8"))
    sync = json.loads((PIECE_DIR / "sync.json").read_text(encoding="utf-8"))

    assert meta["score_stats"]["num_parts"] == 22
    assert meta["human_estimate"]["ensemble_category"] == "orchestra"
    assert meta["score_stats"]["measures"] == 96
    assert 145.0 <= meta["score_stats"]["duration_sec"] <= 165.0
    assert abs(meta["score_stats"]["duration_sec"] - sync["duration_sec"]) < 0.05
    assert len(sync["measures"]) == 96
    assert meta["score_stats"]["tempo_changes"] >= 6
    assert meta["score_stats"]["meter_changes"] >= 30
    assert meta["build"]["musicxml_converter"] == "python-ly"
    assert meta["build"]["musicxml_warning"] is None

    assert (PIECE_DIR / "score.pdf").read_bytes().startswith(b"%PDF-")
    assert (PIECE_DIR / "score.mp3").stat().st_size > 100_000
    assert (PIECE_DIR / "score.midi").stat().st_size > 500

    score_ly = (PIECE_DIR / "score.ly").read_text(encoding="utf-8")
    assert 'composer = "Sebastian Adams (2026-11-28, gemini-2.5-pro)"' in score_ly
    assert '\\bar "||"' in score_ly
    assert "\\snappizzicato" in score_ly
    assert "\\fffff" in score_ly
    assert "\\pppp" in score_ly
    assert "\\laissezVibrer" in score_ly
    assert "\\transposition bes" in score_ly
    assert "\\transposition f" in score_ly
    assert "midiChannelMapping" in score_ly

    svg_root = ET.parse(PIECE_DIR / "score.scroll.svg").getroot()
    assert svg_root.tag.endswith("svg")

    xml_root = ET.parse(PIECE_DIR / "score.musicxml").getroot()
    assert xml_root.tag in ("score-partwise", "score-timewise")

    assert meta["ai"]["cost_eur"] > 0
    assert meta["ai"]["generation_time_sec"] > 0
    assert "cost_usd" not in meta["ai"]
    assert meta["ai"]["environmental_impact"]["energy_wh"] > 0

    dist_piece = REPO_ROOT / "dist" / "pieces" / "007-lescalier-du-diable"
    assert (dist_piece / "score.pdf").is_file()
    assert (dist_piece / "score.mp3").is_file()
    piece_html = (dist_piece / "index.html").read_text(encoding="utf-8")
    index_html = (REPO_ROOT / "dist" / "index.html").read_text(encoding="utf-8")
    assert 'id="report-body"' in piece_html
    assert "<span>Time taken</span>" in piece_html
    assert 'data-rating-slug="007-lescalier-du-diable"' in index_html
    assert "&euro;" in piece_html and "$" not in piece_html and "USD" not in piece_html

    piece_data = json.loads((dist_piece / "piece-data.json").read_text(encoding="utf-8"))
    script_ids = {s["id"] for s in piece_data["scripts"]}
    assert "scripts/generate.py" in script_ids
    assert "shared/python/vibe_lib/lily.py" in script_ids
    assert "shared/python/vibe_lib/pitch.py" in script_ids
