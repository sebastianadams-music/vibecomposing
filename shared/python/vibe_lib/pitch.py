"""Pitch row transformations (P/I/R/RI), range folding, and LilyPond pitch formatting."""

from __future__ import annotations

from typing import Sequence

_SHARP_NAMES = ["c", "cis", "d", "dis", "e", "f", "fis", "g", "gis", "a", "ais", "b"]
_FLAT_NAMES = ["c", "des", "d", "es", "e", "f", "ges", "g", "as", "a", "bes", "b"]


def midi_to_ly(midi_note: int, prefer_flats: bool = False) -> str:
    """Convert an integer MIDI pitch (60 = c') to a LilyPond absolute pitch token."""
    pc = midi_note % 12
    octave_shift = (midi_note // 12) - 4
    name = (_FLAT_NAMES if prefer_flats else _SHARP_NAMES)[pc]
    if octave_shift > 0:
        marks = "'" * octave_shift
    elif octave_shift < 0:
        marks = "," * (-octave_shift)
    else:
        marks = ""
    return f"{name}{marks}"


def invert_row(row: Sequence[int], axis_midi: int = 62) -> list[int]:
    """Invert a MIDI pitch row around `axis_midi` (default D4 = 62, self-dual for F Lydian)."""
    return [2 * axis_midi - note for note in row]


def retrograde_row(row: Sequence[int]) -> list[int]:
    """Reverse a pitch row (retrograde)."""
    return list(reversed(row))


def fold_to_range(midi_note: int, low: int, high: int) -> int:
    """Transpose `midi_note` by octaves into the inclusive playable range [low, high]."""
    if low > high:
        raise ValueError(f"Invalid range [{low}, {high}]")
    note = int(midi_note)
    while note < low:
        note += 12
    while note > high:
        note -= 12
    if note < low:
        note = low + ((note - low) % 12)
    return note
