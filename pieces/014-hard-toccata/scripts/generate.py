#!/usr/bin/env python3
"""Deterministic score generator for Piece 014: Hard Toccata (after Gerald Barry).

Synthesizes Gerald Barry's signature organ and keyboard hallmarks:
- Brutal triple-octave unisons driven by asymmetric 5-eighth-note cells
  hammered across 4/4 barlines at full pelt.
- Mangled Baroque chorale passing-chord progressions sabotaged by wrong-bass
  clashes and mechanical "stuck-record" loops.
- A strict 3-voice octave canon (RH, LH at +2 beats, Pedal at +4 beats).
- Sudden "power-cut" silence (m. 43) and an extreme-register chasm (mm. 44-47)
  where shrill upper manuals shriek above a roaring pedal with LH tacit.
- Deadpan, garish, diamond-hard fff finale slamming chorale shards against
  unison runs before three spaced tonic strikes and an abrupt double barline.
"""

from __future__ import annotations

import sys
from pathlib import Path
from typing import Sequence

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

PIECE_DIR = Path(__file__).resolve().parent.parent
SCORE_PATH = PIECE_DIR / "score.ly"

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

Event = tuple[int | tuple[int, ...] | list[int] | None, int, str]


def _clamp_chord(notes: Sequence[int], low: int, high: int, max_notes: int) -> tuple[int, ...]:
    folded = sorted({fold_to_range(int(p), low, high) for p in notes})
    if len(folded) > max_notes:
        folded = folded[:max_notes]
    while len(folded) > 1 and (folded[-1] - folded[0]) > 12:
        folded.pop()
    return tuple(folded)


def _slice_stream_to_bars(stream: list[Event], total_bars: int) -> list[list[Event]]:
    """Pack a beat-aligned Event stream cleanly into `total_bars` 4/4 measures."""
    bars: list[list[Event]] = [[] for _ in range(total_bars)]
    bar_idx = 0
    bar_rem = 16
    for pitches, dur, attrs in stream:
        rem = dur
        first_chunk = True
        while rem > 0:
            if bar_idx >= total_bars:
                raise ValueError(f"Stream overflows {total_bars} bars")
            take = min(rem, bar_rem)
            if take not in DURATION_LABELS:
                raise ValueError(f"Split produced unsupported duration {take} at bar {bar_idx + 1}")
            chunk_attrs = attrs if first_chunk else ""
            bars[bar_idx].append((pitches, take, chunk_attrs))
            first_chunk = False
            rem -= take
            bar_rem -= take
            if bar_rem == 0:
                bar_idx += 1
                bar_rem = 16
    if bar_idx != total_bars or bar_rem != 16:
        raise ValueError(f"Stream ended at bar {bar_idx}, remaining={bar_rem} (expected {total_bars} full bars)")
    return bars


def _format_event(ev: Event, prefer_flats: bool = False) -> str:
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
    final_barline: str = "||",
) -> str:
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


def _unison_pitches_for_pc(pc: int, prev_rh: int | None = None) -> tuple[int, int, int]:
    """Map a pitch class (0..11) to playable triple-octave unison (RH, LH, Pedal)."""
    # RH in [72, 88] (C5-E6), LH one octave lower clamped to [48, 67], Pedal in [36, 47]
    rh = fold_to_range(72 + pc, 72, 86)
    if prev_rh is not None and abs((rh - 12) - prev_rh) < abs(rh - prev_rh) and (rh - 12) >= 69:
        rh -= 12
    lh = fold_to_range(rh - 12, 55, 67)
    ped = fold_to_range(pc + 36, 36, 47)
    return rh, lh, ped


