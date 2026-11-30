"""Verification tests for Piece 009: Fracture Descent."""

from __future__ import annotations

import json
import xml.etree.ElementTree as ET
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
PIECE_DIR = REPO_ROOT / "pieces" / "009-fracture-descent"


def test_piece_009_outputs_and_invariants() -> None:
    assert PIECE_DIR.is_dir()

    meta = json.loads((PIECE_DIR / "metadata.json").read_text(encoding="utf-8"))
    sync = json.loads((PIECE_DIR / "sync.json").read_text(encoding="utf-8"))

    assert meta["score_stats"]["num_parts"] == 3
    assert meta["human_estimate"]["ensemble_category"] == "duo_trio"
    assert meta["score_stats"]["measures"] == 60
    assert abs(meta["score_stats"]["duration_sec"] - 120.0) < 0.05
    assert abs(sync["duration_sec"] - 120.0) < 0.05
    assert len(sync["measures"]) == 60
    assert meta["build"]["musicxml_converter"] == "python-ly"
    assert meta["build"]["musicxml_warning"] is None

    assert (PIECE_DIR / "score.pdf").read_bytes().startswith(b"%PDF-")
    assert (PIECE_DIR / "preview.png").is_file() and (PIECE_DIR / "preview.png").stat().st_size > 1_000
    assert (PIECE_DIR / "score.mp3").stat().st_size > 100_000
    assert (PIECE_DIR / "score.midi").stat().st_size > 500

    score_ly = (PIECE_DIR / "score.ly").read_text(encoding="utf-8")
    assert 'composer = "Sebastian Adams (2026-11-30, gemini-2.5-pro)"' in score_ly
    assert '\\bar "||"' in score_ly
    assert "\\glissando" in score_ly
    assert "PianoStaff" in score_ly
    assert any(tok in score_ly for tok in ("ih", "eh"))

    svg_root = ET.parse(PIECE_DIR / "score.scroll.svg").getroot()
    assert svg_root.tag.endswith("svg")

    xml_root = ET.parse(PIECE_DIR / "score.musicxml").getroot()
    assert xml_root.tag in ("score-partwise", "score-timewise")
    alters = {el.text.strip() for el in xml_root.findall(".//alter") if el.text}
    assert any(a in alters for a in ("0.5", "-0.5", "1.5", "-1.5")), f"Expected microtonal alters, got {alters}"

    assert meta["ai"]["cost_eur"] > 0
    assert meta["ai"]["generation_time_sec"] > 0
    assert "cost_usd" not in meta["ai"]
    assert meta["ai"]["environmental_impact"]["energy_wh"] > 0

    dist_piece = REPO_ROOT / "dist" / "pieces" / "009-fracture-descent"
    assert (dist_piece / "score.pdf").is_file()
    assert (dist_piece / "preview.png").is_file()
    assert (dist_piece / "score.mp3").is_file()
    piece_html = (dist_piece / "index.html").read_text(encoding="utf-8")
    index_html = (REPO_ROOT / "dist" / "index.html").read_text(encoding="utf-8")
    assert 'id="report-body"' in piece_html
    assert "<span>Time taken</span>" in piece_html
    assert 'data-rating-slug="009-fracture-descent"' in index_html
    assert "&euro;" in piece_html and "$" not in piece_html and "USD" not in piece_html

    piece_data = json.loads((dist_piece / "piece-data.json").read_text(encoding="utf-8"))
    script_ids = {s["id"] for s in piece_data["scripts"]}
    assert "scripts/generate.py" in script_ids
    assert "shared/python/vibe_lib/lily.py" in script_ids
    assert "shared/python/vibe_lib/rhythm.py" in script_ids
