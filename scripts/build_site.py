"""Pure-stdlib static site generator for Vibe Composing -> dist/."""

from __future__ import annotations

import argparse
import hashlib
import html
import json
import re
import shutil
from pathlib import Path
from typing import Any

REPO_ROOT = Path(__file__).resolve().parent.parent
DEFAULT_PIECES_DIR = REPO_ROOT / "pieces"
DEFAULT_DIST_DIR = REPO_ROOT / "dist"
WEB_DIR = REPO_ROOT / "web"

PIECE_ASSET_FILES = (
    "score.scroll.svg",
    "score.mp3",
    "score.pdf",
    "score.midi",
    "score.musicxml",
    "score.ly",
    "sync.json",
    "preview.png",
)


def _fmt_duration(seconds: float) -> str:
    total = max(0, int(round(seconds)))
    mins, secs = divmod(total, 60)
    return f"{mins}:{secs:02d}"


def _fmt_elapsed(seconds: float | None) -> str:
    if seconds is None or float(seconds) <= 0:
        return "&mdash;"
    total = int(round(float(seconds)))
    hours, rem = divmod(total, 3600)
    mins, secs = divmod(rem, 60)
    if hours > 0:
        return f"{hours}h {mins}m {secs}s"
    if mins > 0:
        return f"{mins}m {secs}s"
    return f"{secs}s"


def _fmt_eur(amount: float) -> str:
    if amount < 0.01 and amount > 0:
        return f"&euro;{amount:.4f}"
    return f"&euro;{amount:,.2f}"


def _format_inline_md(escaped_text: str) -> str:
    """Apply basic inline Markdown formatting to already HTML-escaped text."""
    out = re.sub(r"`([^`]+)`", r"<code>\1</code>", escaped_text)
    out = re.sub(r"\*\*([^*]+)\*\*", r"<strong>\1</strong>", out)
    out = re.sub(r"\*([^*]+)\*", r"<em>\1</em>", out)
    out = re.sub(
        r"\[([^\]]+)\]\((https?://[^)\s]+)\)",
        r'<a href="\2" target="_blank" rel="noopener">\1</a>',
        out,
    )
    return out


def _markdown_to_html(md_text: str) -> str:
    """Lightweight stdlib Markdown-to-HTML converter for report.md and composer.md."""
    lines = md_text.splitlines()
    blocks: list[str] = []
    para_buf: list[str] = []
    list_type: str | None = None
    list_items: list[str] = []

    def _flush_para() -> None:
        if para_buf:
            joined = " ".join(para_buf).strip()
            if joined:
                blocks.append(f"<p>{_format_inline_md(html.escape(joined))}</p>")
            para_buf.clear()

    def _flush_list() -> None:
        nonlocal list_type
        if list_items and list_type:
            items_html = "".join(f"<li>{_format_inline_md(html.escape(item))}</li>" for item in list_items)
            blocks.append(f"<{list_type}>{items_html}</{list_type}>")
            list_items.clear()
            list_type = None

    for raw in lines:
        stripped = raw.strip()
        if not stripped:
            _flush_para()
            _flush_list()
            continue

        heading_match = re.match(r"^(#{1,4})\s+(.+)$", stripped)
        if heading_match:
            _flush_para()
            _flush_list()
            level = min(4, len(heading_match.group(1)) + 1)  # Shift under card <h2>
            blocks.append(f"<h{level}>{_format_inline_md(html.escape(heading_match.group(2).strip()))}</h{level}>")
            continue

        ul_match = re.match(r"^[-*]\s+(.+)$", stripped)
        if ul_match:
            _flush_para()
            if list_type not in (None, "ul"):
                _flush_list()
            list_type = "ul"
            list_items.append(ul_match.group(1).strip())
            continue

        ol_match = re.match(r"^\d+\.\s+(.+)$", stripped)
        if ol_match:
            _flush_para()
            if list_type not in (None, "ol"):
                _flush_list()
            list_type = "ol"
            list_items.append(ol_match.group(1).strip())
            continue

        _flush_list()
        para_buf.append(stripped)

    _flush_para()
    _flush_list()
    return "\n".join(blocks)


def _fmt_tokens(tokens: dict[str, Any]) -> int:
    return sum(int(tokens.get(k) or 0) for k in ("input", "cached_input", "output", "thinking"))


