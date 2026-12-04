#!/usr/bin/env python3
"""Deterministic score generator for Piece 013: 2026.13 (Hollow Toccata).

Synthesizes Sebastian Adams's documented organ and algorithmic aesthetic:
- Six textural organ materials from Singing Hollow (2025): runs, cluster chords,
  very high squeaks, bell imitations, ostinato chords, and low rumbles.
- Two mandated listening windows (mm. 13 and 47) for acoustic room decay.
- Exact Plain Hunt change-ringing permutations on 6 bells over an acoustic
  bell-spectrum pitch collection (D, E, G#, A, B, C#).
- Expanding-wedge stacked-interval harmonies and Thue-Morse / Sturmian
  asymmetric rhythmic groupings.
"""

from __future__ import annotations

import datetime as dt
import sys
from pathlib import Path
from typing import Iterable, Sequence

REPO_ROOT = Path(__file__).resolve().parents[3]
SHARED_PYTHON = REPO_ROOT / "shared" / "python"
if str(SHARED_PYTHON) not in sys.path:
    sys.path.insert(0, str(SHARED_PYTHON))

from vibe_lib.lily import (  # noqa: E402
    UNLICENSE_COPYRIGHT,
    render_header,
    render_piano_staff,
    render_score,
    render_staff,
    write_lilypond,
)
from vibe_lib.pitch import fold_to_range, midi_to_ly  # noqa: E402
from vibe_lib.sequences import sturmian_sequence, thue_morse  # noqa: E402

PIECE_DIR = Path(__file__).resolve().parent.parent
SCORE_PATH = PIECE_DIR / "score.ly"

# Acoustic bell-spectrum pitch classes: D, E, G#, A, B, C#
BELL_PCS: list[int] = [2, 4, 8, 9, 11, 1]

# Playable organ limits per staff
STAFF_BOUNDS: dict[str, tuple[int, int, int]] = {
    "rh": (60, 89, 4),      # C4 - F6, max 4 notes
    "lh": (36, 67, 4),      # C2 - G4, max 4 notes
    "pedal": (36, 62, 2),   # C2 - D4, max 2 notes
}

DURATION_LABELS: dict[int, str] = {
    1: "16",
    2: "8",
    3: "8.",
    4: "4",
    6: "4.",
    8: "2",
    12: "2.",
    16: "1",
}

# Event tuple: (pitches_or_None, duration_in_16ths, post_event_attrs)
Event = tuple[int | tuple[int, ...] | list[int] | None, int, str]


def plain_hunt(n: int = 6) -> list[list[int]]:
    """Generate one full Plain Hunt change-ringing cycle on `n` bells.

    Alternates odd-pair swaps (0,1)(2,3)... and even-pair swaps (1,2)(3,4)...
    producing 2*n distinct rows before returning to rounds [0..n-1] at step 2*n.
    """
    if n < 2 or n % 2 != 0:
        raise ValueError(f"Plain Hunt requires an even bell count >= 2, got {n}")
    rows: list[list[int]] = []
    current = list(range(n))
    for step in range(2 * n):
        rows.append(list(current))
        start = 0 if step % 2 == 0 else 1
        nxt = list(current)
        for i in range(start, n - 1, 2):
            nxt[i], nxt[i + 1] = nxt[i + 1], nxt[i]
        current = nxt
    assert current == list(range(n)), "Plain Hunt did not return to rounds"
    return rows


def expanding_wedge(center_midi: int, count: int) -> list[int]:
    """Build an outward-expanding stacked-interval pitch collection around `center_midi`."""
    offsets = [0, 1, -1, 5, -5, 6, -6, 2, -2, 7, -7, 11, -11]
    out: list[int] = []
    for i in range(count):
        if i < len(offsets):
            out.append(center_midi + offsets[i])
        else:
            step = i - len(offsets) + 8
            sign = 1 if i % 2 == 0 else -1
            out.append(center_midi + sign * step)
    return out


def _clamp_chord_to_span(notes: Sequence[int], low: int, high: int, max_notes: int) -> tuple[int, ...]:
    """Fold pitches into [low, high], deduplicate, cap chord size, and keep span <= 12 semitones."""
    folded = sorted({fold_to_range(int(p), low, high) for p in notes})
    if not folded:
        return ()
    if len(folded) > max_notes:
        folded = folded[:max_notes]
    # Trim outer notes if span exceeds an octave
    while folded and (folded[-1] - folded[0]) > 12:
        if len(folded) <= 1:
            break
        folded.pop()
    return tuple(folded)


