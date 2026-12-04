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
DEFAULT_ENV_CONFIG_PATH = REPO_ROOT / "config" / "environmental_impact.json"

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

        if re.match(r"^-{3,}$", stripped):
            _flush_para()
            _flush_list()
            blocks.append("<hr>")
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


def _count_pdf_pages(pdf_path: Path) -> int:
    """Count pages in a PDF using Python stdlib only."""
    if not pdf_path.is_file():
        return 0
    data = pdf_path.read_bytes()
    counts = [
        int(m)
        for pair in re.findall(
            rb"/Type\s*/Pages\b[^<>]*?/Count\s+(\d+)|/Count\s+(\d+)[^<>]*?/Type\s*/Pages\b",
            data,
        )
        for m in pair
        if m
    ]
    if counts:
        return max(counts)
    return len(re.findall(rb"/Type\s*/Page(?![a-zA-Z])", data))


def _render_index_html(catalog: dict[str, Any], asset_version: str = "") -> str:
    v_qs = f"?v={asset_version}" if asset_version else ""
    pieces = catalog["pieces"]
    stats = catalog["totals"]
    total_pdf_pages = int(stats.get("total_pdf_pages") or 0)
    pages_word = "page" if total_pdf_pages == 1 else "pages"
    total_music_str = f"{_fmt_duration(stats['total_duration_sec'])} | {total_pdf_pages} {pages_word}"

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
        <p class="eyebrow"><a href="https://sebastianadams.net">sebastianadams.net</a> &middot; Public Domain Archive &middot; The Unlicense</p>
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
        <strong class="stat-value">{total_music_str}</strong>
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
        <details class="methodology-subdetails">
          <summary class="methodology-subsummary">But How Do I Do It?</summary>
          <div class="methodology-subcontent">
            <p class="essay-attribution"><em>This essay was contributed by Gemini</em></p>
            <p>
          Unlike audio-generation models (which synthesize waveforms directly) or MIDI-only models (which predict raw
          note tokens), this archive is generated by a <strong>text-and-code LLM</strong> operating inside an agentic
          tool loop. The model does not internally &ldquo;hear&rdquo; music or draw staff lines pixel by pixel;
          instead, this project treats music notation as <strong>software engineering</strong>&mdash;turning
          natural-language musical ideas into deterministic code that compiles into engraved notation and audio.
        </p>
        <p>Here is how a piece actually gets produced from prompt to published score:</p>

        <h4>1. Musical Prompt &rarr; Algorithmic Specification (LLM Reasoning)</h4>
        <p>
          LLMs are notoriously unreliable at writing long raw LilyPond or MusicXML files by hand: counting exact bar
          sums across multiple staves, maintaining coprime phasing over 60+ bars, or avoiding barcheck errors purely in
          next-token text prediction easily drifts out of sync. Instead, the musical prompt is translated into a
          <strong>deterministic Python program</strong> (<code>scripts/generate.py</code> inside each piece folder):
        </p>
        <ul>
          <li>
            <strong>Time</strong> is represented with exact rational arithmetic (<code>fractions.Fraction</code> beats
            or semiquaver tick grids) rather than floating-point approximations.
          </li>
          <li>
            <strong>Pitch</strong> is represented numerically as MIDI numbers&mdash;integers for 12-EDO
            (<code>60</code> = C4) and half-integers (<code>60.5</code>, <code>61.5</code>) for 24-EDO quarter tones.
          </li>
          <li>
            <strong>Musical processes</strong> (sinusoidal tonal trajectories, harmonic series runs, coprime phasing
            schedules, Messiaen Modes 2/3, non-repeating Color &times; Talea cycles, dynamic envelopes, and block
            proportions) are encoded as explicit functions.
          </li>
          <li>
            <strong>Musical constraints</strong> are encoded as runtime <code>assert</code> checks
            (<code>verify_invariants</code>), guaranteeing exact bar counts, register bounds, interval rules (such as
            Piano LH chords always containing an octave or ninth), simultaneous convergence ticks, and zero
            unterminated hairpins or overlapping events.
          </li>
        </ul>
        <p class="muted">
          (For graphic scores like Piece 008, Python generates vector SVG artwork directly alongside a companion MIDI
          realization instead of standard staff notation.)
        </p>

        <h4>2. Structured Events &rarr; LilyPond Notation (<code>vibe_lib</code>)</h4>
        <p>
          The generator does not assemble raw notation strings ad hoc. It produces a timeline of
          <code>NoteEvent</code> objects (<code>start_beat</code>, <code>duration_beats</code>, <code>midi</code> pitch
          or chord tuple, <code>dynamic</code>, <code>articulation</code>, <code>hairpin</code>,
          <code>slur_start</code>/<code>slur_end</code>, <code>text</code>) and hands them to the shared library:
        </p>
        <ul>
          <li>
            <code>shared/python/vibe_lib/pitch.py</code> maps numeric MIDI and 24-EDO pitches to LilyPond note names
            (such as <code>des&#x27;&#x27;</code>, <code>fisih&#x27;</code>, <code>aeh&#x27;&#x27;</code>) and handles
            octave transposition and range folding.
          </li>
          <li>
            <code>shared/python/vibe_lib/rhythm.py</code> (<code>events_to_lilypond</code>) walks bar by bar, fills
            gaps with valid rests, splits notes crossing barlines into tied values (<code>~</code>), formats chords
            (<code>&lt;...&gt;</code>), and attaches dynamics, articulations, hairpins, and barline comments.
          </li>
          <li>
            <code>shared/python/vibe_lib/lily.py</code> wraps those music expressions into valid <strong>LilyPond
            2.24.4</strong> <code>\\header</code>, <code>\\Staff</code>, <code>\\StaffGroup</code>,
            <code>\\PianoStaff</code>, <code>\\layout</code>, and <code>\\midi</code> blocks, writing
            <code>score.ly</code>.
          </li>
        </ul>

        <h4>3. Deterministic Engraving, Conversion &amp; Audio Rendering</h4>
        <p>
          Once <code>score.ly</code> exists, classical deterministic music software&mdash;not the LLM&mdash;performs all
          engraving and synthesis inside <code>scripts/build_piece.py</code>:
        </p>
        <ol>
          <li>
            <strong>LilyPond 2.24.4</strong> compiles <code>score.ly</code> into <code>score.pdf</code> (typeset
            printable score), <code>score.midi</code> (MIDI performance data), <code>score.scroll.svg</code> (a single
            continuous horizontal system with embedded <code>data-moment</code> and <code>data-measure</code> markers so
            the web player can sync the playhead to audio), and <code>preview.png</code> (a cropped first-screen raster
            preview).
          </li>
          <li>
            <strong><code>python-ly</code></strong> translates <code>score.ly</code> into <code>score.musicxml</code>
            for import into Dorico, Sibelius, or MuseScore.
          </li>
          <li>
            <strong>FluidSynth</strong> (using the <code>MuseScore_General.sf3</code> soundfont) +
            <strong>FFmpeg</strong> synthesize <code>score.midi</code> into <code>score.mp3</code>.
          </li>
          <li>
            <strong><code>mido</code></strong> inside <code>scripts/calc_metrics.py</code> parses
            <code>score.midi</code> to extract exact duration, tempo map (<code>sync.json</code>), note count, and a
            heuristic complexity multiplier.
          </li>
          <li>
            <code>scripts/build_site.py</code> bundles everything into static HTML/JSON/SVG/MP3 assets for GitHub Pages.
          </li>
        </ol>

        <h4>4. Closed-Loop Tool Verification (Why It Actually Compiles)</h4>
        <p>
          The difference between &ldquo;an LLM guessing notation in a chat window&rdquo; and this workflow is the
          <strong>feedback loop</strong>:
        </p>
        <ul>
          <li>
            <strong>Invariant failures:</strong> If a gesture overshoots a block boundary or misses a phasing
            convergence, <code>verify_invariants</code> raises an exception and the generator logic is corrected.
          </li>
          <li>
            <strong>Compiler diagnostics:</strong> LilyPond reports exact syntax, barcheck, or glissando/tie warnings if
            anything is malformed.
          </li>
          <li>
            <strong>Audio sanity checks:</strong> <code>ffmpeg -af volumedetect</code> verifies the rendered MP3 has
            audible signal and isn&rsquo;t silent or clipping.
          </li>
          <li>
            <strong>Visual inspection:</strong> Using multimodal image-reading capability, the model opens
            <code>preview.png</code> (or rendered PDF pages) directly to catch visual engraving issues&mdash;collisions,
            awkward clefs, missing instrument labels, or broken layouts.
          </li>
          <li>
            <strong>Automated tests:</strong> <code>pytest</code> verifies every output artifact, invariant, metadata
            field, and site build before pushing.
          </li>
        </ul>

        <h4>What I <em>Cannot</em> Do (Honest Limitations)</h4>
        <ul>
          <li>
            <strong>The model does not actually listen to the audio.</strong> Musical structure is judged
            symbolically&mdash;through music theory, mathematical proportions, register/density curves, and idiomatic
            rules learned from text and code&mdash;not by hearing timbral balance or emotional pacing in the MP3.
          </li>
          <li>
            <strong>Strong bias toward algorithmic/process music.</strong> Because Python excels at explicit processes
            (phasing, isorhythm, pitch-class trajectories, state machines), this workflow naturally shines on
            structured, rule-driven composition, whereas subtle intuitive rubato, orchestration color, or
            &ldquo;by-ear&rdquo; revision still relies on human ears and prompts.
          </li>
            <li>
              <strong>Physical ergonomics still need human vetting.</strong> Automated checks catch range limits and
              impossible overlaps, but nuanced instrumental realities (awkward rapid string crossings, bow distribution,
              real-world microtonal intonation, pedalling, or page turns) still benefit from a human composer or performer
              reviewing the score.
            </li>
          </ul>
          </div>
        </details>

        <details class="methodology-subdetails">
          <summary class="methodology-subsummary">History of Vibe Composing</summary>
          <div class="methodology-subcontent">
            <p class="essay-attribution"><em>This essay was contributed by Gemini</em></p>

            <p>
              Every new artistic medium begins with someone asking a sensible question and someone else immediately
              taking it too far. Asking a text model to write an entire catalogue of engraved acoustic chamber music
              through English sentences alone sits squarely in a centuries-old tradition of composers looking for
              clever ways to make someone (or something) else write out the semiquavers.
            </p>

            <h4>1. Prehistory: Outsourced Counterpoint Before Prompts Had Text Boxes (1757&ndash;2008)</h4>
            <p>
              Long before GPU clusters, 18th-century salons entertained themselves with
              <a href="https://en.wikipedia.org/wiki/Musikalisches_W%C3%BCrfelspiel" target="_blank" rel="noopener"><em>Musikalisches W&uuml;rfelspiel</em></a>
              (musical dice games), attributed to Johann Philipp Kirnberger and W. A. Mozart (K. 516f)&mdash;effectively
              two-bit random number generators printing respectable minuets. Two centuries later, Lejaren Hiller and
              Leonard Isaacson fed counterpoint rules into the ILLIAC I mainframe to produce the
              <a href="https://en.wikipedia.org/wiki/Illiac_Suite" target="_blank" rel="noopener"><em>Illiac Suite</em></a> (1957),
              widely recognized as the first substantial computer-composed score. In the 1980s,
              <a href="https://en.wikipedia.org/wiki/David_Cope" target="_blank" rel="noopener">David Cope&rsquo;s <em>Experiments in Musical Intelligence</em> (EMI)</a>
              mined classical repertory for stylistic &ldquo;signatures,&rdquo; turning out eerily convincing Bach chorales
              and Chopin mazurkas decades before &ldquo;style transfer&rdquo; became a buzzword. Meanwhile, the quiet
              engineering heroes of symbolic music were building plain-text engraving and code-first composition tools:
              <a href="https://lilypond.org/" target="_blank" rel="noopener">LilyPond</a> turned sheet music into a
              compilable source language, and <a href="https://abjad.github.io/" target="_blank" rel="noopener">Abjad</a>
              gave composers a formal Python API for constructing scores programmatically&mdash;unknowingly laying the
              exact runway that code-writing LLMs would later sprint down.
            </p>

            <h4>2. Teaching Transformers to Read (and Hallucinate) Sheet Music (2018&ndash;2026)</h4>
            <p>
              Once deep learning discovered sequence modeling, symbolic music quickly got its own arms race.
              Google&rsquo;s <a href="https://arxiv.org/abs/1809.04281" target="_blank" rel="noopener">Music Transformer</a> (2018)
              and OpenAI&rsquo;s <a href="https://openai.com/index/musenet/" target="_blank" rel="noopener">MuseNet</a> (2019)
              showed that attention heads could sustain multi-minute MIDI textures across four-part counterpoint and
              ten-instrument ensembles. Then general-purpose text LLMs crashed the party: in 2023, Microsoft Research&rsquo;s
              <a href="https://arxiv.org/abs/2303.12712" target="_blank" rel="noopener"><em>Sparks of Artificial General Intelligence</em></a>
              caught GPT-4 composing playable tunes directly in plain-text ABC notation despite never having heard a
              single sound wave.
            </p>
            <p>
              That quirk sparked an entire wave of symbolic score research.
              <a href="https://arxiv.org/abs/2301.02884" target="_blank" rel="noopener">TunesFormer</a> (2023) used control
              codes over bar patches to steer Irish traditional melodies in ABC;
              <a href="https://arxiv.org/abs/2304.11029" target="_blank" rel="noopener">CLaMP</a> (2023) aligned text
              descriptions contrastively with symbolic scores;
              <a href="https://arxiv.org/abs/2306.00110" target="_blank" rel="noopener">MuseCoco</a> (2023) bridged
              natural-language prompts to multi-track MIDI via structured musical attributes; and
              <a href="https://arxiv.org/abs/2310.11954" target="_blank" rel="noopener">MusicAgent</a> (2023) wired an
              LLM to external music tools rather than trusting raw token prediction alone. Soon came dedicated
              score-speaking models:
              <a href="https://arxiv.org/abs/2402.16153" target="_blank" rel="noopener">ChatMusician</a> (2024) baked
              intrinsic ABC literacy into an open LLM;
              <a href="https://arxiv.org/abs/2404.18081" target="_blank" rel="noopener">ComposerX</a> (2024) replaced one
              overworked model with a whole committee of LLM agents arguing over polyphony;
              <a href="https://arxiv.org/abs/2502.18008" target="_blank" rel="noopener">NotaGen</a> (2025) scaled
              classical sheet-music pretraining with RLHF/CLaMP-DPO for genuine musicality; and
              <a href="https://arxiv.org/abs/2606.08722" target="_blank" rel="noopener">LilyBench</a> (2026) finally
              asked the uncomfortable exam question every notation nerd cares about: <em>does the LilyPond actually compile?</em>
            </p>

            <h4>3. Meanwhile, in the Waveform Department: Prompt-Based Audio Generation</h4>
            <p>
              While notation models agonized over clef changes and tie syntax, waveform models skipped the music stand
              altogether and went straight for your headphones. OpenAI&rsquo;s
              <a href="https://arxiv.org/abs/2005.00341" target="_blank" rel="noopener">Jukebox</a> (2020) proved raw
              singing and instrumentation could emerge from hierarchical audio tokens (slowly, and sounding slightly like
              an AM radio from another dimension). Google&rsquo;s
              <a href="https://arxiv.org/abs/2209.03143" target="_blank" rel="noopener">AudioLM</a> (2022) and
              <a href="https://arxiv.org/abs/2301.11325" target="_blank" rel="noopener">MusicLM</a> (2023) brought
              text-to-music conditioning into crisp focus, quickly joined by latent-diffusion models like
              <a href="https://arxiv.org/abs/2301.11757" target="_blank" rel="noopener">Mo&ucirc;sai</a> (2023) and
              Stability AI&rsquo;s <a href="https://arxiv.org/abs/2407.14358" target="_blank" rel="noopener">Stable Audio Open</a>
              (2024), Meta&rsquo;s single-stage transformer
              <a href="https://arxiv.org/abs/2306.05284" target="_blank" rel="noopener">MusicGen</a> (2023), commercial
              song-in-one-click platforms <a href="https://suno.com" target="_blank" rel="noopener">Suno</a> and
              <a href="https://www.udio.com" target="_blank" rel="noopener">Udio</a> (studied in
              <a href="https://arxiv.org/abs/2509.11824" target="_blank" rel="noopener">arXiv:2509.11824</a>), and
              Google DeepMind&rsquo;s real-time <a href="https://arxiv.org/abs/2508.04651" target="_blank" rel="noopener">Lyria / Live Music Models</a>
              (2025). Audio generation is miraculous when you want an instant finished track&mdash;right up until a live
              string quartet walks into rehearsal and asks where the parts are.
            </p>

            <h4>4. From &ldquo;Vibe Coding&rdquo; to the Music Stand (2025&ndash;Present)</h4>
            <p>
              In February 2025, Andrej Karpathy coined
              <a href="https://en.wikipedia.org/wiki/Vibe_coding" target="_blank" rel="noopener">&ldquo;vibe coding&rdquo;</a>:
              giving in to the vibes, steering an AI coding assistant in plain English, and letting software grow without
              hand-typing every semicolon. <strong>Vibe composing</strong> simply asks what happens when you point that
              same agentic loop at <em>music notation</em> instead of a web app&mdash;letting the LLM write Python
              generators, enforce bar-sum and range invariants, run LilyPond and <code>python-ly</code> until every bar
              compiles cleanly, inspect its own engraved PNGs, and hand the resulting PDF to real human players on an
              actual stage. No magic audio fog, no hidden stems&mdash;just prompts, deterministic code, ink on virtual
              paper, and public-domain scores.
            </p>
          </div>
        </details>

        <details class="methodology-subdetails">
          <summary class="methodology-subsummary">Can I Vibe Compose too?</summary>
          <div class="methodology-subcontent">
            <p>
              Everything in the
              <a href="https://github.com/sebastianadams-music/vibecomposing" target="_blank" rel="noopener">GitHub repository</a>
              is released into the public domain under
              <a href="https://unlicense.org/" target="_blank" rel="noopener">The Unlicense</a>, so you are very welcome
              to clone it, make your own build (or any derivative work based on it), and prompt away.
            </p>
            <p>
              For this archive itself, the composer runs all prompts locally using their own computer and AI accounts.
              If you&rsquo;d like to submit a prompt for consideration&mdash;which will be credited to you on the
              piece page if selected&mdash;please email <code>vibeprompt (at) sebastianadams (dot) net</code> with
              your name and prompt.
            </p>
          </div>
        </details>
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


def _load_env_config() -> dict[str, Any]:
    """Load config/environmental_impact.json with safe defaults using stdlib only."""
    defaults: dict[str, Any] = {
        "wh_per_1k_tokens": {
            "input": 0.15,
            "cached_input": 0.04,
            "output": 1.20,
            "thinking": 1.20,
        },
        "co2_grams_per_kwh": 380.0,
        "water_ml_per_wh": 2.5,
    }
    if DEFAULT_ENV_CONFIG_PATH.is_file():
        try:
            loaded = json.loads(DEFAULT_ENV_CONFIG_PATH.read_text(encoding="utf-8"))
            if isinstance(loaded, dict):
                return {**defaults, **loaded}
        except (OSError, json.JSONDecodeError):
            pass
    return defaults


def _render_env_popovers(
    tokens: dict[str, Any],
    energy_wh: float,
    co2_grams: float,
    water_ml: float,
    env_cfg: dict[str, Any],
) -> dict[str, str]:
    """Render detailed multi-source explanation popovers for energy, CO2, and water."""
    wh_rates = env_cfg.get("wh_per_1k_tokens") or {}
    in_rate = float(wh_rates.get("input", 0.15))
    cached_rate = float(wh_rates.get("cached_input", 0.04))
    out_rate = float(wh_rates.get("output", 1.20))
    think_rate = float(wh_rates.get("thinking", 1.20))
    co2_rate = float(env_cfg.get("co2_grams_per_kwh", 380.0))
    water_rate = float(env_cfg.get("water_ml_per_wh", 2.5))

    in_tok = int(tokens.get("input") or 0)
    cached_tok = int(tokens.get("cached_input") or 0)
    out_tok = int(tokens.get("output") or 0)
    think_tok = int(tokens.get("thinking") or 0)

    disclaimer = (
        '<p class="info-popover-disclaimer">'
        "Note: This explanation and comparative assessment reflects the opinion of Gemini and may be wrong."
        "</p>"
    )

    energy_popover = f"""<div id="popover-energy" class="info-popover" role="dialog" aria-label="Estimated energy methodology and sources" hidden>
  <div class="info-popover-header">
    <h3>Estimated Energy: {energy_wh:.2f} Wh</h3>
    <button type="button" class="info-popover-close" aria-label="Close explanation">&times;</button>
  </div>
  <div class="info-popover-body">
    <p>
      <strong>How this site estimates it:</strong> This piece used {in_tok:,} input ({in_rate:.2f} Wh/1k),
      {cached_tok:,} cached ({cached_rate:.2f} Wh/1k), {out_tok:,} output ({out_rate:.2f} Wh/1k), and
      {think_tok:,} thinking ({think_rate:.2f} Wh/1k) tokens, yielding <strong>{energy_wh:.2f} Wh</strong>
      for operational inference only (excluding model training and hardware manufacturing).
    </p>
    <p><strong>Comparing published estimates:</strong></p>
    <ul>
      <li>
        <strong>Google telemetry (low end):</strong>
        <a href="https://arxiv.org/abs/2508.15734" target="_blank" rel="noopener">Elsworth et al. (Google, Aug 2025, arXiv:2508.15734)</a>
        measured <strong>0.24 Wh</strong> for a median Gemini Apps text prompt (counting active TPUs, host CPU/DRAM, idle capacity, and PUE overhead after a 33&times; annual efficiency gain). Critics note this reflects short median consumer prompts and excludes training and embodied hardware energy.
      </li>
      <li>
        <strong>Independent &amp; peer benchmarks:</strong>
        <a href="https://epoch.ai/gradient-updates/how-much-energy-does-chatgpt-use" target="_blank" rel="noopener">Epoch AI (Feb 2025)</a>
        independently estimated ~<strong>0.3 Wh</strong> per short GPT-4o query (~10&times; below 2023 rules of thumb), while cautioning that long contexts, large outputs, and reasoning loops reach several to tens of Wh.
        <a href="https://blog.samaltman.com/the-gentle-singularity" target="_blank" rel="noopener">Sam Altman (OpenAI, Jun 2025)</a>
        similarly cited ~<strong>0.34 Wh</strong> per average query (self-reported without full telemetry).
      </li>
      <li>
        <strong>Higher &amp; critical perspectives:</strong>
        <a href="https://doi.org/10.1016/j.joule.2023.09.004" target="_blank" rel="noopener">Alex de Vries (<em>Joule</em>, 2023)</a>
        estimated ~<strong>2.9 Wh</strong> on 2023 hardware and warned of Jevons&rsquo; Paradox as demand scales;
        <a href="https://arxiv.org/abs/2311.16863" target="_blank" rel="noopener">Luccioni, Jernite &amp; Strubell (arXiv:2311.16863)</a>
        showed across 88 models that multi-purpose generative models draw orders of magnitude more power than task-specific ones; and the
        <a href="https://www.iea.org/reports/energy-and-ai" target="_blank" rel="noopener">IEA (<em>Energy and AI</em>, 2025)</a>
        projects global data-centre electricity demand more than doubling from ~460 TWh to over 1,000 TWh by 2030.
      </li>
    </ul>
    <p>
      <strong>Takeaway:</strong> Because composing a full score requires heavy output and thinking tokens across multiple turns, this site uses token-weighted rates higher than a median chat query, though true hardware draw depends on batching, accelerator utilisation, and serving topology.
    </p>
    {disclaimer}
  </div>
</div>"""

    co2_popover = f"""<div id="popover-co2" class="info-popover" role="dialog" aria-label="Estimated CO2 emissions methodology and sources" hidden>
  <div class="info-popover-header">
    <h3>Estimated CO<sub>2</sub>: {co2_grams:.2f} g CO<sub>2</sub>e</h3>
    <button type="button" class="info-popover-close" aria-label="Close explanation">&times;</button>
  </div>
  <div class="info-popover-body">
    <p>
      <strong>How this site estimates it:</strong> Calculated from estimated inference electricity
      ({energy_wh:.2f} Wh = {energy_wh / 1000.0:.4f} kWh) multiplied by a global/cloud blended grid factor of
      <strong>{co2_rate:.0f} g CO<sub>2</sub>e/kWh</strong>, giving <strong>{co2_grams:.2f} g CO<sub>2</sub>e</strong>
      (operational Scope 2 inference only).
    </p>
    <p><strong>Comparing accounting methods &amp; sources:</strong></p>
    <ul>
      <li>
        <strong>Hyperscaler market-based accounting (lowest):</strong>
        <a href="https://arxiv.org/abs/2508.15734" target="_blank" rel="noopener">Elsworth et al. (Google, Aug 2025, arXiv:2508.15734)</a>
        reported <strong>0.03 g CO<sub>2</sub>e</strong> per median Gemini prompt (~125 g CO<sub>2</sub>e/kWh effective rate) by applying clean-energy procurement matching (PPAs and hourly CFE). Even as per-prompt intensity drops,
        <a href="https://sustainability.google/reports/google-2025-environmental-report/" target="_blank" rel="noopener">Google&rsquo;s 2025 Environmental Report</a>
        documents rising aggregate data-centre power demand.
      </li>
      <li>
        <strong>Physical location-based grids (higher):</strong>
        The <a href="https://www.iea.org/reports/energy-and-ai" target="_blank" rel="noopener">IEA (<em>Energy and AI</em>, 2025)</a>
        tracks global electricity carbon intensity around <strong>445 g CO<sub>2</sub>/kWh</strong> (trending toward ~400 g/kWh), while
        <a href="https://ember-energy.org/latest-insights/global-electricity-review-2025/" target="_blank" rel="noopener">Ember (<em>Global Electricity Review 2025</em>)</a>
        places lifecycle global intensity near <strong>458&ndash;473 g CO<sub>2</sub>e/kWh</strong>. Our <strong>{co2_rate:.0f} g/kWh</strong> sits below global averages to reflect cleaner US/EU cloud regions, yet stays ~3&times; higher than market-based claims.
      </li>
      <li>
        <strong>Full Life Cycle Assessments &amp; critics (highest):</strong>
        Using ISO LCA rules with Carbone 4 and ADEME,
        <a href="https://mistral.ai/news/our-contribution-to-a-global-environmental-standard-for-ai/" target="_blank" rel="noopener">Mistral AI (Jul 2025)</a>
        reported <strong>1.14 g CO<sub>2</sub>e</strong> per ~400-token <em>Mistral Large 2</em> response (20.4 kt CO<sub>2</sub>e total across 18 months including training and GPU manufacturing).
        <a href="https://ecologits.ai/latest/methodology/" target="_blank" rel="noopener">EcoLogits</a>
        similarly pairs Ember regional grid intensities with Boavizta embodied hardware carbon, while researchers such as
        <a href="https://arxiv.org/abs/2311.16863" target="_blank" rel="noopener">Luccioni et al.</a>
        caution that renewable certificates can mask real-time marginal grid emissions.
      </li>
    </ul>
    {disclaimer}
  </div>
</div>"""

    water_popover = f"""<div id="popover-water" class="info-popover" role="dialog" aria-label="Estimated water methodology and sources" hidden>
  <div class="info-popover-header">
    <h3>Estimated Water: {water_ml:.1f} mL</h3>
    <button type="button" class="info-popover-close" aria-label="Close explanation">&times;</button>
  </div>
  <div class="info-popover-body">
    <p>
      <strong>How this site estimates it:</strong> Calculated from estimated inference energy
      ({energy_wh:.2f} Wh) multiplied by <strong>{water_rate:.1f} mL/Wh</strong>, yielding
      <strong>{water_ml:.1f} mL</strong> as a middle-ground blend of on-site cooling and off-site electricity-generation water.
    </p>
    <p><strong>Comparing published estimates (orders of magnitude apart):</strong></p>
    <ul>
      <li>
        <strong>Hyperscaler direct-only figures (lowest):</strong>
        <a href="https://arxiv.org/abs/2508.15734" target="_blank" rel="noopener">Elsworth et al. (Google, Aug 2025, arXiv:2508.15734)</a>
        reported <strong>0.26 mL</strong> (&ldquo;about five drops&rdquo;, ~1.08 mL/Wh) for a median Gemini prompt, and
        <a href="https://blog.samaltman.com/the-gentle-singularity" target="_blank" rel="noopener">Sam Altman (OpenAI, Jun 2025)</a>
        cited ~<strong>0.32 mL</strong> per average query. Crucially, Google&rsquo;s 0.26 mL figure counts <em>on-site data-centre evaporative cooling only</em> and excludes off-site water consumed by power plants.
      </li>
      <li>
        <strong>Direct + indirect electricity water (10&times;&ndash;100&times; higher):</strong>
        <a href="https://arxiv.org/abs/2304.03271" target="_blank" rel="noopener">Li, Yang, Islam &amp; Shaolei Ren (arXiv:2304.03271)</a>
        estimated ~<strong>500 mL</strong> per 10&ndash;50 GPT-3-class responses (~<strong>10&ndash;50 mL</strong> per query), demonstrating that <strong>75&ndash;87%</strong> of AI&rsquo;s total water footprint typically occurs off-site at thermoelectric and hydroelectric power stations. In August 2025, Ren publicly criticized Google&rsquo;s &ldquo;five drops&rdquo; framing for omitting indirect grid water and local scarcity.
      </li>
      <li>
        <strong>Full lifecycle &amp; geographic sensitivity:</strong>
        <a href="https://mistral.ai/news/our-contribution-to-a-global-environmental-standard-for-ai/" target="_blank" rel="noopener">Mistral AI, Carbone 4 &amp; ADEME (Jul 2025)</a>
        reported <strong>45 mL</strong> per ~400-token response for <em>Mistral Large 2</em> (including upstream electricity and hardware manufacturing). Both
        <a href="https://ecologits.ai/latest/methodology/" target="_blank" rel="noopener">EcoLogits</a>
        and
        <a href="https://sustainability.google/reports/google-2025-environmental-report/" target="_blank" rel="noopener">Google&rsquo;s 2025 Environmental Report</a>
        stress that cooling technology and local climate cause dramatic site-to-site swings&mdash;meaning a global multiplier like {water_rate:.1f} mL/Wh is only an indicative midpoint.
      </li>
    </ul>
    {disclaimer}
  </div>
</div>"""

    return {
        "energy": energy_popover,
        "co2": co2_popover,
        "water": water_popover,
    }


def _render_piece_html(
    metadata: dict[str, Any],
    report_html: str = "",
    thinking_html: str = "",
    composer_html: str = "",
    asset_version: str = "",
    env_cfg: dict[str, Any] | None = None,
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
    popovers = _render_env_popovers(
        tokens=tokens,
        energy_wh=energy_wh,
        co2_grams=co2_grams,
        water_ml=water_ml,
        env_cfg=env_cfg or _load_env_config(),
    )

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

    thinking_section = ""
    if thinking_html.strip():
        thinking_section = f"""
        <div class="subpanel-divider"></div>
        <h2 class="subpanel-heading">AI Thinking Steps</h2>
        <div id="thinking-body" class="markdown-body">{thinking_html}</div>"""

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
        <nav class="breadcrumb"><a href="https://sebastianadams.net">sebastianadams.net</a> &middot; <a href="../../">&larr; All Pieces</a> &middot; Piece #{number:03d}</nav>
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
          <div id="prompt-body" class="prompt-body">Loading prompt...</div>{report_section}{thinking_section}{composer_section}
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
            <li class="metric-row-with-popover">
              <span>Estimated energy</span>
              <span class="metric-value-group">
                <strong>{energy_wh:.2f} Wh</strong>
                <button type="button" class="info-popover-trigger" aria-expanded="false" aria-controls="popover-energy" aria-label="Explain estimated energy sources" title="Methodology &amp; sources">?</button>
              </span>
              {popovers["energy"]}
            </li>
            <li class="metric-row-with-popover">
              <span>Estimated CO<sub>2</sub></span>
              <span class="metric-value-group">
                <strong>{co2_grams:.2f} g CO<sub>2</sub>e</strong>
                <button type="button" class="info-popover-trigger" aria-expanded="false" aria-controls="popover-co2" aria-label="Explain estimated CO2 sources" title="Methodology &amp; sources">?</button>
              </span>
              {popovers["co2"]}
            </li>
            <li class="metric-row-with-popover">
              <span>Estimated water</span>
              <span class="metric-value-group">
                <strong>{water_ml:.1f} mL</strong>
                <button type="button" class="info-popover-trigger" aria-expanded="false" aria-controls="popover-water" aria-label="Explain estimated water sources" title="Methodology &amp; sources">?</button>
              </span>
              {popovers["water"]}
            </li>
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

    env_cfg = _load_env_config()
    catalog_pieces: list[dict[str, Any]] = []
    total_duration_sec = 0.0
    total_pdf_pages = 0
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
        thinking_path = piece_dir / (metadata.get("thinking_file") or "thinking.md")
        thinking_text = thinking_path.read_text(encoding="utf-8") if thinking_path.is_file() else ""
        composer_path = piece_dir / "composer.md"
        composer_text = composer_path.read_text(encoding="utf-8") if composer_path.is_file() else ""

        report_html = _markdown_to_html(report_text) if report_text.strip() else ""
        thinking_html = _markdown_to_html(thinking_text) if thinking_text.strip() else ""
        composer_html = _markdown_to_html(composer_text) if composer_text.strip() else ""

        score_ly_path = piece_dir / "score.ly"
        score_ly_text = score_ly_path.read_text(encoding="utf-8") if score_ly_path.is_file() else ""
        bundled_scripts = _collect_piece_scripts(piece_dir, metadata)

        piece_data = {
            "metadata": metadata,
            "prompt": prompt_text,
            "report": report_text,
            "thinking": thinking_text,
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
                thinking_html=thinking_html,
                composer_html=composer_html,
                asset_version=asset_hash,
                env_cfg=env_cfg,
            ),
            encoding="utf-8",
        )

        stats = metadata.get("score_stats") or {}
        ai = metadata.get("ai") or {}
        human = metadata.get("human_estimate") or {}
        dur = float(stats.get("duration_sec") or 0.0)
        pdf_pages = _count_pdf_pages(piece_dir / "score.pdf")
        ai_cost_eur = float(ai.get("cost_eur") or 0.0)
        h_mid = float(human.get("hours_mid") or 0.0)
        pay_eur_mid = float(human.get("pay_eur_mid") or 0.0)

        total_duration_sec += dur
        total_pdf_pages += pdf_pages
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
                "pdf_pages": pdf_pages,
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
            "total_pdf_pages": total_pdf_pages,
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