def build_block_a() -> tuple[list[list[Event]], list[list[Event]], list[list[Event]]]:
    """Block A (mm. 1-14): Triple-Octave Unison Steamroller."""
    # 5-eighth-note asymmetric cell: [C, B, G, C, F#] + transpositions across 10 bars
    base_cell = [0, 11, 7, 0, 6]
    transpositions = [0, 0, 2, 2, 5, 5, 0, 7, 2, 0]

    rh_stream: list[Event] = []
    lh_stream: list[Event] = []
    ped_stream: list[Event] = []

    # 10 bars * 8 eighths = 80 eighth notes = 16 iterations of the 5-eighth cell
    for idx in range(80):
        bar_idx = idx // 8
        shift = transpositions[bar_idx]
        pc = (base_cell[idx % 5] + shift) % 12
        rh_p, lh_p, ped_p = _unison_pitches_for_pc(pc)

        accent = "->" if (idx % 5 == 0 and idx > 0) else ""
        if idx == 0:
            rh_attr = r'''\ff->^"Full Organ (8' 4' 2' + Mixt. + Reeds) — sempre ff"'''
            lh_attr = r"\ff->"
            ped_attr = r'''\ff->^"Ped. 16' 8' 4' + Reeds"'''
        else:
            rh_attr = accent
            lh_attr = accent
            ped_attr = accent

        rh_stream.append((rh_p, 2, rh_attr))
        lh_stream.append((lh_p, 2, lh_attr))
        ped_stream.append((ped_p, 2, ped_attr))

    # mm. 11-13: 16th-note triple-octave unison sprint (3 bars * 16 sixteenths = 48 sixteenths)
    run_cell = [0, 2, 4, 6, 7, 11, 7, 6, 4, 2, 0, 11, 6, 7, 9, 11]
    for b_offset in range(3):
        shift = [0, 2, 7][b_offset]
        for j in range(16):
            pc = (run_cell[j] + shift) % 12
            rh_p, lh_p, ped_p = _unison_pitches_for_pc(pc)
            attr = "->" if j % 4 == 0 else ""
            rh_stream.append((rh_p, 1, attr))
            lh_stream.append((lh_p, 1, attr))
            ped_stream.append((ped_p, 1, attr))

    # m. 14: 4 hammered C eighth-note unisons + abrupt 2-beat guillotine silence
    for k in range(4):
        rh_stream.append((72, 2, "->"))
        lh_stream.append((60, 2, "->"))
        ped_stream.append((36, 2, "->"))
    rh_stream.append((None, 8, ""))
    lh_stream.append((None, 8, ""))
    ped_stream.append((None, 8, ""))

    return (
        _slice_stream_to_bars(rh_stream, 14),
        _slice_stream_to_bars(lh_stream, 14),
        _slice_stream_to_bars(ped_stream, 14),
    )


def _chorale_bar(
    chords: list[tuple[tuple[int, ...], tuple[int, ...], int, int, str]],
    first_bar: bool = False,
) -> tuple[list[Event], list[Event], list[Event]]:
    """Build one chorale measure from (rh_chord, lh_chord, ped_note, dur_16, attr)."""
    rh: list[Event] = []
    lh: list[Event] = []
    ped: list[Event] = []
    for idx, (rh_c, lh_c, p_n, dur, attr) in enumerate(chords):
        rh_a = attr
        lh_a = ""
        ped_a = ""
        if first_bar and idx == 0:
            rh_a = r'''\f^"Gt. Principals 8' 4' 2' (non legato)"''' + attr
            lh_a = r"\f"
            ped_a = r"\f"
        rh.append((_clamp_chord(rh_c, 60, 89, 4), dur, rh_a))
        lh.append((_clamp_chord(lh_c, 36, 67, 4), dur, lh_a))
        ped.append((fold_to_range(p_n, 36, 62), dur, ped_a))
    return rh, lh, ped