def _format_event(ev: Event, prefer_flats: bool = False) -> str:
    """Format a single timed event into LilyPond syntax."""
    pitches, dur_16, attrs = ev
    if dur_16 not in DURATION_LABELS:
        raise ValueError(f"Unsupported 16th-note duration: {dur_16}")
    dur_str = DURATION_LABELS[dur_16]
    if pitches is None:
        token = f"r{dur_str}"
    elif isinstance(pitches, (tuple, list)):
        if len(pitches) == 1:
            token = f"{midi_to_ly(pitches[0], prefer_flats=prefer_flats)}{dur_str}"
        else:
            inner = " ".join(midi_to_ly(p, prefer_flats=prefer_flats) for p in sorted(pitches))
            token = f"<{inner}>{dur_str}"
    else:
        token = f"{midi_to_ly(pitches, prefer_flats=prefer_flats)}{dur_str}"
    return f"{token}{attrs}"


def _format_bars(
    bars: list[list[Event]],
    *,
    tempo_changes: dict[int, str] | None = None,
    prefer_flats_bars: set[int] | None = None,
    final_barline: str = '||',
) -> str:
    """Serialize a staff's list of bars into bar-checked LilyPond text."""
    lines: list[str] = ["\\time 4/4"]
    tempo_map = tempo_changes or {}
    flat_bars = prefer_flats_bars or set()
    total = len(bars)
    for idx, bar in enumerate(bars):
        bar_num = idx + 1
        if bar_num in tempo_map:
            lines.append(tempo_map[bar_num])
        use_flats = bar_num in flat_bars
        bar_tokens = " ".join(_format_event(ev, prefer_flats=use_flats) for ev in bar)
        if bar_num == total and final_barline:
            lines.append(f'{bar_tokens} | \\bar "{final_barline}"')
        else:
            lines.append(f"{bar_tokens} |")
    return "\n".join(lines)


def _bell_midi_in_range(bell_idx: int, shift_semitones: int, low: int, high: int) -> int:
    """Map bell index (0..5) + transposition into playable MIDI range."""
    pc = (BELL_PCS[bell_idx % len(BELL_PCS)] + shift_semitones) % 12
    base = 60 + pc
    return fold_to_range(base, low, high)


