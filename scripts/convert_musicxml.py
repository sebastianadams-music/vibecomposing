"""Convert LilyPond source (or MIDI fallback) to validated MusicXML."""

from __future__ import annotations

import argparse
import xml.etree.ElementTree as ET
from pathlib import Path
from typing import Any


def _validate_musicxml(xml_path: Path) -> None:
    if not xml_path.is_file() or xml_path.stat().st_size == 0:
        raise ValueError(f"MusicXML file missing or empty: {xml_path}")
    tree = ET.parse(xml_path)
    root = tree.getroot()
    if root.tag not in ("score-partwise", "score-timewise"):
        raise ValueError(f"Unexpected MusicXML root tag: {root.tag}")


def convert_with_python_ly(ly_path: Path, out_path: Path) -> None:
    """Primary converter: LilyPond -> MusicXML using python-ly."""
    import ly.document
    import ly.musicxml

    doc = ly.document.Document.load(str(ly_path))
    writer = ly.musicxml.writer()
    writer.parse_document(doc)
    xml_doc = writer.musicxml()
    xml_doc.write(str(out_path))
    _validate_musicxml(out_path)


def convert_with_music21_midi(midi_path: Path, out_path: Path) -> None:
    """Fallback converter: MIDI -> MusicXML using music21."""
    import music21

    score = music21.converter.parse(str(midi_path))
    score.write("musicxml", fp=str(out_path))
    _validate_musicxml(out_path)


def convert_musicxml(
    ly_path: str | Path,
    midi_path: str | Path | None,
    out_path: str | Path,
) -> dict[str, Any]:
    """Convert score.ly to score.musicxml, falling back to MIDI via music21 if needed."""
    ly_file = Path(ly_path)
    out_file = Path(out_path)
    out_file.parent.mkdir(parents=True, exist_ok=True)

    ly_error: Exception | None = None
    try:
        convert_with_python_ly(ly_file, out_file)
        return {"ok": True, "converter": "python-ly", "warning": None}
    except Exception as exc:
        ly_error = exc
        if out_file.exists():
            out_file.unlink()

    if midi_path is not None and Path(midi_path).is_file():
        convert_with_music21_midi(Path(midi_path), out_file)
        return {
            "ok": True,
            "converter": "music21-midi-fallback",
            "warning": f"python-ly conversion failed ({ly_error}); used music21 MIDI fallback.",
        }

    raise RuntimeError(f"MusicXML conversion failed ({ly_error}) and no MIDI fallback available.")


def main() -> int:
    parser = argparse.ArgumentParser(description="Convert LilyPond score to MusicXML.")
    parser.add_argument("ly_path", type=Path, help="Input .ly file")
    parser.add_argument("out_path", type=Path, help="Output .musicxml file")
    parser.add_argument("--midi", type=Path, default=None, help="Optional MIDI fallback path")
    args = parser.parse_args()
    result = convert_musicxml(args.ly_path, args.midi, args.out_path)
    print(result)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