def build_block_b() -> tuple[list[list[Event]], list[list[Event]], list[list[Event]]]:
    """Block B (mm. 15-26): Mangled Bach Chorale Passing-Chord Machine."""
    rh_bars: list[list[Event]] = []
    lh_bars: list[list[Event]] = []
    ped_bars: list[list[Event]] = []

    # mm. 15-20: Baroque C major / A minor passing-chord chorale with sabotaged cadential basses
    phrase_bars = [
        # m. 15: I - V6/5 - I - IV6 (clean Baroque opening, stiffly marcato)
        [
            ((72, 76, 79), (48, 55, 60), 48, 4, "--"),
            ((71, 74, 79), (47, 53, 59), 47, 4, "--"),
            ((72, 76, 79), (48, 55, 60), 48, 4, "--"),
            ((69, 72, 77), (45, 53, 60), 45, 4, "--"),
        ],
        # m. 16: ii6 - V - I sabotaged by F#2 bass clash!
        [
            ((69, 74, 77), (50, 53, 60), 41, 4, "--"),
            ((71, 74, 79), (47, 55, 59), 43, 4, "--"),
            ((72, 76, 79), (48, 55, 60), 42, 8, r"\ff->"),  # C major over F#2!
        ],
        # m. 17: A minor chorale phrase with passing chords
        [
            ((69, 72, 76), (45, 52, 57), 45, 4, "--"),
            ((71, 74, 77), (47, 53, 59), 47, 4, "--"),
            ((72, 76, 81), (48, 52, 57), 48, 4, "--"),
            ((71, 76, 80), (47, 52, 56), 40, 4, "--"),
        ],
        # m. 18: V - i cadence sabotaged by Bb2 bass clash!
        [
            ((69, 72, 76), (45, 52, 57), 45, 4, "--"),
            ((71, 74, 79), (47, 53, 55), 43, 4, "--"),
            ((69, 72, 76), (45, 52, 57), 46, 8, r"\ff->"),  # A minor over Bb2!
        ],
        # m. 19: Passing 8ths in Baroque style
        [
            ((72, 76, 79), (48, 55, 60), 48, 2, ""),
            ((74, 77, 81), (50, 57, 62), 50, 2, ""),
            ((76, 79, 83), (52, 59, 64), 52, 4, "--"),
            ((74, 77, 79), (50, 55, 59), 43, 4, "--"),
            ((72, 76, 79), (48, 55, 60), 37, 4, r"\ff->"),  # C major over C#2!
        ],
        # m. 20: G7 -> C over F#2
        [
            ((71, 74, 77, 79), (47, 55, 59), 43, 4, "--"),
            ((72, 76, 79), (48, 55, 60), 48, 4, "--"),
            ((71, 74, 79), (47, 55, 59), 43, 4, "--"),
            ((72, 76, 79), (48, 55, 60), 42, 4, "->"),
        ],
    ]
    for idx, chs in enumerate(phrase_bars):
        r_b, l_b, p_b = _chorale_bar(chs, first_bar=(idx == 0))
        rh_bars.append(r_b)
        lh_bars.append(l_b)
        ped_bars.append(p_b)

    # mm. 21-24: Stuck-record mechanical loop (2-beat passing pair hammered 8 times)
    stuck_pair = [
        ((72, 76, 79), (48, 55, 60), 42, 4, r"\ff->"),
        ((71, 74, 79), (47, 53, 59), 43, 4, "->"),
    ]
    for loop_bar in range(4):
        pair = stuck_pair + stuck_pair
        r_b, l_b, p_b = _chorale_bar(pair, first_bar=False)
        if loop_bar == 0:
            # Strip duplicate \ff on second half; keep crisp accents
            r_b = [(r_b[0][0], r_b[0][1], r"\ff->"), (r_b[1][0], r_b[1][1], "->"), (r_b[2][0], r_b[2][1], "->"), (r_b[3][0], r_b[3][1], "->")]
        else:
            r_b = [(c[0], c[1], "->") for c in r_b]
        rh_bars.append(r_b)
        lh_bars.append(l_b)
        ped_bars.append(p_b)

    # mm. 25-26: Final sabotaged chorale cadence + beat-4 guillotine cutoff
    m25 = [
        ((74, 77, 81), (50, 57, 62), 38, 4, "->"),
        ((71, 74, 79), (47, 53, 59), 43, 4, "->"),
        ((72, 76, 79), (48, 55, 60), 37, 4, "->"),
        ((71, 74, 79), (47, 55, 59), 46, 4, "->"),
    ]
    r25, l25, p25 = _chorale_bar(m25)
    rh_bars.append(r25)
    lh_bars.append(l25)
    ped_bars.append(p25)

    # m. 26: 3 beats of hammered cadences then beat-4 rest cutoff
    rh_bars.append([((72, 76, 79), 4, "->"), ((71, 74, 79), 4, "->"), ((72, 76, 79), 4, "->"), (None, 4, "")])
    lh_bars.append([((48, 55, 60), 4, "->"), ((47, 55, 59), 4, "->"), ((48, 55, 60), 4, "->"), (None, 4, "")])
    ped_bars.append([(42, 4, "->"), (43, 4, "->"), (36, 4, "->"), (None, 4, "")])

    return rh_bars, lh_bars, ped_bars