def build_section_1(
    hunt_rows: list[list[int]],
    tm: list[int],
) -> tuple[list[list[Event]], list[list[Event]], list[list[Event]]]:
    """Section I (mm. 1-12): Ignition & Bell-Hunting Runs."""
    rh_bars: list[list[Event]] = []
    lh_bars: list[list[Event]] = []
    ped_bars: list[list[Event]] = []

    shifts = [0, 0, 2, 2, 5, 5, 7, 7, 10, 10, 0, 0]
    squeak_bars = {4, 8, 11}

    for i in range(12):
        bar_num = i + 1
        row = hunt_rows[i % len(hunt_rows)]
        shift = shifts[i]

        # RH & LH
        if bar_num == 1:
            # Bell imitation opening strike + cascading Plain Hunt semiquavers
            seq = (row + row)[:12]
            lh = [((50, 57), 4, r"\ff->")]
            for cursor in range(4, 16):
                b = seq[cursor - 4]
                if tm[(i * 16 + cursor) % len(tm)] == 1:
                    lh.append((_bell_midi_in_range(b, shift, 48, 64), 1, ""))
                else:
                    lh.append((None, 1, ""))
            rh = [((62, 69), 4, r'''\ff->^"Gt. 8' 4' 2' + Mixt."''')]
            for j in range(12):
                b = seq[j]
                if tm[(i * 16 + j + 4) % len(tm)] == 0:
                    rh.append((_bell_midi_in_range(b, shift, 69, 83), 1, ""))
                else:
                    rh.append((None, 1, ""))
        elif bar_num in squeak_bars:
            # High squeaks interrupting bell runs
            squeak_pitches = [85, 86, 88, 89]
            rh = []
            lh = []
            for j in range(8):
                b = row[j % 6]
                rh.append((_bell_midi_in_range(b, shift, 68, 81), 1, r"\f" if j == 0 else ""))
                lh.append((_bell_midi_in_range(b, shift, 45, 62), 1, r"\f" if j == 0 else ""))
            rh.append((None, 2, ""))
            rh.append((squeak_pitches[(bar_num) % 4], 1, r'''\pp-.^"Sw. 2'"'''))
            rh.append((squeak_pitches[(bar_num + 2) % 4], 1, "-."))
            rh.append((squeak_pitches[(bar_num + 3) % 4], 1, "-."))
            rh.append((None, 3, ""))
            lh.append(((45, 52), 4, r"\mf--"))
            lh.append((None, 4, ""))
        elif bar_num == 12:
            # Accelerating bell chime + 2-beat breath cutoff before Listening Window I
            rh = []
            lh = []
            for j in range(6):
                b = row[j]
                rh.append((_bell_midi_in_range(b, 0, 72, 84), 1, r"\ff" if j == 0 else ""))
                lh.append((_bell_midi_in_range(b, 0, 48, 60), 1, r"\ff" if j == 0 else ""))
            rh.append(((69, 74, 76), 2, "->"))
            lh.append(((45, 50, 57), 2, "->"))
            rh.append((None, 8, ""))
            lh.append((None, 8, ""))
        else:
            # Interlocking Plain Hunt semiquaver runs + bell dyads
            rh = []
            lh = []
            pattern = (row + row + row[:4])
            for j in range(16):
                b = pattern[j]
                use_rh = (tm[(i * 16 + j) % len(tm)] == 0) or (j % 4 == 0)
                if j % 8 == 0 and bar_num % 2 == 1:
                    rh.append((_bell_midi_in_range(b, shift, 70, 84), 2, "->" if j == 0 else ""))
                    lh.append((_bell_midi_in_range(b, shift, 44, 60), 2, ""))
                elif j % 8 == 1 and bar_num % 2 == 1:
                    continue
                elif use_rh:
                    rh.append((_bell_midi_in_range(b, shift, 66, 84), 1, ""))
                    lh.append((None, 1, ""))
                else:
                    rh.append((None, 1, ""))
                    lh.append((_bell_midi_in_range(b, shift, 44, 63), 1, ""))

        # Pedal low rumbles & bell anchors
        if bar_num == 1:
            ped: list[Event] = [
                ((36, 37), 12, r'''\ff^"Ped. 16' Subbass, 8' Principal"'''),
                (None, 4, ""),
            ]
        elif bar_num in (2, 3, 5, 6, 9, 10):
            root = 38 if bar_num % 2 == 0 else 36
            ped = [((root, root + 7), 8, ""), ((root, root + 1), 8, "")]
        elif bar_num in squeak_bars:
            ped = [(None, 8, ""), ((36, 37), 4, r"\mf--"), (None, 4, "")]
        elif bar_num == 12:
            ped = [((36, 43), 8, r"\ff->"), (None, 8, "")]
        else:
            ped = [(38, 4, r"\f->"), (44, 4, "->"), (37, 8, "")]

        rh_bars.append(rh)
        lh_bars.append(lh)
        ped_bars.append(ped)

    return rh_bars, lh_bars, ped_bars


