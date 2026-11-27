# Vibe Composing

An open archive of original acoustic music scored entirely through **vibe-coding** — created solely by prompting AI models, engraved via [LilyPond](https://lilypond.org/), rendered with FluidSynth, and published to the public domain under [The Unlicense](LICENSE).

Live archive: **<https://vibecomposing.sebastianadams.net>**

## What Every Piece Includes

Each entry in `pieces/NNN-slug/` contains and publishes:

- **Scrolling score viewer** (`score.scroll.svg` + `sync.json`) synchronized in real time with audio playback
- **Printable PDF score** (`score.pdf`) available for direct download
- **FluidSynth MP3 audio** (`score.mp3`) rendered from the score's MIDI (`score.midi`)
- **MusicXML** (`score.musicxml`) and raw **LilyPond** source (`score.ly`)
- **Verbatim prompt** (`prompt.md`) displayed alongside the score
- **Python scripts dropdown** in the web UI showing every piece-local script (`scripts/*.py`) and shared abstraction (`shared/python/vibe_lib/*.py`) used to generate the score
- **Transparent metrics** (`metadata.json`): model used, input/cached/output/thinking tokens, API cost at time of creation in Euro (€), estimated environmental impact (Wh, g CO₂e, mL water), plus estimated human composer hours and commissioning fee in Euro (€)
- **Public domain dedication** under **The Unlicense**

## Local Setup (Virtual Environment)

All Python dependencies live inside a `uv`-managed `.venv` (Python 3.13):

```bash
uv sync
uv run python scripts/fetch_soundfont.py
uv run python scripts/check_env.py
```

System tools expected on PATH: `lilypond` (2.24+), `fluidsynth`, `ffmpeg` / `ffprobe`.

## Creating & Building a Piece

Start every new piece session by pasting [`MASTER_PROMPT.md`](MASTER_PROMPT.md).

1. Scaffold a new piece folder:
   ```bash
   uv run python scripts/new_piece.py nocturnal-duet \
     --title "Nocturnal Duet" \
     --instrumentation "Flute and Violoncello" \
     --model "gemini-2.5-pro"
   ```
2. Add the verbatim prompt to `pieces/001-nocturnal-duet/prompt.md`, write `score.ly` (or a Python generator in `pieces/001-nocturnal-duet/scripts/generate.py` using `vibe_lib`), and record token counts in `metadata.json`.
3. Build all piece outputs (`score.pdf`, `score.midi`, `score.scroll.svg`, `sync.json`, `score.musicxml`, `score.mp3`, and metrics):
   ```bash
   uv run python scripts/build_piece.py pieces/001-nocturnal-duet
   ```
4. Build the static website into `dist/` and preview locally:
   ```bash
   uv run python scripts/build_site.py
   python3 -m http.server -d dist 8000
   ```

## Tests

```bash
uv run pytest -v
```

## GitHub Pages & Custom Domain

Pushes to `main` trigger [`.github/workflows/pages.yml`](.github/workflows/pages.yml), which builds `dist/` using Python's standard library (`scripts/build_site.py`) and deploys to GitHub Pages with `CNAME` `vibecomposing.sebastianadams.net`.

To connect your custom domain in DNS:
- Add a **`CNAME`** record for `vibecomposing` pointing to **`sebastianadams-music.github.io`**
- Once DNS propagates, enable **Enforce HTTPS** in the repository's GitHub Pages settings.

## License

Everything in this repository — code, prompts, LilyPond sources, MusicXML, MIDI, PDFs, SVGs, and audio renders — is dedicated to the public domain under [The Unlicense](LICENSE).