def build_canon_subject() -> list[tuple[int, int, str]]:
    """Build a 14-bar (224-16th) jagged Baroque/Barry canon subject (pc, dur_16, attr).

    All dur=4 events sit strictly on beat boundaries (t % 4 == 0) so shifting by
    +4 or +8 sixteenths never crosses a barline.
    """
    # One 2-bar (32-16th) rhythmic-melodic module repeated & transposed 7 times = 14 bars (224 sixteenths)
    # Sum of durations in module: 4 + 2 + 2 + 2 + 2 + 4 + 2 + 2 + 2 + 2 + 4 + 4 = 32
    module_pcs = [0, 7, 11, 6, 0, 4, 9, 2, 6, 11, 7, 0]
    module_durs = [4, 2, 2, 2, 2, 4, 2, 2, 2, 2, 4, 4]
    assert sum(module_durs) == 32

    shifts = [0, 2, 5, 7, 0, 10, 0]
    subject: list[tuple[int, int, str]] = []
    for mod_idx, shift in enumerate(shifts):
        for k, (pc, dur) in enumerate(zip(module_pcs, module_durs)):
            attr = "->" if k in (0, 5, 10) else ""
            subject.append(((pc + shift) % 12, dur, attr))
    assert sum(d for _, d, _ in subject) == 224
    return subject


def build_block_c(
    canon_subject: list[tuple[int, int, str]],
) -> tuple[list[list[Event]], list[list[Event]], list[list[Event]]]:
    """Block C (mm. 27-42): Strict 3-Voice Octave Canon (RH, LH +2 beats, Ped +4 beats)."""
    # Map canon_subject into each staff's idiomatic octave
    def _subject_events(base_c: int, low: int, high: int, first_attr: str = "") -> list[Event]:
        out: list[Event] = []
        for idx, (pc, dur, attr) in enumerate(canon_subject):
            p = fold_to_range(base_c + pc, low, high)
            a = f"{first_attr}{attr}" if idx == 0 else attr
            out.append((p, dur, a))
        return out

    rh_canon = _subject_events(72, 72, 86, first_attr=r'''\ff^"Gt. + Pos. + Sw. (bright, fierce)"''')
    lh_canon = _subject_events(48, 48, 65, first_attr=r"\ff")
    ped_canon = _subject_events(36, 36, 48, first_attr=r"\ff")

    # 16 bars total = 256 sixteenths
    # RH: 224 sixteenths canon + 32 sixteenths cadential slam (mm. 41-42)
    rh_tail: list[Event] = [
        (72, 2, "->"), (78, 2, ""), (79, 2, ""), (72, 2, ""),
        (83, 2, "->"), (79, 2, ""), (78, 2, ""), (74, 2, ""),
        (72, 4, "->"), (72, 4, "->"), (72, 4, "->"), (None, 4, ""),
    ]
    rh_stream = rh_canon + rh_tail

    # LH: r4 (4 sixteenths) + 224 sixteenths canon + 28 sixteenths cadential slam
    lh_tail: list[Event] = [
        (60, 2, "->"), (66, 2, ""), (67, 2, ""), (60, 2, ""),
        (59, 2, "->"), (55, 2, ""),
        (60, 4, "->"), (60, 4, "->"), (60, 4, "->"), (None, 4, ""),
    ]
    lh_stream: list[Event] = [(None, 4, "")] + lh_canon + lh_tail

    # Pedal: r2 (8 sixteenths) + 224 sixteenths canon + 24 sixteenths cadential slam
    ped_tail: list[Event] = [
        (36, 2, "->"), (42, 2, ""), (43, 2, ""), (36, 2, ""),
        (36, 4, "->"), (36, 4, "->"), (36, 4, "->"), (None, 4, ""),
    ]
    ped_stream: list[Event] = [(None, 8, "")] + ped_canon + ped_tail

    return (
        _slice_stream_to_bars(rh_stream, 16),
        _slice_stream_to_bars(lh_stream, 16),
        _slice_stream_to_bars(ped_stream, 16),
    )