def build_section_2() -> tuple[list[list[Event]], list[list[Event]], list[list[Event]]]:
    """Section II (mm. 13-22): Listening Window I & Stacked-Interval Clusters."""
    rh_bars: list[list[Event]] = []
    lh_bars: list[list[Event]] = []
    ped_bars: list[list[Event]] = []

    # m. 13: complete mandated silence
    rh_bars.append([(None, 16, r'^"Listening window I — let room decay"')])
    lh_bars.append([(None, 16, "")])
    ped_bars.append([(None, 16, "")])

    axes = [68, 69, 71, 66, 73, 68, 74, 67, 69]
    for idx, axis in enumerate(axes):
        bar_num = 14 + idx
        wedge = expanding_wedge(axis, 9)
        rh_chord = _clamp_chord_to_span([p for p in wedge if p >= 64], 60, 84, 4)
        if not rh_chord:
            rh_chord = (68, 69, 73)
        lh_chord = _clamp_chord_to_span([p - 12 for p in wedge], 42, 65, 4)
        if not lh_chord:
            lh_chord = (50, 56, 57)

        if bar_num == 14:
            rh: list[Event] = [
                (rh_chord, 12, r'\p\<^"Sw. Strings + Celeste"'),
                (None, 4, r"\!"),
            ]
            lh: list[Event] = [(lh_chord, 12, r"\p\<"), (None, 4, r"\!")]
            ped: list[Event] = [(36, 12, r"\p"), (None, 4, "")]
        elif bar_num in (16, 19, 21):
            # Sudden pp high squeaks interrupting terraced clusters
            sq = [85, 87, 89][idx % 3]
            sq2 = [86, 88, 84][idx % 3]
            rh = [
                (rh_chord, 8, r"\f--" if bar_num == 16 else r"\ff->"),
                (None, 2, ""),
                (sq, 1, r'''\pp-.^"Sw. 2' Piccolo"'''),
                (None, 1, ""),
                (sq2, 1, "-."),
                (None, 3, ""),
            ]
            lh = [(lh_chord, 8, r"\f--" if bar_num == 16 else r"\ff->"), (None, 8, "")]
            ped = [
                ((36, 37) if bar_num != 19 else (42, 43), 8, r"\f"),
                (36, 8, r"\p"),
            ]
        elif bar_num == 22:
            # Crescendo cluster bridge into Section III
            rh = [(rh_chord, 8, r"\mf\<"), (_clamp_chord_to_span([p + 2 for p in rh_chord], 60, 85, 4), 8, r"\ff")]
            lh = [(lh_chord, 8, r"\mf\<"), (_clamp_chord_to_span([p + 2 for p in lh_chord], 40, 66, 4), 8, r"\ff")]
            ped = [((36, 43), 8, r"\mf\<"), ((37, 44), 8, r"\ff")]
        else:
            dyn = r"\mp" if bar_num == 15 else (r"\mf" if bar_num == 17 else (r"\f" if bar_num == 18 else r"\ff"))
            rh = [(rh_chord, 8, dyn), (_clamp_chord_to_span([p + 1 for p in rh_chord], 60, 85, 4), 8, "")]
            lh = [(lh_chord, 8, dyn), (_clamp_chord_to_span([p - 1 for p in lh_chord], 40, 66, 4), 8, "")]
            ped = [(36 + (idx % 3), 8, dyn), (42 - (idx % 2), 8, "")]

        rh_bars.append(rh)
        lh_bars.append(lh)
        ped_bars.append(ped)

    return rh_bars, lh_bars, ped_bars