def _resolve_script_file(piece_dir: Path, rel_path: str) -> tuple[Path | None, str]:
    """Resolve a script path from metadata.json -> scripts_used cleanly."""
    clean = rel_path.lstrip("/")
    if clean.startswith("shared/"):
        candidate = (REPO_ROOT / clean).resolve()
        try:
            candidate.relative_to((REPO_ROOT / "shared").resolve())
        except ValueError:
            return None, "shared"
        return (candidate if candidate.is_file() else None), "shared"

    candidate = (piece_dir / clean).resolve()
    try:
        candidate.relative_to(piece_dir.resolve())
    except ValueError:
        return None, "piece"
    return (candidate if candidate.is_file() else None), "piece"


def _collect_piece_scripts(piece_dir: Path, metadata: dict[str, Any]) -> list[dict[str, str]]:
    """Bundle all referenced Python scripts (piece-local and shared vibe_lib) for the UI."""
    scripts_out: list[dict[str, str]] = []
    seen: set[str] = set()

    configured = list(metadata.get("scripts_used") or [])
    local_dir = piece_dir / "scripts"
    if local_dir.is_dir():
        for py_file in sorted(local_dir.glob("*.py")):
            rel = f"scripts/{py_file.name}"
            if rel not in configured:
                configured.append(rel)

    for rel in configured:
        if rel in seen:
            continue
        seen.add(rel)
        path, scope = _resolve_script_file(piece_dir, rel)
        if path is None:
            continue
        code = path.read_text(encoding="utf-8")
        label = rel if scope == "shared" else rel.removeprefix("scripts/")
        scripts_out.append(
            {
                "id": rel,
                "label": label,
                "repo_path": rel if scope == "shared" else f"pieces/{piece_dir.name}/{rel}",
                "scope": scope,
                "code": code,
            }
        )
    return scripts_out


