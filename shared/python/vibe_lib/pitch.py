"""Pitch row transformations (P/I/R/RI), harmonic series, range folding, and LilyPond pitch formatting."""

from __future__ import annotations

import math
from typing import Sequence

_SHARP_QT_NAMES = [
    "c", "cih", "cis", "cisih",
    "d", "dih", "dis", "disih",
    "e", "eih",
    "f", "fih", "fis", "fisih",
    "g", "gih", "gis", "gisih",
    "a", "aih", "ais", "aisih",
    "b", "bih",
]
_FLAT_QT_NAMES = [
    "c", "cih", "des", "deh",
    "d", "dih", "es", "eeh",
    "e", "eih",
    "f", "fih", "ges", "geh",
    "g", "gih", "as", "aeh",
    "a", "aih", "bes", "beh",
    "b", "bih",
]


def midi_to_ly(midi_note: int | float, prefer_flats: bool = False) -> str:
    """Convert an integer or 24-EDO quarter-tone MIDI pitch (60 = c') to a LilyPond absolute pitch token."""
    qt = round(float(midi_note) * 2)
    qt_pc = qt % 24
    octave_shift = (qt // 24) - 4
    name = (_FLAT_QT_NAMES if prefer_flats else _SHARP_QT_NAMES)[qt_pc]
    if octave_shift > 0:
        marks = "'" * octave_shift
    elif octave_shift < 0:
        marks = "," * (-octave_shift)
    else:
        marks = ""
    return f"{name}{marks}"


def harmonic_series_midi(fundamental_midi: float, harmonic_n: int, quarter_tone: bool = True) -> float:
    """Return the MIDI pitch of harmonic `harmonic_n` above `fundamental_midi`, quantized to 24-EDO or 12-EDO."""
    if harmonic_n < 1:
        raise ValueError(f"harmonic_n must be >= 1, got {harmonic_n}")
    raw = float(fundamental_midi) + 12.0 * math.log2(harmonic_n)
    if quarter_tone:
        return round(raw * 2.0) / 2.0
    return float(round(raw))


def transpose_motif_to_range(pitches: Sequence[float], low: float, high: float) -> list[float]:
    """Shift a motif by a uniform number of octaves into `[low, high]`, centered toward the range midpoint."""
    if low > high:
        raise ValueError(f"Invalid range [{low}, {high}]")
    pts = [float(p) for p in pitches]
    if not pts:
        return []
    p_min = min(pts)
    p_max = max(pts)
    k_min = math.ceil((low - p_min) / 12.0)
    k_max = math.floor((high - p_max) / 12.0)
    if k_min <= k_max:
        target_mid = 0.5 * (low + high)
        motif_mid = 0.5 * (p_min + p_max)
        best_k = min(
            range(k_min, k_max + 1),
            key=lambda k: abs((motif_mid + 12.0 * k) - target_mid),
        )
        return [p + 12.0 * best_k for p in pts]
    # Fallback when motif span exceeds [low, high]: fold individual notes by octaves
    out: list[float] = []
    for p in pts:
        val = p
        while val < low:
            val += 12.0
        while val > high:
            val -= 12.0
        out.append(val)
    return out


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
