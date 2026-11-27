"""Download and resolve SoundFont (.sf3 / .sf2 / .dls) files for FluidSynth."""

from __future__ import annotations

import argparse
import os
import sys
import urllib.error
import urllib.request
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
SOUNDFONT_DIR = REPO_ROOT / ".soundfonts"
TARGET_SF3 = SOUNDFONT_DIR / "MuseScore_General.sf3"

CANDIDATE_URLS = [
    "https://ftp.osuosl.org/pub/musescore/soundfont/MuseScore_General/MuseScore_General.sf3",
    "https://raw.githubusercontent.com/musescore/MuseScore/v3.6.2/share/sound/MuseScore_General.sf3",
]

FALLBACK_SOUNDFONTS = [
    Path("/Volumes/seb 2/Applications/MuseScore 3.app/Contents/Resources/sound/MuseScore_General.sf3"),
    Path("/Applications/MuseScore 4.app/Contents/Resources/sound/MS Basic.sf3"),
    Path("/Applications/MuseScore 3.app/Contents/Resources/sound/MuseScore_General.sf3"),
    Path("/opt/homebrew/Cellar/fluid-synth/2.6.2/share/fluid-synth/sf2/VintageDreamsWaves-v2.sf2"),
    Path("/opt/homebrew/share/soundfonts/default.sf2"),
    Path("/System/Library/Components/CoreAudio.component/Contents/Resources/gs_instruments.dls"),
]


def resolve_soundfont(explicit_path: str | Path | None = None) -> Path:
    """Resolve the best available SoundFont path in priority order."""
    if explicit_path:
        candidate = Path(explicit_path).expanduser().resolve()
        if candidate.is_file():
            return candidate
        raise FileNotFoundError(f"Explicit soundfont not found: {candidate}")

    env_path = os.environ.get("SOUNDFONT_PATH")
    if env_path:
        candidate = Path(env_path).expanduser().resolve()
        if candidate.is_file():
            return candidate
        raise FileNotFoundError(f"SOUNDFONT_PATH not found: {candidate}")

    if SOUNDFONT_DIR.is_dir():
        for ext in ("*.sf3", "*.sf2", "*.dls"):
            matches = sorted(SOUNDFONT_DIR.glob(ext))
            if matches:
                return matches[0]

    for candidate in FALLBACK_SOUNDFONTS:
        if candidate.is_file():
            return candidate

    # Glob Homebrew Cellar in case FluidSynth patch version upgraded
    for candidate in sorted(Path("/opt/homebrew/Cellar/fluid-synth").glob("*/share/fluid-synth/sf2/*.sf2")):
        if candidate.is_file() and "VintageDreamsWaves-v2.sf2" in candidate.name:
            return candidate

    raise FileNotFoundError(
        "No SoundFont found. Run `uv run python scripts/fetch_soundfont.py` or pass --soundfont."
    )


def fetch_musescore_soundfont(force: bool = False) -> Path | None:
    """Download MuseScore_General.sf3 into .soundfonts/ if missing."""
    if TARGET_SF3.is_file() and TARGET_SF3.stat().st_size > 1_000_000 and not force:
        print(f"SoundFont already present: {TARGET_SF3} ({TARGET_SF3.stat().st_size / 1e6:.1f} MB)")
        return TARGET_SF3

    SOUNDFONT_DIR.mkdir(parents=True, exist_ok=True)
    tmp_path = TARGET_SF3.with_suffix(".sf3.part")

    for url in CANDIDATE_URLS:
        print(f"Downloading SoundFont from {url} ...")
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "vibecomposing/0.1"})
            with urllib.request.urlopen(req, timeout=60) as resp:
                total = int(resp.headers.get("Content-Length") or 0)
                downloaded = 0
                with tmp_path.open("wb") as out:
                    while True:
                        chunk = resp.read(1024 * 256)
                        if not chunk:
                            break
                        out.write(chunk)
                        downloaded += len(chunk)
                if downloaded < 1_000_000:
                    raise ValueError(f"Downloaded file unexpectedly small ({downloaded} bytes)")
                if total and downloaded < total:
                    raise ValueError(f"Incomplete download: {downloaded}/{total} bytes")
            tmp_path.replace(TARGET_SF3)
            print(f"Saved SoundFont to {TARGET_SF3} ({TARGET_SF3.stat().st_size / 1e6:.1f} MB)")
            return TARGET_SF3
        except (urllib.error.URLError, TimeoutError, OSError, ValueError) as exc:
            print(f"Download attempt failed ({url}): {exc}", file=sys.stderr)
            if tmp_path.exists():
                tmp_path.unlink()

    print("Could not download MuseScore_General.sf3; checking local fallbacks...", file=sys.stderr)
    try:
        fallback = resolve_soundfont()
        print(f"Using fallback SoundFont: {fallback}")
        return fallback
    except FileNotFoundError:
        return None


def main() -> int:
    parser = argparse.ArgumentParser(description="Fetch MuseScore_General.sf3 for FluidSynth.")
    parser.add_argument("--force", action="store_true", help="Re-download even if present")
    args = parser.parse_args()
    result = fetch_musescore_soundfont(force=args.force)
    if result is None:
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