def build_block_d() -> tuple[list[list[Event]], list[list[Event]], list[list[Event]]]:
    """Block D (mm. 43-52): Power Cut & Extreme-Register Chasm."""
    rh_bars: list[list[Event]] = []
    lh_bars: list[list[Event]] = []
    ped_bars: list[list[Event]] = []

    # m. 43: Power cut silence
    rh_bars.append([(None, 16, r'^"Power cut"')])
    lh_bars.append([(None, 16, "")])
    ped_bars.append([(None, 16, "")])

    # mm. 44-47: Extreme register chasm — shrill RH (C5-F6), LH tacit (r1), roaring Pedal
    shrill_pattern = [88, 89, 84, 86, 87, 83, 88, 89]
    ped_roots = [36, 42, 43, 36]
    for i in range(4):
        bar_num = 44 + i
        rh: list[Event] = []
        if i % 2 == 0:
            # 8 eighth-note shrill shrieks
            for j in range(8):
                p = shrill_pattern[(i * 3 + j) % len(shrill_pattern)]
                attr = r'''\ff->^"Pos. 4' + 2' + Cymbel (shrill)"''' if (bar_num == 44 and j == 0) else ("->" if j % 3 == 0 else "-.")
                rh.append((p, 2, attr))
        else:
            # Alternating 16th-note shriek bursts + 8ths
            seq = [88, 89, 88, 89, 84, 86, 87, 86, 83, 84, 88, 89]
            durs = [1, 1, 1, 1, 2, 2, 1, 1, 2, 2, 1, 1]
            for p, d in zip(seq, durs):
                rh.append((p, d, "-."))
        lh: list[Event] = [(None, 16, "")]
        p_root = ped_roots[i]
        ped: list[Event] = [
            (p_root, 4, r"\ff->" if bar_num == 44 else "->"),
            (42 if p_root == 36 else 36, 4, "->"),
            (43, 4, "->"),
            (36, 4, "->"),
        ]
        rh_bars.append(rh)
        lh_bars.append(lh)
        ped_bars.append(ped)

    # mm. 48-52: LH crashes back in with jagged off-beat triadic/tritone stabs
    stabs = [
        (48, 52, 55),
        (50, 54, 57),
        (49, 55, 59),
        (50, 56, 59),
    ]
    for i in range(5):
        rh = [(shrill_pattern[(k + i) % len(shrill_pattern)], 2, "->" if k % 3 == 0 else "-.") for k in range(8)]
        s0 = stabs[i % len(stabs)]
        s1 = stabs[(i + 1) % len(stabs)]
        lh = [
            (None, 2, ""),
            (s0, 2, r"\ff->" if i == 0 else "->"),
            (None, 2, ""),
            (s1, 2, "->"),
            (None, 2, ""),
            (s0, 2, "->"),
            (s1, 4, "->"),
        ]
        ped = [(36, 4, "->"), (42, 4, "->"), (43, 4, "->"), (37, 4, "->")]
        rh_bars.append(rh)
        lh_bars.append(lh)
        ped_bars.append(ped)

    return rh_bars, lh_bars, ped_bars