def build_section_3(
    hunt_rows: list[list[int]],
    sturm: list[int],
    tm: list[int],
) -> tuple[list[list[Event]], list[list[Event]], list[list[Event]]]:
    """Section III (mm. 23-36): Phasing Ostinato & Change-Ringing Engine."""
    rh_bars: list[list[Event]] = []
    lh_bars: list[list[Event]] = []
    ped_bars: list[list[Event]] = []

    # Stacked-tritone/fourth pedal cantus: C2 -> F#2 -> B2 -> E2 -> Bb2 -> D#2 -> A2 -> D2
    cantus = [36, 42, 47, 40, 46, 39, 45, 38]
    rh_shifts = [0, 2, 4, 5, 7, 9, 11, 0, 2, 4, 5, 7, 9, 11]
    ostinato_chords = [
        (50, 56, 57),  # D-G#-A
        (52, 57, 61),  # E-A-C#
        (49, 56, 59),  # C#-G#-B
    ]

    for i in range(14):
        bar_num = 23 + i
        row = hunt_rows[i % len(hunt_rows)]
        next_row = hunt_rows[(i + 1) % len(hunt_rows)]
        shift = rh_shifts[i]

        # LH: asymmetric ostinato chords using Sturmian/Thue-Morse (5+5+6 or 3+3+2)
        if sturm[i % len(sturm)] == 1:
            # 5+5+6 grouping: 4+1, 4+1, 4+2 -> expressed with valid durations
            # Wait: valid durations are 1,2,3,4,6,8,12,16.
            # 5 = 3+2 or 4+1 (accented chord on 3 then 2 rest/chord, or 2+3)
            # Let's build crisp ostinato: [3, 2, 3, 2, 4, 2] = 16!
            # Accents at beats 0, 5, 10 (5+5+6)
            c0 = ostinato_chords[tm[i % len(tm)]]
            c1 = ostinato_chords[(tm[(i + 1) % len(tm)] + 1) % 3]
            lh: list[Event] = [
                (c0, 3, (r'\f->' if bar_num == 23 else "->")),
                (None, 2, ""),
                (c1, 3, "->"),
                (None, 2, ""),
                (c0, 4, "->"),
                (c1, 2, "-."),
            ]
        else:
            # 3+3+2+3+3+2 = 16 semiquaver ostinato!
            c0 = ostinato_chords[0]
            c1 = ostinato_chords[2]
            lh = [
                (c0, 3, (r'\f->' if bar_num == 23 else "->")),
                (c1, 3, "->"),
                (c0, 2, "-."),
                (c1, 3, "->"),
                (c0, 3, "->"),
                (c1, 2, "-."),
            ]

        # RH: 12-row Plain Hunt cycle weaving runs and ringing bell imitations
        rh: list[Event] = []
        if i % 4 == 3:
            # Bell imitation punctuation bar
            b0 = _bell_midi_in_range(row[0], shift, 72, 84)
            b1 = _bell_midi_in_range(row[1], shift, 72, 84)
            bell_a = _clamp_chord_to_span([b0, b0 + 7, b0 + 13], 66, 86, 3)
            bell_b = _clamp_chord_to_span([b1, b1 + 6, b1 + 11], 66, 86, 3)
            rh.append((bell_a, 4, "->"))
            for j in range(4):
                rh.append((_bell_midi_in_range(row[j + 2], shift, 70, 86), 1, ""))
            rh.append((bell_b, 4, "->"))
            for j in range(4):
                rh.append((_bell_midi_in_range(next_row[j], shift, 70, 86), 1, ""))
        else:
            seq16 = (row + next_row + row[:4])[:16]
            for j, b in enumerate(seq16):
                pitch = _bell_midi_in_range(b, shift, 67, 86)
                attrs = ""
                if bar_num == 23 and j == 0:
                    attrs = r'''\f^"Gt. + Sw. coupled (8' 4' 2')"'''
                elif j % 6 == 0:
                    attrs = "->"
                rh.append((pitch, 1, attrs))

        # Pedal accelerating cantus: whole notes (mm. 23-28), halves (29-32), quarters (33-36)
        if bar_num <= 28:
            p_note = cantus[i % len(cantus)]
            ped: list[Event] = [(p_note, 16, r"\f" if bar_num == 23 else "")]
        elif bar_num <= 32:
            p0 = cantus[(2 * i) % len(cantus)]
            p1 = cantus[(2 * i + 1) % len(cantus)]
            ped = [(p0, 8, "->"), (p1, 8, "->")]
        else:
            ped = [
                (cantus[(4 * i + k) % len(cantus)], 4, "->")
                for k in range(4)
            ]

        rh_bars.append(rh)
        lh_bars.append(lh)
        ped_bars.append(ped)

    return rh_bars, lh_bars, ped_bars


