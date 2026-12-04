"""End-to-end smoke tests for the Vibe Composing piece and static site pipelines."""

from __future__ import annotations

import json
import subprocess
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO_ROOT / "scripts"))

from build_piece import build_piece  # noqa: E402
from build_site import build_site  # noqa: E402
from new_piece import create_piece  # noqa: E402


def test_end_to_end_piece_and_site_build(tmp_path: Path) -> None:
    pieces_dir = tmp_path / "pieces"
    pieces_dir.mkdir()
    dist_dir = tmp_path / "dist"

    # 1. Scaffold a temporary piece
    piece_dir = create_piece(
        slug="smoke-duet",
        title="Smoke Test Duet",
        instrumentation="Flute and Violoncello",
        subtitle="Automated verification study",
        model="gemini-2.5-pro",
        pieces_dir=pieces_dir,
    )
    assert piece_dir.name == "001-smoke-duet"

    # 2. Populate verbatim prompt and token usage
    (piece_dir / "prompt.md").write_text(
        "Compose a short two-bar-plus acoustic duet for flute and cello with a tempo change.",
        encoding="utf-8",
    )
    meta = json.loads((piece_dir / "metadata.json").read_text(encoding="utf-8"))
    meta["ai"]["tokens"] = {
        "input": 12000,
        "cached_input": 4000,
        "output": 3500,
        "thinking": 1500,
    }
    meta["generator_script"] = "scripts/generate.py"
    (piece_dir / "metadata.json").write_text(json.dumps(meta, indent=2), encoding="utf-8")

    # 3. Write a Python generator script importing vibe_lib
    gen_script = """\"\"\"Generate Smoke Test Duet using vibe_lib.\"\"\"

from pathlib import Path
from vibe_lib.lily import render_header, render_score, render_staff, write_lilypond

def main() -> None:
    header = render_header(
        title="Smoke Test Duet",
        subtitle="Automated verification study",
        instrumentation="Flute and Violoncello",
    )
    flute = render_staff(
        music=(
            '\\\\tempo "Andante" 4 = 72\\n'
            "\\\\time 4/4\\n"
            "c''4 d'' e'' g'' | a''2 g'' |\\n"
            '\\\\tempo "Allegretto" 4 = 108\\n'
            "f''4 e'' d'' c'' | d''1 \\\\bar \\\"|.\\\""
        ),
        name="Flute",
        short_name="Fl.",
        midi_instrument="flute",
        clef="treble",
    )
    cello = render_staff(
        music=(
            "\\\\time 4/4\\n"
            "c2 g | f2 c' |\\n"
            "d4 f g2 | c1 \\\\bar \\\"|.\\\""
        ),
        name="Violoncello",
        short_name="Vc.",
        midi_instrument="cello",
        clef="bass",
    )
    ly_text = render_score(staves=[flute, cello], header=header)
    write_lilypond(Path(__file__).resolve().parent.parent / "score.ly", ly_text)

if __name__ == "__main__":
    main()
"""
    (piece_dir / "scripts" / "generate.py").write_text(gen_script, encoding="utf-8")

    # 4. Run full piece build
    updated_meta = build_piece(piece_dir)

    pdf_file = piece_dir / "score.pdf"
    midi_file = piece_dir / "score.midi"
    svg_file = piece_dir / "score.scroll.svg"
    sync_file = piece_dir / "sync.json"
    xml_file = piece_dir / "score.musicxml"
    mp3_file = piece_dir / "score.mp3"

    for f in (pdf_file, midi_file, svg_file, sync_file, xml_file, mp3_file):
        assert f.is_file() and f.stat().st_size > 0, f"Missing or empty output: {f}"

    assert pdf_file.read_bytes().startswith(b"%PDF-")

    svg_text = svg_file.read_text(encoding="utf-8")
    assert "data-moment=" in svg_text
    assert "data-measure=" in svg_text
    assert '"LilyPond Serif"' not in svg_text

    sync = json.loads(sync_file.read_text(encoding="utf-8"))
    assert sync["duration_sec"] > 5.0
    assert len(sync["tempo_map"]) >= 2
    bpms = [round(t["bpm"]) for t in sync["tempo_map"]]
    assert 72 in bpms and 108 in bpms

    xml_root = ET.parse(xml_file).getroot()
    assert xml_root.tag in ("score-partwise", "score-timewise")

    probe = subprocess.run(
        ["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "json", str(mp3_file)],
        capture_output=True,
        text=True,
        check=True,
    )
    probe_dur = float(json.loads(probe.stdout)["format"]["duration"])
    assert probe_dur > 5.0

    assert "scripts/generate.py" in updated_meta["scripts_used"]
    assert "shared/python/vibe_lib/lily.py" in updated_meta["scripts_used"]
    assert updated_meta["ai"]["cost_eur"] > 0
    assert "cost_usd" not in updated_meta["ai"]
    assert updated_meta["ai"]["environmental_impact"]["energy_wh"] > 0
    assert updated_meta["ai"]["environmental_impact"]["co2_grams"] > 0
    assert updated_meta["ai"]["environmental_impact"]["water_ml"] > 0
    assert updated_meta["human_estimate"]["hours_mid"] > 0
    assert updated_meta["human_estimate"]["pay_eur_mid"] > 0
    assert "pay_usd_mid" not in updated_meta["human_estimate"]

    # Add report.md, thinking.md, and optional composer.md before building site
    (piece_dir / "report.md").write_text(
        "### Model Report\n\nGenerated via `vibe_lib` with tempo change.",
        encoding="utf-8",
    )
    sample_thinking = (
        "# AI Thinking Steps — Smoke Test Duet\n\n"
        "## Step 1 — Planning (`2026-12-01 00:00:00 UTC`)\n\n"
        "Testing flute and cello register balance.\n\n---\n\n"
        "## Step 2 — Execution (`2026-12-01 00:01:00 UTC`)\n\n"
        "Verified tempo map anchors."
    )
    (piece_dir / "thinking.md").write_text(sample_thinking, encoding="utf-8")
    (piece_dir / "composer.md").write_text(
        "Human composer note: works well on acoustic flute and cello.",
        encoding="utf-8",
    )

    # 5. Build static site from temp pieces dir
    catalog = build_site(pieces_dir=pieces_dir, dist_dir=dist_dir)
    assert catalog["totals"]["piece_count"] == 1
    assert catalog["totals"]["total_pdf_pages"] >= 1
    assert catalog["pieces"][0]["pdf_pages"] >= 1
    assert (dist_dir / "CNAME").read_text(encoding="utf-8").strip() == "vibecomposing.sebastianadams.net"
    assert (piece_dir / "preview.png").is_file() and (piece_dir / "preview.png").stat().st_size > 0
    index_html = (dist_dir / "index.html").read_text(encoding="utf-8")
    total_pages = catalog["totals"]["total_pdf_pages"]
    pages_word = "page" if total_pages == 1 else "pages"
    assert f"| {total_pages} {pages_word}" in index_html
    assert 'href="https://sebastianadams.net"' in index_html
    assert '<details class="card methodology-card">' in index_html
    assert '<summary class="methodology-subsummary">But How Do I Do It?</summary>' in index_html
    assert '<summary class="methodology-subsummary">History of Vibe Composing</summary>' in index_html
    assert '<summary class="methodology-subsummary">Can I Vibe Compose too?</summary>' in index_html
    assert "vibeprompt (at) sebastianadams (dot) net" in index_html
    assert "<em>This essay was contributed by Gemini</em>" in index_html
    assert index_html.count("<em>This essay was contributed by Gemini</em>") == 2
    for ref_url in (
        "https://arxiv.org/abs/2502.18008",
        "https://arxiv.org/abs/2402.16153",
        "https://arxiv.org/abs/2301.11325",
        "https://arxiv.org/abs/2306.05284",
        "https://en.wikipedia.org/wiki/Vibe_coding",
    ):
        assert ref_url in index_html
    assert index_html.index('class="card methodology-card"') < index_html.index('id="catalog-grid"')
    assert 'class="card-preview"' in index_html
    assert "preview.png" in index_html
    assert 'id="catalog-grid"' in index_html
    assert 'id="catalog-sort"' in index_html
    for opt_val in ("date-desc", "date-asc", "rating-desc", "rating-asc", "cost-desc", "cost-asc"):
        assert f'value="{opt_val}"' in index_html
    for attr in ("data-number=", "data-date=", "data-cost=", "data-rating-avg="):
        assert attr in index_html
    assert "&euro;" in index_html
    assert "$" not in index_html
    assert "USD" not in index_html

    out_piece = dist_dir / "pieces" / "001-smoke-duet"
    assert (out_piece / "score.pdf").is_file()
    assert (out_piece / "preview.png").is_file()
    assert (out_piece / "score.mp3").is_file()
    assert (out_piece / "score.scroll.svg").is_file()
    piece_html = (out_piece / "index.html").read_text(encoding="utf-8")
    assert 'href="https://sebastianadams.net"' in piece_html
    assert 'id="score-gutter"' in piece_html
    assert 'class="score-viewport-wrap"' in piece_html
    assert 'href="score.pdf"' in piece_html
    assert "Download PDF" in piece_html
    assert 'id="rating-widget"' in piece_html
    assert 'data-star="5"' in piece_html
    assert 'id="rating-summary"' in piece_html
    assert 'class="piece-columns"' in piece_html
    assert 'value="135"' in piece_html
    assert "API cost at time of creation" in piece_html
    assert "API cost at creation prices" not in piece_html
    assert "Estimated energy" in piece_html
    assert "Estimated water" in piece_html
    assert 'class="info-popover-trigger"' in piece_html
    for pop_id in ("popover-energy", "popover-co2", "popover-water"):
        assert f'id="{pop_id}"' in piece_html
        assert f'aria-controls="{pop_id}"' in piece_html
    for src_url in (
        "https://arxiv.org/abs/2508.15734",
        "https://epoch.ai/gradient-updates/how-much-energy-does-chatgpt-use",
        "https://arxiv.org/abs/2304.03271",
        "https://mistral.ai/news/our-contribution-to-a-global-environmental-standard-for-ai/",
        "https://www.iea.org/reports/energy-and-ai",
        "https://ember-energy.org/latest-insights/global-electricity-review-2025/",
        "https://ecologits.ai/latest/methodology/",
    ):
        assert src_url in piece_html
    assert piece_html.count("opinion of Gemini") >= 3
    assert "may be wrong" in piece_html
    assert "&euro;" in piece_html
    assert "$" not in piece_html
    assert "USD" not in piece_html

    # Verify ordering: Prompt -> AI Report -> AI Thinking Steps -> Composer's Notes
    idx_prompt = piece_html.index('id="prompt-body"')
    idx_report = piece_html.index('id="report-body"')
    idx_thinking = piece_html.index('id="thinking-body"')
    idx_composer = piece_html.index('id="composer-body"')
    assert idx_prompt < idx_report < idx_thinking < idx_composer
    assert "AI Thinking Steps" in piece_html
    assert "<hr>" in piece_html
    assert "Testing flute and cello register balance." in piece_html
    assert "Human composer note: works well on acoustic flute and cello." in piece_html

    piece_data = json.loads((out_piece / "piece-data.json").read_text(encoding="utf-8"))
    assert piece_data["thinking"] == sample_thinking
    script_ids = [s["id"] for s in piece_data["scripts"]]
    assert "scripts/generate.py" in script_ids
    assert "shared/python/vibe_lib/lily.py" in script_ids


def test_empty_catalog_site_build(tmp_path: Path) -> None:
    empty_pieces = tmp_path / "empty_pieces"
    empty_pieces.mkdir()
    dist_dir = tmp_path / "dist_empty"

    catalog = build_site(pieces_dir=empty_pieces, dist_dir=dist_dir)
    assert catalog["totals"]["piece_count"] == 0
    assert catalog["totals"]["total_pdf_pages"] == 0
    index_html = (dist_dir / "index.html").read_text(encoding="utf-8")
    assert "0:00 | 0 pages" in index_html
    assert "No Pieces Published Yet" in index_html
    assert 'id="catalog-sort"' not in index_html
    assert (dist_dir / "CNAME").is_file()