def build_block_e() -> tuple[list[list[Event]], list[list[Event]], list[list[Event]]]:
    """Block E (mm. 53-70): Chorale-Unison Collision & Full-Pelt Finale."""
    rh_bars: list[list[Event]] = []
    lh_bars: list[list[Event]] = []
    ped_bars: list[list[Event]] = []

    # mm. 53-54: Block B chorale chords slammed at Tutti fff
    c_m53 = [
        ((72, 76, 79), (48, 55, 60), 48, 4, r'''\fff->^"Tutti — Full Organ (all couplers)"'''),
        ((71, 74, 79), (47, 53, 59), 43, 4, "->"),
        ((72, 76, 79), (48, 55, 60), 42, 4, "->"),
        ((74, 77, 81), (50, 57, 62), 38, 4, "->"),
    ]
    c_m54 = [
        ((71, 74, 79), (47, 55, 59), 43, 4, "->"),
        ((72, 76, 79), (48, 55, 60), 37, 4, "->"),
        ((69, 72, 76), (45, 52, 57), 46, 4, "->"),
        ((71, 74, 79), (47, 55, 59), 43, 4, "->"),
    ]
    for idx, chs in enumerate((c_m53, c_m54)):
        r_b, l_b, p_b = _chorale_bar(chs)
        if idx == 0:
            l_b[0] = (l_b[0][0], l_b[0][1], r"\fff->")
            p_b[0] = (p_b[0][0], p_b[0][1], r"\fff->")
        rh_bars.append(r_b)
        lh_bars.append(l_b)
        ped_bars.append(p_b)

    # mm. 55-56: Block A triple-octave unison steamroller
    uni_pcs = [0, 11, 7, 0, 6, 0, 11, 7, 0, 6, 0, 2, 4, 6, 7, 11]
    for bar_off in range(2):
        r_b: list[Event] = []
        l_b: list[Event] = []
        p_b: list[Event] = []
        for j in range(8):
            pc = uni_pcs[(bar_off * 8 + j) % len(uni_pcs)]
            rp, lp, pp = _unison_pitches_for_pc(pc)
            attr = "->" if (bar_off * 8 + j) % 5 == 0 else ""
            r_b.append((rp, 2, attr))
            l_b.append((lp, 2, attr))
            p_b.append((pp, 2, attr))
        rh_bars.append(r_b)
        lh_bars.append(l_b)
        ped_bars.append(p_b)

    # mm. 57-58: Sabotaged chorale chords again
    c_m57 = [
        ((72, 76, 81), (48, 52, 57), 45, 4, "->"),
        ((71, 76, 80), (47, 52, 56), 40, 4, "->"),
        ((72, 76, 79), (48, 55, 60), 42, 4, "->"),
        ((71, 74, 79), (47, 53, 59), 43, 4, "->"),
    ]
    c_m58 = [
        ((72, 76, 79), (48, 55, 60), 37, 4, "->"),
        ((74, 77, 81), (50, 57, 62), 46, 4, "->"),
        ((71, 74, 79), (47, 55, 59), 43, 4, "->"),
        ((72, 76, 79), (48, 55, 60), 42, 4, "->"),
    ]
    for chs in (c_m57, c_m58):
        r_b, l_b, p_b = _chorale_bar(chs)
        rh_bars.append(r_b)
        lh_bars.append(l_b)
        ped_bars.append(p_b)

    # mm. 59-60: Triple-octave unison steamroller
    for bar_off in range(2):
        r_b = []
        l_b = []
        p_b = []
        for j in range(8):
            pc = (uni_pcs[(bar_off * 8 + j) % len(uni_pcs)] + 2) % 12
            rp, lp, pp = _unison_pitches_for_pc(pc)
            attr = "->" if j % 4 == 0 else ""
            r_b.append((rp, 2, attr))
            l_b.append((lp, 2, attr))
            p_b.append((pp, 2, attr))
        rh_bars.append(r_b)
        lh_bars.append(l_b)
        ped_bars.append(p_b)

    # mm. 61-67: Triple-octave unison ostinato sprint stepping up every 2 bars
    sprint_shifts = [0, 0, 2, 2, 5, 5, 7]
    sprint_pcs = [0, 2, 4, 6, 7, 9, 11, 7]
    for b_idx, shift in enumerate(sprint_shifts):
        r_b = []
        l_b = []
        p_b = []
        if b_idx < 4:
            for j in range(8):
                pc = (sprint_pcs[j] + shift) % 12
                rp, lp, pp = _unison_pitches_for_pc(pc)
                attr = "->" if j % 4 == 0 else ""
                r_b.append((rp, 2, attr))
                l_b.append((lp, 2, attr))
                p_b.append((pp, 2, attr))
        else:
            # mm. 65-67: 16th-note unison sprint
            for j in range(16):
                pc = (sprint_pcs[j % 8] + shift) % 12
                rp, lp, pp = _unison_pitches_for_pc(pc)
                attr = "->" if j % 4 == 0 else ""
                r_b.append((rp, 1, attr))
                l_b.append((lp, 1, attr))
                p_b.append((pp, 1, attr))
        rh_bars.append(r_b)
        lh_bars.append(l_b)
        ped_bars.append(p_b)

    # mm. 68-69: Hammer alternating C-major and C-F#-A-C chords over G2 -> C2 pedal
    c_maj_rh = (72, 76, 79, 84)
    c_trit_rh = (72, 78, 81, 84)
    c_maj_lh = (48, 52, 55, 60)
    c_trit_lh = (48, 54, 57, 60)
    for _ in range(2):
        rh_bars.append([(c_maj_rh, 4, "->"), (c_trit_rh, 4, "->"), (c_maj_rh, 4, "->"), (c_trit_rh, 4, "->")])
        lh_bars.append([(c_maj_lh, 4, "->"), (c_trit_lh, 4, "->"), (c_maj_lh, 4, "->"), (c_trit_lh, 4, "->")])
        ped_bars.append([(43, 4, "->"), (36, 4, "->"), (43, 4, "->"), (36, 4, "->")])

    # m. 70: Three spaced hammered tonic C unison strikes ending abruptly
    rh_bars.append([(72, 2, "->"), (None, 2, ""), (72, 2, "->"), (None, 2, ""), (72, 4, "->"), (None, 4, "")])
    lh_bars.append([(60, 2, "->"), (None, 2, ""), (60, 2, "->"), (None, 2, ""), (60, 4, "->"), (None, 4, "")])
    ped_bars.append([(36, 2, "->"), (None, 2, ""), (36, 2, "->"), (None, 2, ""), (36, 4, "->"), (None, 4, "")])

    return rh_bars, lh_bars, ped_bars