def build_section_4(
    hunt_rows: list[list[int]],
    tm: list[int],
) -> tuple[list[list[Event]], list[list[Event]], list[list[Event]]]:
    """Section IV (mm. 37-46): Full Organ Fracture & Endurance Climax."""
    rh_bars: list[list[Event]] = []
    lh_bars: list[list[Event]] = []
    ped_bars: list[list[Event]] = []

    for i in range(10):
        bar_num = 37 + i
        row = hunt_rows[i % len(hunt_rows)]
        nxt = hunt_rows[(i + 1) % len(hunt_rows)]

        if bar_num == 45:
            # Towering 9-note bell-spectrum cluster build
            rh_c = (74, 76, 80, 81)  # D5, E5, G#5, A5 (span 7)
            lh_c = (50, 57, 61)      # D3, A3, C#4 (span 11)
            ped_c = (36, 43)         # C2, G2 (span 7) -> total 9 notes
            rh: list[Event] = [(rh_c, 8, r"\fff->"), ((77, 81, 85, 89), 8, "->")]
            lh: list[Event] = [(lh_c, 8, r"\fff->"), ((49, 55, 60), 8, "->")]
            ped: list[Event] = [(ped_c, 8, r"\fff->"), ((36, 37), 8, "->")]
        elif bar_num == 46:
            # 9-note full-organ bell-spectrum cluster + guillotine cutoff on beat 4
            rh_c = (77, 81, 85, 89)  # F5, A5, C#6, F6 (span 12)
            lh_c = (48, 52, 56)      # C3, E3, G#3 (span 8)
            ped_c = (36, 43)         # C2, G2 (span 7) -> total 9 notes
            rh = [(rh_c, 12, "->"), (None, 4, "")]
            lh = [(lh_c, 12, "->"), (None, 4, "")]
            ped = [(ped_c, 12, "->"), (None, 4, "")]
        elif bar_num % 2 == 1:
            # Brutal Plain Hunt vertical cluster-chord slabs (quarter/eighth fractures)
            slab_a = _clamp_chord_to_span(
                [_bell_midi_in_range(b, i, 68, 84) for b in row[:4]], 60, 86, 4
            )
            slab_b = _clamp_chord_to_span(
                [_bell_midi_in_range(b, i + 3, 68, 84) for b in nxt[:4]], 60, 86, 4
            )
            lh_a = _clamp_chord_to_span(
                [_bell_midi_in_range(b, i, 44, 62) for b in row[2:]], 36, 65, 4
            )
            lh_b = _clamp_chord_to_span(
                [_bell_midi_in_range(b, i + 3, 44, 62) for b in nxt[2:]], 36, 65, 4
            )
            attr_top = r'''\fff->^"Full Organ (Tutti, 16' 8' 4' 2' + Mixt. + Reeds)"''' if bar_num == 37 else "->"
            rh = [(slab_a, 4, attr_top), (slab_b, 4, "->"), (slab_a, 2, "-."), (slab_b, 2, "-."), (slab_a, 4, "->")]
            lh = [(lh_a, 4, r"\fff->" if bar_num == 37 else "->"), (lh_b, 4, "->"), (lh_a, 2, "-."), (lh_b, 2, "-."), (lh_a, 4, "->")]
            ped = [(36, 2, r"\fff" if bar_num == 37 else ""), (37, 2, ""), (42, 2, ""), (43, 2, ""), ((36, 37), 4, "->"), ((36, 43), 4, "->")]
        else:
            # High-velocity interlocking 16th-note runs across manuals
            rh = []
            lh = []
            seq16 = (row + nxt + row[:4])[:16]
            for j, b in enumerate(seq16):
                if tm[(i * 16 + j) % len(tm)] == 0:
                    rh.append((_bell_midi_in_range(b, i, 70, 88), 1, ""))
                    lh.append((None, 1, ""))
                else:
                    rh.append((None, 1, ""))
                    lh.append((_bell_midi_in_range(b, i, 44, 65), 1, ""))
            ped = [(36, 4, "->"), (37, 4, "->"), (42, 4, "->"), (43, 4, "->")]

        rh_bars.append(rh)
        lh_bars.append(lh)
        ped_bars.append(ped)

    return rh_bars, lh_bars, ped_bars


