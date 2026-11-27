"""Pure-stdlib static site generator for Vibe Composing -> dist/."""

from __future__ import annotations

import argparse
import html
import json
import shutil
from pathlib import Path
from typing import Any

REPO_ROOT = Path(__file__).resolve().parent.parent
DEFAULT_PIECES_DIR = REPO_ROOT / "pieces"
DEFAULT_DIST_DIR = REPO_ROOT / "dist"
WEB_DIR = REPO_ROOT / "web"
RATES_PATH = REPO_ROOT / "config" / "composer_rates.json"

PIECE_ASSET_FILES = (
    "score.scroll.svg",
    "score.mp3",
    "score.pdf",
    "score.midi",
    "score.musicxml",
    "score.ly",
    "sync.json",
)


def _fmt_duration(seconds: float) -> str:
    total = max(0, int(round(seconds)))
    mins, secs = divmod(total, 60)
    return f"{mins}:{secs:02d}"


def _fmt_usd(amount: float) -> str:
    if amount < 0.01 and amount > 0:
        return f"${amount:.4f}"
    return f"${amount:,.2f}"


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


def _render_index_html(catalog: dict[str, Any]) -> str:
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
            ai_cost = _fmt_usd(float(p.get("cost_usd") or 0))
            human_hours = p.get("human_hours_mid") or 0
            human_pay = _fmt_usd(float(p.get("human_pay_usd_mid") or 0))
            scripts_count = int(p.get("scripts_count") or 0)
            scripts_badge = (
                f'<span class="pill">{scripts_count} Python script{"s" if scripts_count != 1 else ""}</span>'
                if scripts_count > 0
                else ""
            )
            cards_html.append(
                f"""
      <article class="piece-card">
        <div class="piece-card-meta">
          <span class="piece-num">#{int(p.get('number') or 0):03d}</span>
          <span>{date_str}</span>
          <span>&middot;</span>
          <span>{dur}</span>
        </div>
        <h2><a href="pieces/{slug}/">{title}</a></h2>
        <p class="piece-inst">{inst}</p>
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
        catalog_body = f'<section class="catalog-grid">{"".join(cards_html)}\n    </section>'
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
  <link rel="stylesheet" href="assets/styles.css">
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
        <strong class="stat-value">{_fmt_usd(stats['total_ai_cost_usd'])}</strong>
      </div>
      <div class="stat-box">
        <span class="stat-label">Human Equivalent (Mid)</span>
        <strong class="stat-value">{stats['total_human_hours_mid']:.1f}h / {_fmt_usd(stats['total_human_pay_usd_mid'])}</strong>
      </div>
    </section>

    {catalog_body}

    <section class="card methodology-card">
      <h2>About This Project &amp; Methodology</h2>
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
    </section>
  </main>

  <footer class="site-footer">
    <div class="container">
      <span>Vibe Composing &middot; Public Domain (The Unlicense)</span>
      <span><a href="data/catalog.json">catalog.json</a></span>
    </div>
  </footer>
</body>
</html>
"""


def _render_piece_html(metadata: dict[str, Any]) -> str:
    slug = html.escape(metadata["slug"])
    title = html.escape(metadata["title"])
    subtitle = html.escape(metadata.get("subtitle") or "")
    inst = html.escape(metadata.get("instrumentation") or "Acoustic")
    date_str = html.escape(metadata.get("date") or "")
    number = int(metadata.get("number") or 0)

    ai = metadata.get("ai") or {}
    model = html.escape(ai.get("model") or "unknown")
    provider = html.escape(ai.get("provider") or "")
    tokens = ai.get("tokens") or {}
    total_toks = _fmt_tokens(tokens)
    cost_usd = _fmt_usd(float(ai.get("cost_usd") or 0.0))

    stats = metadata.get("score_stats") or {}
    duration_str = _fmt_duration(float(stats.get("duration_sec") or 0.0))
    measures = int(stats.get("measures") or 0)
    num_parts = int(stats.get("num_parts") or 1)

    human = metadata.get("human_estimate") or {}
    h_low = human.get("hours_low", 0)
    h_mid = human.get("hours_mid", 0)
    h_high = human.get("hours_high", 0)
    usd_low = _fmt_usd(float(human.get("pay_usd_low") or 0))
    usd_mid = _fmt_usd(float(human.get("pay_usd_mid") or 0))
    usd_high = _fmt_usd(float(human.get("pay_usd_high") or 0))
    eur_mid = f"&euro;{float(human.get('pay_eur_mid') or 0):,.2f}"
    tier_label = html.escape(human.get("ensemble_label") or "")
    ratio = human.get("human_to_ai_cost_ratio")
    ratio_line = f"<li><span>Cost ratio (Human / AI)</span><strong>{ratio:,.1f}&times;</strong></li>" if ratio else ""

    subtitle_html = f'<p class="piece-subtitle">{subtitle}</p>' if subtitle else ""

    return f"""<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>{title} — Vibe Composing</title>
  <link rel="stylesheet" href="../../assets/styles.css">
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
            <input id="zoom-slider" type="range" min="60" max="180" value="100" step="5">
          </label>
          <label class="inline-control checkbox-control">
            <input id="autoscroll-toggle" type="checkbox" checked>
            <span>Auto-scroll</span>
          </label>
        </div>
      </div>

      <audio id="piece-audio" preload="metadata" src="score.mp3"></audio>

      <div id="score-viewport" class="score-viewport" tabindex="0">
        <div id="score-stage" class="score-stage">
          <div id="score-svg-host" class="score-svg-host">
            <p class="muted">Loading engraved score...</p>
          </div>
          <div id="playhead" class="playhead" aria-hidden="true"></div>
        </div>
      </div>
      <p class="score-hint muted">Click anywhere on the score to seek &middot; Space to play/pause &middot; Left/Right arrows &plusmn;5s</p>
    </section>

    <div class="two-col">
      <section class="card">
        <h2>Prompt</h2>
        <div id="prompt-body" class="prompt-body">Loading prompt...</div>
      </section>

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
    </div>

    <div class="two-col">
      <section class="card">
        <h2>AI Creation &amp; Token Cost</h2>
        <ul class="metric-list">
          <li><span>Model</span><strong>{model} ({provider})</strong></li>
          <li><span>Input tokens</span><strong>{int(tokens.get('input') or 0):,}</strong></li>
          <li><span>Cached input tokens</span><strong>{int(tokens.get('cached_input') or 0):,}</strong></li>
          <li><span>Output tokens</span><strong>{int(tokens.get('output') or 0):,}</strong></li>
          <li><span>Thinking tokens</span><strong>{int(tokens.get('thinking') or 0):,}</strong></li>
          <li><span>Total tokens</span><strong>{total_toks:,}</strong></li>
          <li><span>API cost at creation prices</span><strong>{cost_usd}</strong></li>
        </ul>
      </section>

      <section class="card">
        <h2>Human Composer Equivalent</h2>
        <ul class="metric-list">
          <li><span>Ensemble tier</span><strong>{tier_label} ({num_parts} part{"s" if num_parts != 1 else ""})</strong></li>
          <li><span>Complexity multiplier</span><strong>{human.get('complexity_multiplier', 1.0)}&times;</strong></li>
          <li><span>Estimated writing time</span><strong>{h_mid} hrs (range {h_low}&ndash;{h_high} hrs)</strong></li>
          <li><span>Estimated fee (USD)</span><strong>{usd_mid} (range {usd_low}&ndash;{usd_high})</strong></li>
          <li><span>Estimated fee (EUR)</span><strong>{eur_mid}</strong></li>
          {ratio_line}
        </ul>
        <p class="muted small-note">{html.escape(human.get('methodology_summary') or '')}</p>
      </section>
    </div>
  </main>

  <footer class="site-footer">
    <div class="container">
      <span>Dedicated to the public domain under <a href="https://unlicense.org/" target="_blank" rel="noopener">The Unlicense</a></span>
      <span><a href="../../">Back to Archive</a></span>
    </div>
  </footer>

  <script src="../../assets/app.js"></script>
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

    catalog_pieces: list[dict[str, Any]] = []
    total_duration_sec = 0.0
    total_ai_cost_usd = 0.0
    total_human_hours_mid = 0.0
    total_human_pay_usd_mid = 0.0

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
        score_ly_path = piece_dir / "score.ly"
        score_ly_text = score_ly_path.read_text(encoding="utf-8") if score_ly_path.is_file() else ""
        bundled_scripts = _collect_piece_scripts(piece_dir, metadata)

        piece_data = {
            "metadata": metadata,
            "prompt": prompt_text,
            "score_ly": score_ly_text,
            "scripts": bundled_scripts,
        }
        (out_piece_dir / "piece-data.json").write_text(
            json.dumps(piece_data, indent=2) + "\n",
            encoding="utf-8",
        )
        (out_piece_dir / "index.html").write_text(
            _render_piece_html(metadata),
            encoding="utf-8",
        )

        stats = metadata.get("score_stats") or {}
        ai = metadata.get("ai") or {}
        human = metadata.get("human_estimate") or {}
        dur = float(stats.get("duration_sec") or 0.0)
        ai_cost = float(ai.get("cost_usd") or 0.0)
        h_mid = float(human.get("hours_mid") or 0.0)
        pay_mid = float(human.get("pay_usd_mid") or 0.0)

        total_duration_sec += dur
        total_ai_cost_usd += ai_cost
        total_human_hours_mid += h_mid
        total_human_pay_usd_mid += pay_mid

        catalog_pieces.append(
            {
                "slug": slug,
                "number": metadata.get("number", 0),
                "title": metadata.get("title", slug),
                "subtitle": metadata.get("subtitle", ""),
                "date": metadata.get("date", ""),
                "instrumentation": metadata.get("instrumentation", ""),
                "model": ai.get("model", ""),
                "cost_usd": ai_cost,
                "duration_sec": dur,
                "human_hours_mid": h_mid,
                "human_pay_usd_mid": pay_mid,
                "scripts_count": len(bundled_scripts),
                "license": metadata.get("license", "The Unlicense"),
            }
        )

    catalog = {
        "totals": {
            "piece_count": len(catalog_pieces),
            "total_duration_sec": round(total_duration_sec, 2),
            "total_ai_cost_usd": round(total_ai_cost_usd, 6),
            "total_human_hours_mid": round(total_human_hours_mid, 1),
            "total_human_pay_usd_mid": round(total_human_pay_usd_mid, 2),
        },
        "pieces": list(reversed(catalog_pieces)),
    }

    (dist_dir / "data" / "catalog.json").write_text(json.dumps(catalog, indent=2) + "\n", encoding="utf-8")
    (dist_dir / "index.html").write_text(_render_index_html(catalog), encoding="utf-8")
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