def _flatten_pitches(pitches: int | tuple[int, ...] | list[int] | None) -> list[int]:
    if pitches is None:
        return []
    if isinstance(pitches, (tuple, list)):
        return [int(p) for p in pitches]
    return [int(pitches)]


def _timeline_events(bars: list[list[Event]]) -> list[tuple[int, list[int], int]]:
    """Flatten bars into (start_16, pitch_list, dur_16)."""
    out: list[tuple[int, list[int], int]] = []
    t = 0
    for bar in bars:
        for pitches, dur, _ in bar:
            out.append((t, _flatten_pitches(pitches), dur))
            t += dur
    return out


def verify_invariants(
    rh_bars: list[list[Event]],
    lh_bars: list[list[Event]],
    ped_bars: list[list[Event]],
    canon_subject: list[tuple[int, int, str]],
) -> dict[str, int | float]:
    """Verify measure counts, bar durations, ranges, unisons, canon, power cut, and chasm."""
    assert len(rh_bars) == 70, f"Expected 70 RH bars, got {len(rh_bars)}"
    assert len(lh_bars) == 70, f"Expected 70 LH bars, got {len(lh_bars)}"
    assert len(ped_bars) == 70, f"Expected 70 Pedal bars, got {len(ped_bars)}"

    total_notes = 0
    min_midi = 127
    max_midi = 0

    for staff_name, bars in (("rh", rh_bars), ("lh", lh_bars), ("pedal", ped_bars)):
        low, high, max_chord = STAFF_BOUNDS[staff_name]
        for b_idx, bar in enumerate(bars):
            dur_sum = sum(ev[1] for ev in bar)
            assert dur_sum == 16, f"{staff_name} bar {b_idx + 1} sums to {dur_sum} (expected 16)"
            for pitches, dur_16, _ in bar:
                assert dur_16 in DURATION_LABELS, f"Invalid duration {dur_16}"
                pts = _flatten_pitches(pitches)
                if pts:
                    total_notes += len(pts)
                    assert len(pts) <= max_chord, f"{staff_name} bar {b_idx + 1} chord too big: {pts}"
                    assert max(pts) - min(pts) <= 12, f"{staff_name} bar {b_idx + 1} span > 12: {pts}"
                    for p in pts:
                        assert low <= p <= high, f"{staff_name} bar {b_idx + 1} pitch {p} outside [{low}, {high}]"
                        min_midi = min(min_midi, p)
                        max_midi = max(max_midi, p)

    # Block A triple-octave unison verification (mm. 1-13 -> indices 0..12)
    for b_idx in range(13):
        r_tl = _timeline_events([rh_bars[b_idx]])
        l_tl = _timeline_events([lh_bars[b_idx]])
        p_tl = _timeline_events([ped_bars[b_idx]])
        assert len(r_tl) == len(l_tl) == len(p_tl), f"Block A bar {b_idx + 1} onset count mismatch"
        for (rt, rp, rd), (lt, lp, ld), (pt, pp, pd) in zip(r_tl, l_tl, p_tl):
            assert rt == lt == pt and rd == ld == pd, f"Block A bar {b_idx + 1} timing mismatch"
            assert len(rp) == 1 and len(lp) == 1 and len(pp) == 1
            assert (rp[0] % 12) == (lp[0] % 12) == (pp[0] % 12), (
                f"Block A bar {b_idx + 1} pitch-class mismatch: {rp[0]} vs {lp[0]} vs {pp[0]}"
            )

    # Block C strict 3-voice canon verification (mm. 27-42 -> indices 26..41)
    r_c = {(t, d): pts for t, pts, d in _timeline_events(rh_bars[26:42]) if pts}
    l_c = {(t, d): pts for t, pts, d in _timeline_events(lh_bars[26:42]) if pts}
    p_c = {(t, d): pts for t, pts, d in _timeline_events(ped_bars[26:42]) if pts}
    cursor = 0
    for pc, dur, _ in canon_subject:
        assert (cursor, dur) in r_c and r_c[(cursor, dur)][0] % 12 == pc, f"Canon RH mismatch at {cursor}"
        assert (cursor + 4, dur) in l_c and l_c[(cursor + 4, dur)][0] % 12 == pc, f"Canon LH mismatch at {cursor + 4}"
        assert (cursor + 8, dur) in p_c and p_c[(cursor + 8, dur)][0] % 12 == pc, f"Canon Ped mismatch at {cursor + 8}"
        cursor += dur

    # Power cut silence (m. 43 -> index 42)
    for staff_name, bars in (("rh", rh_bars), ("lh", lh_bars), ("pedal", ped_bars)):
        bar = bars[42]
        assert len(bar) == 1 and bar[0][0] is None and bar[0][1] == 16, (
            f"Bar 43 ({staff_name}) must be complete silence r1"
        )

    # LH tacit chasm (mm. 44-47 -> indices 43..46)
    for b_idx in range(43, 47):
        assert len(lh_bars[b_idx]) == 1 and lh_bars[b_idx][0][0] is None and lh_bars[b_idx][0][1] == 16, (
            f"Bar {b_idx + 1} LH must be tacit during register chasm"
        )
        assert any(ev[0] is not None for ev in rh_bars[b_idx])
        assert any(ev[0] is not None for ev in ped_bars[b_idx])

    # Exact duration from section tempos:
    # Block A: 14 @ 152, Block B: 12 @ 112, Block C: 16 @ 152, Block D: 10 @ 152, Block E: 18 @ 164
    est_sec = (
        14 * 4 * (60.0 / 152.0)
        + 12 * 4 * (60.0 / 112.0)
        + 16 * 4 * (60.0 / 152.0)
        + 10 * 4 * (60.0 / 152.0)
        + 18 * 4 * (60.0 / 164.0)
    )
    return {
        "bars": 70,
        "total_notes": total_notes,
        "min_midi": min_midi,
        "max_midi": max_midi,
        "est_duration_sec": round(est_sec, 2),
    }