def build_section_5() -> tuple[list[list[Event]], list[list[Event]], list[list[Event]]]:
    """Section V (mm. 47-56): Listening Window II & Stripped-Down Hollow Coda."""
    rh_bars: list[list[Event]] = []
    lh_bars: list[list[Event]] = []
    ped_bars: list[list[Event]] = []

    # m. 47: complete mandated silence
    rh_bars.append([(None, 16, r'^"Listening window II — listen to decay"')])
    lh_bars.append([(None, 16, "")])
    ped_bars.append([(None, 16, "")])

    # mm. 48-55: rhythmic density stripped nearly to zero
    for bar_num in range(48, 56):
        if bar_num == 48:
            rh: list[Event] = [
                (None, 4, r'''\pp^"Sw. 8' Flute + 2' Piccolo (box closed)"'''),
                (85, 1, "-."),
                (None, 3, ""),
                (None, 8, ""),
            ]
            lh: list[Event] = [(None, 16, r"\pp")]
            ped: list[Event] = [(36, 16, r"\pp")]
        elif bar_num == 49:
            rh = [(None, 8, ""), ((62, 69), 8, "--")]
            lh = [(None, 16, "")]
            ped = [(36, 16, "")]
        elif bar_num == 50:
            rh = [(None, 6, ""), (86, 1, "-."), (None, 1, ""), (None, 8, "")]
            lh = [((56, 61), 8, "--"), (None, 8, "")]
            ped = [(36, 16, "")]
        elif bar_num == 51:
            rh = [(None, 12, ""), (89, 1, "-."), (None, 3, "")]
            lh = [(None, 16, "")]
            ped = [(36, 16, "")]
        elif bar_num == 52:
            # Brief Db2 beating flicker in pedal
            rh = [((68, 73), 8, "--"), (None, 8, "")]
            lh = [(None, 16, "")]
            ped = [(36, 8, ""), ((36, 37), 4, ""), (36, 4, "")]
        elif bar_num == 53:
            rh = [(None, 4, ""), (85, 1, "-."), (None, 1, ""), (None, 4, ""), (86, 1, "-."), (None, 1, ""), (None, 4, "")]
            lh = [(None, 8, ""), ((50, 57), 8, "--")]
            ped = [(36, 16, "")]
        elif bar_num == 54:
            rh = [((62, 69), 12, "--"), (None, 4, "")]
            lh = [(None, 16, "")]
            ped = [(36, 16, "")]
        else:  # bar_num == 55
            rh = [(None, 8, ""), (None, 2, ""), (85, 1, "-."), (None, 1, ""), (None, 4, "")]
            lh = [(None, 16, "")]
            ped = [(36, 16, "")]

        rh_bars.append(rh)
        lh_bars.append(lh)
        ped_bars.append(ped)

    # m. 56: Final sustained bell-spectrum manual chord over C2 pedal (morendo)
    rh_bars.append([((69, 74, 76), 16, r'\pp^"morendo"')])
    lh_bars.append([((56, 61), 16, r"\pp")])
    ped_bars.append([(36, 16, r"\pp")])

    return rh_bars, lh_bars, ped_bars


def _flatten_pitches(pitches: int | tuple[int, ...] | list[int] | None) -> list[int]:
    if pitches is None:
        return []
    if isinstance(pitches, (tuple, list)):
        return [int(p) for p in pitches]
    return [int(pitches)]


def verify_invariants(
    rh_bars: list[list[Event]],
    lh_bars: list[list[Event]],
    ped_bars: list[list[Event]],
    hunt_rows: list[list[int]],
) -> dict[str, int | float]:
    """Assert structural, rhythmic, range, silence, and change-ringing invariants."""
    assert len(rh_bars) == 56, f"Expected 56 RH bars, got {len(rh_bars)}"
    assert len(lh_bars) == 56, f"Expected 56 LH bars, got {len(lh_bars)}"
    assert len(ped_bars) == 56, f"Expected 56 Pedal bars, got {len(ped_bars)}"

    # Plain Hunt verification
    assert len(hunt_rows) == 12, f"Expected 12 Plain Hunt rows, got {len(hunt_rows)}"
    unique_rows = {tuple(r) for r in hunt_rows}
    assert len(unique_rows) == 12, "Plain Hunt rows are not unique"
    for r in hunt_rows:
        assert sorted(r) == [0, 1, 2, 3, 4, 5], f"Invalid Plain Hunt permutation: {r}"

    # Listening windows (mm. 13 and 47 -> indices 12 and 46)
    for win_idx in (12, 46):
        for staff_name, bars in (("rh", rh_bars), ("lh", lh_bars), ("pedal", ped_bars)):
            bar = bars[win_idx]
            assert len(bar) == 1 and bar[0][0] is None and bar[0][1] == 16, (
                f"Bar {win_idx + 1} ({staff_name}) must be complete silence r1, got {bar}"
            )

    total_notes = 0
    min_midi = 127
    max_midi = 0

    for staff_name, bars in (("rh", rh_bars), ("lh", lh_bars), ("pedal", ped_bars)):
        low, high, max_chord = STAFF_BOUNDS[staff_name]
        for b_idx, bar in enumerate(bars):
            dur_sum = sum(ev[1] for ev in bar)
            assert dur_sum == 16, (
                f"{staff_name} bar {b_idx + 1} sums to {dur_sum} 16ths (expected 16)"
            )
            for pitches, dur_16, _ in bar:
                assert dur_16 in DURATION_LABELS, f"Invalid duration {dur_16}"
                pts = _flatten_pitches(pitches)
                if pts:
                    total_notes += len(pts)
                    assert len(pts) <= max_chord, (
                        f"{staff_name} bar {b_idx + 1} chord too large: {pts}"
                    )
                    assert max(pts) - min(pts) <= 12, (
                        f"{staff_name} bar {b_idx + 1} chord span > 12: {pts}"
                    )
                    for p in pts:
                        assert low <= p <= high, (
                            f"{staff_name} bar {b_idx + 1} pitch {p} outside [{low}, {high}]"
                        )
                        min_midi = min(min_midi, p)
                        max_midi = max(max_midi, p)

    # Exact duration from section tempos:
    # I: 12 bars @ 116 bpm, II: 10 bars @ 88 bpm, III: 14 bars @ 116 bpm,
    # IV: 10 bars @ 128 bpm, V: 10 bars @ 68 bpm
    est_sec = (
        12 * 4 * (60.0 / 116.0)
        + 10 * 4 * (60.0 / 88.0)
        + 14 * 4 * (60.0 / 116.0)
        + 10 * 4 * (60.0 / 128.0)
        + 10 * 4 * (60.0 / 68.0)
    )
    return {
        "bars": 56,
        "total_notes": total_notes,
        "min_midi": min_midi,
        "max_midi": max_midi,
        "est_duration_sec": round(est_sec, 2),
    }