def _render_index_html(catalog: dict[str, Any], asset_version: str = "") -> str:
    v_qs = f"?v={asset_version}" if asset_version else ""
    pieces = catalog["pieces"]
    stats = catalog["totals"]

    if pieces:
        cards_html = []
        for p in pieces:
            slug = html.escape(p["slug"])
            title = html.escape(p["title"])
            inst = html.escape(p.get("instrumentation") or "Acoustic")
            date_str = html.escape(p.get("date") or "")
            model = html.escape(p.get("model") or "")
            dur = _fmt_duration(p.get("duration_sec") or 0)
            ai_cost = _fmt_eur(float(p.get("cost_eur") or 0))
            human_hours = p.get("human_hours_mid") or 0
            human_pay = _fmt_eur(float(p.get("human_pay_eur_mid") or 0))
            scripts_count = int(p.get("scripts_count") or 0)
            scripts_badge = (
                f'<span class="pill">{scripts_count} Python script{"s" if scripts_count != 1 else ""}</span>'
                if scripts_count > 0
                else ""
            )
            card_stars = "".join('<span class="star-icon">&#9733;</span>' for _ in range(5))
            piece_num = int(p.get("number") or 0)
            cost_val = float(p.get("cost_eur") or 0)
            preview_html = (
                f'<a class="card-preview" href="pieces/{slug}/" aria-label="Open scrolling score for {title}">'
                f'<img src="pieces/{slug}/preview.png{v_qs}" alt="First screen preview of {title}" loading="lazy">'
                f"</a>"
                if p.get("has_preview")
                else ""
            )
            cards_html.append(
                f"""
      <article class="piece-card" data-number="{piece_num}" data-date="{date_str}" data-cost="{cost_val:.6f}" data-rating-avg="0" data-rating-count="0">
        <div class="piece-card-meta">
          <span class="piece-num">#{piece_num:03d}</span>
          <span>{date_str}</span>
          <span>&middot;</span>
          <span>{dur}</span>
        </div>
        <h2><a href="pieces/{slug}/">{title}</a></h2>
        <p class="piece-inst">{inst}</p>
        {preview_html}
        <div class="card-rating" data-rating-slug="{slug}" aria-label="Current rating">
          <span class="card-stars" aria-hidden="true">{card_stars}</span>
          <span class="rating-summary">(0 ratings)</span>
        </div>
        <div class="pill-row">
          <span class="pill">{model}</span>
          <span class="pill">AI {ai_cost}</span>
          <span class="pill">Human ~{human_hours}h ({human_pay})</span>
          {scripts_badge}
        </div>
        <div class="piece-card-actions">
          <a class="btn btn-primary" href="pieces/{slug}/">Open Scrolling Score</a>
          <a class="btn" href="pieces/{slug}/score.pdf" download="{slug}.pdf">PDF</a>
          <a class="btn" href="pieces/{slug}/score.mp3" download="{slug}.mp3">MP3</a>
        </div>
      </article>"""
            )
        catalog_body = f"""
    <div class="catalog-toolbar">
      <h2 class="catalog-heading">Pieces</h2>
      <label class="inline-control" for="catalog-sort">
        <span>Sort by</span>
        <select id="catalog-sort" aria-label="Sort pieces">
          <option value="date-desc" selected>Date (Newest first)</option>
          <option value="date-asc">Date (Oldest first)</option>
          <option value="rating-desc">Rating (Highest first)</option>
          <option value="rating-asc">Rating (Lowest first)</option>
          <option value="cost-desc">Token Cost (Highest first)</option>
          <option value="cost-asc">Token Cost (Lowest first)</option>
        </select>
      </label>
    </div>
    <section class="catalog-grid" id="catalog-grid">{"".join(cards_html)}
    </section>"""
    else:
        catalog_body = """
    <section class="empty-catalog card">
      <h2>Archive Ready — No Pieces Published Yet</h2>
      <p>
        The scaffolding is live and waiting for Piece 001. Each new acoustic work
        scored via vibe-coding will appear here with its synchronized scrolling score,
        FluidSynth MP3, printable PDF, MusicXML, MIDI, verbatim prompt, Python generator
        scripts, token cost, and human composer equivalent.
      </p>
      <pre class="code-snippet"><code>uv run python scripts/new_piece.py my-first-piece --title "Title" --instrumentation "Flute and Cello"
uv run python scripts/build_piece.py pieces/001-my-first-piece
uv run python scripts/build_site.py</code></pre>
    </section>"""

    return f"""<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Vibe Composing — Acoustic Music Scored Through Prompts</title>
  <link rel="stylesheet" href="assets/styles.css{v_qs}">
</head>
<body>
  <header class="site-header">
    <div class="container header-inner">
      <div>
        <p class="eyebrow">Public Domain Archive &middot; The Unlicense</p>
        <h1 class="site-title">Vibe Composing</h1>
        <p class="site-subtitle">
          Original acoustic pieces scored exclusively through prompts — engraved with LilyPond,
          rendered via FluidSynth, and donated to the public domain.
        </p>
      </div>
      <div class="header-links">
        <a class="btn" href="https://github.com/sebastianadams-music/vibecomposing" target="_blank" rel="noopener">GitHub Repository</a>
      </div>
    </div>
  </header>

  <main class="container">
    <section class="summary-strip" aria-label="Archive Totals">
      <div class="stat-box">
        <span class="stat-label">Published Pieces</span>
        <strong class="stat-value">{stats['piece_count']}</strong>
      </div>
      <div class="stat-box">
        <span class="stat-label">Total Music</span>
        <strong class="stat-value">{_fmt_duration(stats['total_duration_sec'])}</strong>
      </div>
      <div class="stat-box">
        <span class="stat-label">Total AI Token Cost</span>
        <strong class="stat-value">{_fmt_eur(stats['total_ai_cost_eur'])}</strong>
      </div>
      <div class="stat-box">
        <span class="stat-label">Human Equivalent (Mid)</span>
        <strong class="stat-value">{stats['total_human_hours_mid']:.1f}h / {_fmt_eur(stats['total_human_pay_eur_mid'])}</strong>
      </div>
    </section>

    <details class="card methodology-card">
      <summary class="methodology-summary">About This Project &amp; Methodology</summary>
      <div class="methodology-content">
        <p>
          Every piece in this collection is composed through natural-language prompting, compiled into
          LilyPond, MusicXML, MIDI, FluidSynth MP3, printable PDF, and a single-line scrolling SVG score.
          Token usage and API costs are recorded at creation-time prices, alongside a transparent benchmark
          estimate of how many hours and what commissioning fee (referencing New Music USA / ISM / CMC
          guidelines) an average professional human composer would charge for equivalent acoustic work.
        </p>
        <p class="muted">
          All scores, audio renders, prompts, and generator scripts are released unconditionally into
          the public domain under <a href="https://unlicense.org/" target="_blank" rel="noopener">The Unlicense</a>.
        </p>
      </div>
    </details>

    {catalog_body}
  </main>

  <footer class="site-footer">
    <div class="container">
      <span>Vibe Composing &middot; Public Domain (The Unlicense)</span>
      <span><a href="data/catalog.json">catalog.json</a></span>
    </div>
  </footer>
  <script src="assets/app.js{v_qs}"></script>
</body>
</html>
"""