def generate_score() -> Path:
    """Assemble and write the complete LilyPond score for Hard Toccata."""
    canon_subject = build_canon_subject()
    a_rh, a_lh, a_ped = build_block_a()
    b_rh, b_lh, b_ped = build_block_b()
    c_rh, c_lh, c_ped = build_block_c(canon_subject)
    d_rh, d_lh, d_ped = build_block_d()
    e_rh, e_lh, e_ped = build_block_e()

    rh_bars = a_rh + b_rh + c_rh + d_rh + e_rh
    lh_bars = a_lh + b_lh + c_lh + d_lh + e_lh
    ped_bars = a_ped + b_ped + c_ped + d_ped + e_ped

    stats = verify_invariants(rh_bars, lh_bars, ped_bars, canon_subject)

    tempo_changes = {
        1: r'\tempo "Fierce, mechanical (full pelt)" 4 = 152',
        15: r'\tempo "Stiff, deadpan" 4 = 112',
        27: r'\tempo "Fierce, relentless" 4 = 152',
        43: r'\tempo "Manic, brittle" 4 = 152',
        53: r'\tempo "Full pelt, brutal" 4 = 164',
    }
    flat_bars = {18, 25, 37, 38, 44, 45, 47, 54, 58}

    rh_ly = _format_bars(rh_bars, tempo_changes=tempo_changes, prefer_flats_bars=flat_bars)
    lh_ly = _format_bars(lh_bars, prefer_flats_bars=flat_bars)
    ped_ly = _format_bars(ped_bars, prefer_flats_bars=flat_bars)

    header = render_header(
        title="Hard Toccata",
        subtitle="Short Toccata for Solo Pipe Organ (after Gerald Barry)",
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