def generate_score() -> Path:
    """Build the full LilyPond score and verify all invariants."""
    hunt_rows = plain_hunt(6)
    tm = thue_morse(1024)
    sturm = sturmian_sequence(128)

    s1_rh, s1_lh, s1_ped = build_section_1(hunt_rows, tm)
    s2_rh, s2_lh, s2_ped = build_section_2()
    s3_rh, s3_lh, s3_ped = build_section_3(hunt_rows, sturm, tm)
    s4_rh, s4_lh, s4_ped = build_section_4(hunt_rows, tm)
    s5_rh, s5_lh, s5_ped = build_section_5()

    rh_bars = s1_rh + s2_rh + s3_rh + s4_rh + s5_rh
    lh_bars = s1_lh + s2_lh + s3_lh + s4_lh + s5_lh
    ped_bars = s1_ped + s2_ped + s3_ped + s4_ped + s5_ped

    stats = verify_invariants(rh_bars, lh_bars, ped_bars, hunt_rows)

    tempo_changes = {
        1: r'\tempo "Mechanisch, resonant" 4 = 116',
        13: r'\tempo "Still, listening" 4 = 88',
        23: r'\tempo "Driving, relentless" 4 = 116',
        37: r'\tempo "Furioso, meccanico" 4 = 128',
        47: r'\tempo "Hollow, fragile" 4 = 68',
    }
    manual_flat_bars = {9, 10, 16, 22}
    ped_flat_bars = {1, 4, 8, 16, 22, 37, 38, 45, 52}

    rh_ly = _format_bars(rh_bars, tempo_changes=tempo_changes, prefer_flats_bars=manual_flat_bars)
    lh_ly = _format_bars(lh_bars, prefer_flats_bars=manual_flat_bars)
    ped_ly = _format_bars(ped_bars, prefer_flats_bars=ped_flat_bars)

    header = render_header(
        title="2026.13 (Hollow Toccata)",
        subtitle="Short Toccata for Solo Pipe Organ (after Sebastian Adams)",
        composer="Sebastian Adams",
        date="2026-12-04",
        model="gemini-2.5-pro",
        instrumentation="Solo Pipe Organ",
        copyright_text=UNLICENSE_COPYRIGHT,
        tagline=UNLICENSE_COPYRIGHT,
    )

    manuals = render_piano_staff(
        right_music=rh_ly,
        left_music=lh_ly,
        name="Manuals",
        short_name="Man.",
        midi_instrument="church organ",
    )
    pedal = render_staff(
        music=ped_ly,
        name="Pedal",
        short_name="Ped.",
        midi_instrument="church organ",
        clef="bass",
    )

    score_ly = render_score(
        staves=[manuals, pedal],
        header=header,
        version="2.24.4",
        include_midi=True,
    )
    write_lilypond(SCORE_PATH, score_ly)

    print(
        f"All invariants verified: bars={stats['bars']}, "
        f"notes={stats['total_notes']}, "
        f"midi_range=[{stats['min_midi']}, {stats['max_midi']}], "
        f"est_duration_sec={stats['est_duration_sec']}"
    )
    return SCORE_PATH


if __name__ == "__main__":
    generate_score()