def _render_piece_html(
    metadata: dict[str, Any],
    report_html: str = "",
    composer_html: str = "",
    asset_version: str = "",
) -> str:
    v_qs = f"?v={asset_version}" if asset_version else ""
    slug = html.escape(metadata["slug"])
    title = html.escape(metadata["title"])
    subtitle = html.escape(metadata.get("subtitle") or "")
    inst = html.escape(metadata.get("instrumentation") or "Acoustic")
    date_str = html.escape(metadata.get("date") or "")
    number = int(metadata.get("number") or 0)

    ai = metadata.get("ai") or {}
    model = html.escape(ai.get("model") or "unknown")
    provider = html.escape(ai.get("provider") or "")
    time_taken_str = _fmt_elapsed(ai.get("generation_time_sec"))
    tokens = ai.get("tokens") or {}
    total_toks = _fmt_tokens(tokens)
    cost_eur = _fmt_eur(float(ai.get("cost_eur") or 0.0))

    env = ai.get("environmental_impact") or {}
    energy_wh = float(env.get("energy_wh") or 0.0)
    co2_grams = float(env.get("co2_grams") or 0.0)
    water_ml = float(env.get("water_ml") or 0.0)
    env_note = html.escape(env.get("methodology_summary") or "")

    stats = metadata.get("score_stats") or {}
    duration_str = _fmt_duration(float(stats.get("duration_sec") or 0.0))
    measures = int(stats.get("measures") or 0)
    num_parts = int(stats.get("num_parts") or 1)

    human = metadata.get("human_estimate") or {}
    h_low = human.get("hours_low", 0)
    h_mid = human.get("hours_mid", 0)
    h_high = human.get("hours_high", 0)
    eur_low = _fmt_eur(float(human.get("pay_eur_low") or 0))
    eur_mid = _fmt_eur(float(human.get("pay_eur_mid") or 0))
    eur_high = _fmt_eur(float(human.get("pay_eur_high") or 0))
    tier_label = html.escape(human.get("ensemble_label") or "")
    ratio = human.get("human_to_ai_cost_ratio")
    ratio_line = f"<li><span>Cost ratio (Human / AI)</span><strong>{ratio:,.1f}&times;</strong></li>" if ratio else ""

    subtitle_html = f'<p class="piece-subtitle">{subtitle}</p>' if subtitle else ""

    report_section = ""
    if report_html.strip():
        report_section = f"""
        <div class="subpanel-divider"></div>
        <h2 class="subpanel-heading">AI Report</h2>
        <div id="report-body" class="markdown-body">{report_html}</div>"""

    composer_section = ""
    if composer_html.strip():
        composer_section = f"""
        <div class="subpanel-divider"></div>
        <h2 class="subpanel-heading">Composer&rsquo;s Notes</h2>
        <div id="composer-body" class="markdown-body">{composer_html}</div>"""

    star_buttons = "".join(
        f'<button class="star-btn" type="button" data-star="{i}" aria-label="Rate {i} out of 5 stars" title="{i} star{"s" if i != 1 else ""}">&#9733;</button>'
        for i in range(1, 6)
    )

    return f"""<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>{title} — Vibe Composing</title>
  <link rel="stylesheet" href="../../assets/styles.css{v_qs}">
</head>
<body class="piece-page">
  <header class="site-header compact">
    <div class="container header-inner">
      <div>
        <nav class="breadcrumb"><a href="../../">&larr; All Pieces</a> &middot; Piece #{number:03d}</nav>
        <h1 class="site-title">{title}</h1>
        {subtitle_html}
        <p class="piece-byline">
          <span>{inst}</span>
          <span>&middot;</span>
          <span>{date_str}</span>
          <span>&middot;</span>
          <span>{duration_str}</span>
          <span>&middot;</span>
          <span>{measures} bars</span>
          <span>&middot;</span>
          <a href="https://unlicense.org/" target="_blank" rel="noopener">Public Domain (The Unlicense)</a>
        </p>
        <div class="rating-widget" id="rating-widget" data-slug="{slug}" aria-label="Piece rating">
          <div class="star-buttons" role="radiogroup" aria-label="Rate out of 5 stars">
            {star_buttons}
          </div>
          <span class="rating-summary" id="rating-summary">(0 ratings)</span>
        </div>
      </div>
      <div class="download-bar" aria-label="Score Downloads">
        <a class="btn btn-primary" href="score.pdf" download="{slug}.pdf">Download PDF</a>
        <a class="btn" href="score.mp3" download="{slug}.mp3">MP3</a>
        <a class="btn" href="score.musicxml" download="{slug}.musicxml">MusicXML</a>
        <a class="btn" href="score.midi" download="{slug}.midi">MIDI</a>
        <a class="btn" href="score.ly" download="{slug}.ly">LilyPond (.ly)</a>
      </div>
    </div>
  </header>

  <main class="container piece-main">
    <section class="score-player card" aria-label="Scrolling Score Player">
      <div class="transport-bar">
        <div class="transport-group">
          <button id="play-btn" class="btn btn-primary" type="button" aria-label="Play or pause">Play</button>
          <button id="back-btn" class="btn" type="button" title="Back 5 seconds">-5s</button>
          <button id="fwd-btn" class="btn" type="button" title="Forward 5 seconds">+5s</button>
          <span id="time-readout" class="mono-readout">0:00 / {duration_str}</span>
          <span id="bar-readout" class="pill">Bar 1</span>
        </div>

        <input id="seek-slider" type="range" min="0" max="1000" value="0" step="1" aria-label="Audio timeline">

        <div class="transport-group">
          <label class="inline-control">
            <span>Speed</span>
            <select id="speed-select">
              <option value="0.5">0.5&times;</option>
              <option value="0.75">0.75&times;</option>
              <option value="1" selected>1&times;</option>
              <option value="1.25">1.25&times;</option>
            </select>
          </label>
          <label class="inline-control">
            <span>Zoom</span>
            <input id="zoom-slider" type="range" min="60" max="220" value="135" step="5">
          </label>
          <label class="inline-control checkbox-control">
            <input id="autoscroll-toggle" type="checkbox" checked>
            <span>Auto-scroll</span>
          </label>
        </div>
      </div>

      <audio id="piece-audio" preload="metadata" src="score.mp3"></audio>

      <div class="score-viewport-wrap">
        <div id="score-gutter" class="score-gutter" aria-label="Instruments" hidden></div>
        <div id="score-viewport" class="score-viewport" tabindex="0">
          <div id="score-stage" class="score-stage">
            <div id="score-svg-host" class="score-svg-host">
              <p class="muted">Loading engraved score...</p>
            </div>
            <div id="playhead" class="playhead" aria-hidden="true"></div>
          </div>
        </div>
      </div>
      <p class="score-hint muted">Click anywhere on the score to seek &middot; Space to play/pause &middot; Left/Right arrows &plusmn;5s</p>
    </section>

    <div class="piece-columns">
      <div class="piece-col-stack">
        <section class="card">
          <h2>Prompt</h2>
          <div id="prompt-body" class="prompt-body">Loading prompt...</div>{report_section}{composer_section}
        </section>
      </div>

      <div class="piece-col-stack">
        <section class="card">
          <div class="panel-header">
            <h2>Python Scripts Used</h2>
            <div class="script-nav">
              <select id="script-select" aria-label="Select Python script"></select>
              <button id="script-prev" class="btn" type="button" title="Previous script">&larr;</button>
              <button id="script-next" class="btn" type="button" title="Next script">&rarr;</button>
              <button id="script-copy" class="btn" type="button">Copy</button>
            </div>
          </div>
          <p id="script-path-label" class="muted mono-small"></p>
          <div id="script-viewer" class="code-viewer">
            <pre><code id="script-code">Loading scripts...</code></pre>
          </div>
        </section>

        <section class="card">
          <h2>AI Creation &amp; Token Cost</h2>
          <ul class="metric-list">
            <li><span>Model</span><strong>{model} ({provider})</strong></li>
            <li><span>Time taken</span><strong>{time_taken_str}</strong></li>
            <li><span>Input tokens</span><strong>{int(tokens.get('input') or 0):,}</strong></li>
            <li><span>Cached input tokens</span><strong>{int(tokens.get('cached_input') or 0):,}</strong></li>
            <li><span>Output tokens</span><strong>{int(tokens.get('output') or 0):,}</strong></li>
            <li><span>Thinking tokens</span><strong>{int(tokens.get('thinking') or 0):,}</strong></li>
            <li><span>Total tokens</span><strong>{total_toks:,}</strong></li>
            <li><span>API cost at time of creation</span><strong>{cost_eur}</strong></li>
            <li><span>Estimated energy</span><strong>{energy_wh:.2f} Wh</strong></li>
            <li><span>Estimated CO<sub>2</sub></span><strong>{co2_grams:.2f} g CO<sub>2</sub>e</strong></li>
            <li><span>Estimated water</span><strong>{water_ml:.1f} mL</strong></li>
          </ul>
          <p class="muted small-note">{env_note}</p>
        </section>

        <section class="card">
          <h2>Human Composer Equivalent</h2>
          <ul class="metric-list">
            <li><span>Ensemble tier</span><strong>{tier_label} ({num_parts} part{"s" if num_parts != 1 else ""})</strong></li>
            <li><span>Complexity multiplier</span><strong>{human.get('complexity_multiplier', 1.0)}&times;</strong></li>
            <li><span>Estimated writing time</span><strong>{h_mid} hrs (range {h_low}&ndash;{h_high} hrs)</strong></li>
            <li><span>Estimated fee (EUR)</span><strong>{eur_mid} (range {eur_low}&ndash;{eur_high})</strong></li>
            {ratio_line}
          </ul>
          <p class="muted small-note">{html.escape(human.get('methodology_summary') or '')}</p>
        </section>
      </div>
    </div>
  </main>

  <footer class="site-footer">
    <div class="container">
      <span>Dedicated to the public domain under <a href="https://unlicense.org/" target="_blank" rel="noopener">The Unlicense</a></span>
      <span><a href="../../">Back to Archive</a></span>
    </div>
  </footer>

  <script src="../../assets/app.js{v_qs}"></script>
</body>
</html>
"""


