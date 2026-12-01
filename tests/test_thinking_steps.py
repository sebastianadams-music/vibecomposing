"""Tests verifying thinking.md files and AI Thinking Steps rendering across all pieces."""

from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PIECES_DIR = ROOT / "pieces"
DIST_PIECES_DIR = ROOT / "dist" / "pieces"


def test_all_pieces_have_clean_thinking_md_and_site_rendering() -> None:
    piece_dirs = sorted(
        p for p in PIECES_DIR.iterdir() if p.is_dir() and (p / "metadata.json").is_file()
    )
    assert len(piece_dirs) >= 12

    for piece_dir in piece_dirs:
        meta = json.loads((piece_dir / "metadata.json").read_text(encoding="utf-8"))
        assert meta.get("thinking_file") == "thinking.md", f"{piece_dir.name}: missing thinking_file"

        thinking_path = piece_dir / "thinking.md"
        assert thinking_path.is_file(), f"{piece_dir.name}: missing thinking.md"
        thinking_text = thinking_path.read_text(encoding="utf-8")
        assert len(thinking_text.strip()) > 0, f"{piece_dir.name}: empty thinking.md"
        assert "/Users/" not in thinking_text, f"{piece_dir.name}: local path leaked in thinking.md"
        assert not re.search(r"\b(neon|hydrogen)\b", thinking_text, re.I), (
            f"{piece_dir.name}: internal codename leaked in thinking.md"
        )

        dist_html_path = DIST_PIECES_DIR / piece_dir.name / "index.html"
        assert dist_html_path.is_file(), f"{piece_dir.name}: missing built dist HTML"
        html_text = dist_html_path.read_text(encoding="utf-8")
        assert "AI Thinking Steps" in html_text
        assert 'id="report-body"' in html_text
        assert 'id="thinking-body"' in html_text

        idx_report = html_text.index('id="report-body"')
        idx_thinking = html_text.index('id="thinking-body"')
        assert idx_report < idx_thinking
        if 'id="composer-body"' in html_text:
            idx_composer = html_text.index('id="composer-body"')
            assert idx_thinking < idx_composer

        piece_data = json.loads(
            (DIST_PIECES_DIR / piece_dir.name / "piece-data.json").read_text(encoding="utf-8")
        )
        assert piece_data.get("thinking") == thinking_text
