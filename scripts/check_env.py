"""Verify the local Vibe Composing toolchain and Python virtual environment."""

from __future__ import annotations

import importlib
import shutil
import subprocess
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO_ROOT / "scripts"))

from fetch_soundfont import resolve_soundfont  # noqa: E402


def _check_binary(name: str, version_arg: str = "--version") -> tuple[bool, str]:
    path = shutil.which(name)
    if not path:
        return False, "NOT FOUND in PATH"
    try:
        res = subprocess.run(
            [path, version_arg],
            capture_output=True,
            text=True,
            timeout=10,
            check=False,
        )
        first_line = (res.stdout or res.stderr).strip().splitlines()[0] if (res.stdout or res.stderr) else path
        return True, f"{path} ({first_line})"
    except Exception as exc:  # pragma: no cover
        return True, f"{path} ({exc})"


def main() -> int:
    ok = True
    print(f"Python executable: {sys.executable} ({sys.version.split()[0]})")

    for mod in ("mido", "ly", "music21", "vibe_lib"):
        try:
            importlib.import_module(mod)
            print(f"  [OK] Python package: {mod}")
        except Exception as exc:
            ok = False
            print(f"  [FAIL] Python package {mod}: {exc}")

    for binary, arg in (("lilypond", "--version"), ("fluidsynth", "--version"), ("ffmpeg", "-version"), ("ffprobe", "-version")):
        found, info = _check_binary(binary, arg)
        status = "OK" if found else "FAIL"
        if not found:
            ok = False
        print(f"  [{status}] Binary {binary}: {info}")

    try:
        sf = resolve_soundfont()
        print(f"  [OK] SoundFont: {sf}")
    except FileNotFoundError as exc:
        ok = False
        print(f"  [FAIL] SoundFont: {exc}")

    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