def build_site(
    pieces_dir: Path = DEFAULT_PIECES_DIR,
    dist_dir: Path = DEFAULT_DIST_DIR,
) -> dict[str, Any]:
    """Build the entire static site into dist_dir using Python stdlib only."""
    pieces_dir = pieces_dir.resolve()
    dist_dir = dist_dir.resolve()

    if dist_dir.exists():
        shutil.rmtree(dist_dir)
    dist_dir.mkdir(parents=True, exist_ok=True)
    (dist_dir / "assets").mkdir(parents=True, exist_ok=True)
    (dist_dir / "data").mkdir(parents=True, exist_ok=True)
    (dist_dir / "pieces").mkdir(parents=True, exist_ok=True)

    # Copy CNAME, .nojekyll, and shared frontend assets
    cname_src = WEB_DIR / "CNAME"
    if cname_src.is_file():
        shutil.copy2(cname_src, dist_dir / "CNAME")
    (dist_dir / ".nojekyll").write_text("", encoding="utf-8")
    shutil.copy2(WEB_DIR / "styles.css", dist_dir / "assets" / "styles.css")
    shutil.copy2(WEB_DIR / "app.js", dist_dir / "assets" / "app.js")
    asset_hash = hashlib.sha256(
        (WEB_DIR / "styles.css").read_bytes() + (WEB_DIR / "app.js").read_bytes()
    ).hexdigest()[:8]

    catalog_pieces: list[dict[str, Any]] = []
    total_duration_sec = 0.0
    total_ai_cost_eur = 0.0
    total_human_hours_mid = 0.0
    total_human_pay_eur_mid = 0.0

    if pieces_dir.is_dir():
        piece_dirs = sorted(
            [p for p in pieces_dir.iterdir() if p.is_dir() and (p / "metadata.json").is_file()],
            key=lambda p: p.name,
        )
    else:
        piece_dirs = []

    for piece_dir in piece_dirs:
        metadata = json.loads((piece_dir / "metadata.json").read_text(encoding="utf-8"))
        slug = metadata.get("slug") or piece_dir.name
        metadata["slug"] = slug

        out_piece_dir = dist_dir / "pieces" / slug
        out_piece_dir.mkdir(parents=True, exist_ok=True)

        for fname in PIECE_ASSET_FILES:
            src_file = piece_dir / fname
            if src_file.is_file():
                shutil.copy2(src_file, out_piece_dir / fname)

        prompt_path = piece_dir / (metadata.get("prompt_file") or "prompt.md")
        prompt_text = prompt_path.read_text(encoding="utf-8") if prompt_path.is_file() else ""
        report_path = piece_dir / (metadata.get("report_file") or "report.md")
        report_text = report_path.read_text(encoding="utf-8") if report_path.is_file() else ""
        composer_path = piece_dir / "composer.md"
        composer_text = composer_path.read_text(encoding="utf-8") if composer_path.is_file() else ""

        report_html = _markdown_to_html(report_text) if report_text.strip() else ""
        composer_html = _markdown_to_html(composer_text) if composer_text.strip() else ""

        score_ly_path = piece_dir / "score.ly"
        score_ly_text = score_ly_path.read_text(encoding="utf-8") if score_ly_path.is_file() else ""
        bundled_scripts = _collect_piece_scripts(piece_dir, metadata)

        piece_data = {
            "metadata": metadata,
            "prompt": prompt_text,
            "report": report_text,
            "composer_notes": composer_text,
            "score_ly": score_ly_text,
            "scripts": bundled_scripts,
        }
        (out_piece_dir / "piece-data.json").write_text(
            json.dumps(piece_data, indent=2) + "\n",
            encoding="utf-8",
        )
        (out_piece_dir / "index.html").write_text(
            _render_piece_html(
                metadata,
                report_html=report_html,
                composer_html=composer_html,
                asset_version=asset_hash,
            ),
            encoding="utf-8",
        )

        stats = metadata.get("score_stats") or {}
        ai = metadata.get("ai") or {}
        human = metadata.get("human_estimate") or {}
        dur = float(stats.get("duration_sec") or 0.0)
        ai_cost_eur = float(ai.get("cost_eur") or 0.0)
        h_mid = float(human.get("hours_mid") or 0.0)
        pay_eur_mid = float(human.get("pay_eur_mid") or 0.0)

        total_duration_sec += dur
        total_ai_cost_eur += ai_cost_eur
        total_human_hours_mid += h_mid
        total_human_pay_eur_mid += pay_eur_mid

        catalog_pieces.append(
            {
                "slug": slug,
                "number": metadata.get("number", 0),
                "title": metadata.get("title", slug),
                "subtitle": metadata.get("subtitle", ""),
                "date": metadata.get("date", ""),
                "instrumentation": metadata.get("instrumentation", ""),
                "model": ai.get("model", ""),
                "cost_eur": round(ai_cost_eur, 6),
                "duration_sec": dur,
                "human_hours_mid": h_mid,
                "human_pay_eur_mid": round(pay_eur_mid, 2),
                "scripts_count": len(bundled_scripts),
                "has_preview": (piece_dir / "preview.png").is_file(),
                "license": metadata.get("license", "The Unlicense"),
            }
        )

    catalog = {
        "totals": {
            "piece_count": len(catalog_pieces),
            "total_duration_sec": round(total_duration_sec, 2),
            "total_ai_cost_eur": round(total_ai_cost_eur, 6),
            "total_human_hours_mid": round(total_human_hours_mid, 1),
            "total_human_pay_eur_mid": round(total_human_pay_eur_mid, 2),
        },
        "pieces": list(reversed(catalog_pieces)),
    }

    (dist_dir / "data" / "catalog.json").write_text(json.dumps(catalog, indent=2) + "\n", encoding="utf-8")
    (dist_dir / "index.html").write_text(_render_index_html(catalog, asset_version=asset_hash), encoding="utf-8")
    return catalog


def main() -> int:
    parser = argparse.ArgumentParser(description="Build the Vibe Composing static website into dist/.")
    parser.add_argument("--pieces-dir", type=Path, default=DEFAULT_PIECES_DIR)
    parser.add_argument("--dist-dir", type=Path, default=DEFAULT_DIST_DIR)
    args = parser.parse_args()

    catalog = build_site(pieces_dir=args.pieces_dir, dist_dir=args.dist_dir)
    print(f"Built static site in {args.dist_dir} ({catalog['totals']['piece_count']} pieces)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
