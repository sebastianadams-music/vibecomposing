"""Deterministic orchestral state-machine generator for Piece 007:
L'Escalier du Diable (Orchestral).

Implements the 4-macro-cycle orchestral adaptation of Ligeti's Etude No. 13:
- Base pulse: eighth note = 260 BPM (with 6.0s 4/4 Bell Reset dilation bars at 4 = 40).
- 22 staves across 3 orchestral groups (14 melodic GM instruments + DrumStaff = 15 MIDI channels).
- Group A (Transient Motor): Piccolo, 2 Flutes, 2 Oboes, 2 Clarinets in Bb, Xylophone, Marimba, Harp, Strings (Pizz.).
- Group B (Shepard Continuum): 2 Bassoons, Contrabassoon, 4 Horns in F, Violins I & II, Violas, Violoncellos, Contrabasses (Arco, senza vibrato).
- Group C (Resonant Bells): 3 Trombones, Tuba, Timpani, Tubular Bells, Tam-tam.
"""

from __future__ import annotations

import json
from dataclasses import dataclass
from pathlib import Path

from vibe_lib.lily import (
    UNLICENSE_COPYRIGHT,
    render_drum_staff,
    render_header,
    render_score,
    render_staff,
    render_staff_group,
    write_lilypond,
)
from vibe_lib.pitch import midi_to_ly

STREAM1_PCS: tuple[int, ...] = (1, 3, 6, 8, 10)               # {C#, D#, F#, G#, A#}
STREAM2_DIATONIC_PCS: tuple[int, ...] = (0, 2, 4, 5, 7, 9, 11) # {C, D, E, F, G, A, B}
CHROMATIC_PCS: tuple[int, ...] = tuple(range(12))

POLYCHORD_C_SHARP_PC = (1, 6, 8)     # {C#, F#, G#}
POLYCHORD_C_MAJ7_PC = (0, 4, 7, 11)  # {C, E, G, B}
POLYCHORD_ALL_PCS = set(POLYCHORD_C_SHARP_PC) | set(POLYCHORD_C_MAJ7_PC)

WHOLE_BAR_RESTS: dict[str, str] = {
    "7/8": "r2..",
    "9/8": "r2. r4.",
    "5/8": "r2 r8",
    "4/8": "r2",
    "3/8": "r4.",
    "2/8": "r4",
    "4/4": "R1",
}


@dataclass(frozen=True)
class MeasureSpec:
    """One bar in the 4-cycle state machine."""

    bar_num: int
    cycle: int
    stage: str           # "LOOP" | "COMPRESS" | "INTERRUPT" | "TERMINATE" | "END_REST"
    comp_step: int | None
    cells: tuple[int, ...]
    num_eighths: int
    time_sig: str
    tempo_mark: str | None = None
    bar_text: str | None = None


@dataclass(frozen=True)
class StaffSpec:
    """Instrument configuration for one orchestral staff."""

    key: str
    name: str
    short_name: str
    midi_instrument: str
    clef: str
    group: str            # "A" | "B" | "C"
    stream: int           # 1 (pentatonic WW/mallet), 2 (diatonic/chrom strings/harp), 0 (Group B/C)
    low: int              # concert playable low
    high: int             # concert playable high
    written_shift: int = 0
    transposition: str | None = None
    prefer_flats: bool = False
    is_drum: bool = False


STAVES: tuple[StaffSpec, ...] = (
    StaffSpec("picc", "Piccolo", "Picc.", "flute", "treble", "A", 1, 74, 108),
    StaffSpec("fl", "Flutes 1-2", "Fl. 1-2", "flute", "treble", "A", 1, 60, 96),
    StaffSpec("ob", "Oboes 1-2", "Ob. 1-2", "oboe", "treble", "A", 1, 58, 88),
    StaffSpec("cl", "Clarinets in Bb 1-2", "Cl. (Bb)", "clarinet", "treble", "A", 1, 50, 89, written_shift=2, transposition="bes"),
    StaffSpec("bsn", "Bassoons 1-2", "Bsn. 1-2", "bassoon", "bass", "B", 0, 34, 67, prefer_flats=True),
    StaffSpec("cbsn", "Contrabassoon", "Cbsn.", "bassoon", "bass", "B", 0, 24, 53, prefer_flats=True),
    StaffSpec("hn12", "Horns in F 1-2", "Hn. 1-2", "french horn", "treble", "B", 0, 41, 77, written_shift=7, transposition="f"),
    StaffSpec("hn34", "Horns in F 3-4", "Hn. 3-4", "french horn", "treble", "B", 0, 41, 69, written_shift=7, transposition="f"),
    StaffSpec("tbn", "Trombones 1-3", "Tbn. 1-3", "trombone", "bass", "C", 0, 40, 70, prefer_flats=True),
    StaffSpec("tba", "Tuba", "Tba.", "tuba", "bass", "C", 0, 24, 55, prefer_flats=True),
    StaffSpec("timp", "Timpani", "Timp.", "timpani", "bass", "C", 0, 36, 55, prefer_flats=True),
    StaffSpec("xyl", "Xylophone", "Xyl.", "xylophone", "treble", "A", 1, 65, 108),
    StaffSpec("mar", "Marimba", "Mar.", "marimba", "treble", "A", 1, 36, 84),
    StaffSpec("bells", "Tubular Bells", "Tub. B.", "tubular bells", "treble", "C", 0, 60, 84),
    StaffSpec("tamtam", "Tam-tam", "T-tam", "reverse cymbal", "percussion", "C", 0, 0, 0, is_drum=True),
    StaffSpec("harp", "Harp", "Hp.", "orchestral harp", "treble", "A", 2, 36, 96),
    StaffSpec("str_pizz", "Strings (Pizz.)", "Str. Pizz.", "pizzicato strings", "treble", "A", 2, 48, 96),
    StaffSpec("vln1", "Violins I (Arco)", "Vln. I", "string ensemble 1", "treble", "B", 0, 55, 108),
    StaffSpec("vln2", "Violins II (Arco)", "Vln. II", "string ensemble 1", "treble", "B", 0, 55, 96),
    StaffSpec("vla", "Violas (Arco)", "Vla.", "string ensemble 1", "alto", "B", 0, 48, 84),
    StaffSpec("vc", "Violoncellos (Arco)", "Vc.", "string ensemble 1", "bass", "B", 0, 36, 72),
    StaffSpec("cb", "Contrabasses (Arco)", "Cb.", "string ensemble 1", "bass", "B", 0, 24, 55),
)


def build_measure_schedule() -> list[MeasureSpec]:
    """Build the exact 96-bar schedule across Cycles 1..4."""
    schedule: list[MeasureSpec] = []
    bar = 1

    cycle_specs = [
        # (cycle_num, stage1_bars, compress_counts (steps 1..6), has_interrupt, start_dyn)
        (1, 16, (2, 2, 2, 2, 2, 1), True, "pp"),
        (2, 12, (2, 2, 2, 1, 1, 1), True, "mp"),
        (3, 8,  (2, 1, 1, 1, 1, 1), True, "mf"),
        (4, 6,  (2, 1, 1, 1, 1, 1), False, "f"),
    ]
    step_defs = [
        (1, (2, 2, 2, 3), "9/8"),
        (2, (2, 2, 3), "7/8"),
        (3, (2, 3), "5/8"),
        (4, (2, 2), "4/8"),
        (5, (3,), "3/8"),
        (6, (2,), "2/8"),
    ]

    for cyc, s1_bars, comp_counts, has_interrupt, _ in cycle_specs:
        # Stage 1: Alternating [2+2+3] (7/8) and [2+2+2+3] (9/8)
        for idx in range(s1_bars):
            cells = (2, 2, 3) if idx % 2 == 0 else (2, 2, 2, 3)
            ts = "7/8" if idx % 2 == 0 else "9/8"
            tempo = None
            text = None
            if idx == 0:
                if cyc == 1:
                    tempo = '\\tempo "Presto meccanico" 8 = 260'
                else:
                    tempo = '\\tempo "Tempo I" 8 = 260'
                text = f"Cycle {cyc}: Additive Loop"
            schedule.append(MeasureSpec(bar, cyc, "LOOP", None, cells, sum(cells), ts, tempo, text))
            bar += 1

        # Stage 2: Exponential Compression Steps 1..6 + Step 7 (12 pulses of [1] = 3 bars of 4/8)
        for (step_num, cells, ts), count in zip(step_defs, comp_counts):
            for k in range(count):
                text = f"Cycle {cyc}: Compression" if (step_num == 1 and k == 0) else None
                schedule.append(MeasureSpec(bar, cyc, "COMPRESS", step_num, cells, sum(cells), ts, None, text))
                bar += 1

        for k in range(3):
            text = "[1] x 12" if k == 0 else None
            schedule.append(MeasureSpec(bar, cyc, "COMPRESS", 7, (1, 1, 1, 1), 4, "4/8", None, text))
            bar += 1

        if has_interrupt:
            # Stage 3: Hard cut to Group C 4/4 Bell Reset (6.0 seconds at 4 = 40)
            schedule.append(
                MeasureSpec(
                    bar_num=bar,
                    cycle=cyc,
                    stage="INTERRUPT",
                    comp_step=None,
                    cells=(8,),
                    num_eighths=8,
                    time_sig="4/4",
                    tempo_mark='\\tempo "Laissez vibrer (ca. 6s)" 4 = 40',
                    bar_text="Bell Reset",
                )
            )
            bar += 1
        else:
            # Cycle 4 Terminate: 16 eighth-note pulses of [1] at fffff (4 bars of 4/8) + dry cutoff bar
            for k in range(4):
                text = "TERMINATE (fffff)" if k == 0 else None
                schedule.append(MeasureSpec(bar, cyc, "TERMINATE", 7, (1, 1, 1, 1), 4, "4/8", None, text))
                bar += 1
            schedule.append(MeasureSpec(bar, cyc, "END_REST", None, (2,), 2, "2/8", None, None))
            bar += 1

    return schedule


def nearest_in_pcs(target: int, pcs: tuple[int, ...], low: int, high: int) -> int:
    """Return the MIDI pitch in [low, high] with pitch class in `pcs` closest to `target`."""
    best: int | None = None
    best_dist = 10_000
    for midi in range(low, high + 1):
        if (midi % 12) in pcs:
            d = abs(midi - target)
            if d < best_dist or (d == best_dist and (best is None or midi > best)):
                best = midi
                best_dist = d
    if best is None:
        # Fallback within [low, high] if range < 1 octave and misses pcs
        return max(low, min(high, target))
    return best


def _ly_chord_or_note(pitches: list[int], dur: str, prefer_flats: bool = False) -> str:
    """Format a single pitch or chord in LilyPond syntax."""
    uniq = sorted(set(pitches))
    if len(uniq) == 1:
        return f"{midi_to_ly(uniq[0], prefer_flats=prefer_flats)}{dur}"
    inner = " ".join(midi_to_ly(p, prefer_flats=prefer_flats) for p in uniq)
    return f"<{inner}>{dur}"


def _format_sustained_bar(
    pitch: int | list[int],
    time_sig: str,
    prefer_flats: bool = False,
    first_suffix: str = "",
    second_suffix: str = "",
) -> str:
    """Format one whole-bar sustained pitch/chord matching exact time signature duration."""
    pitches = [pitch] if isinstance(pitch, int) else pitch
    if time_sig == "9/8":
        t1 = _ly_chord_or_note(pitches, "2.", prefer_flats) + first_suffix + "~"
        t2 = _ly_chord_or_note(pitches, "4.", prefer_flats) + second_suffix
        return f"{t1} {t2}"
    if time_sig == "5/8":
        t1 = _ly_chord_or_note(pitches, "2", prefer_flats) + first_suffix + "~"
        t2 = _ly_chord_or_note(pitches, "8", prefer_flats) + second_suffix
        return f"{t1} {t2}"
    dur_map = {"7/8": "2..", "4/8": "2", "3/8": "4.", "2/8": "4", "4/4": "1"}
    return _ly_chord_or_note(pitches, dur_map[time_sig], prefer_flats) + first_suffix + second_suffix


def _is_extreme_expansion(m: MeasureSpec) -> bool:
    return m.stage == "COMPRESS" and (m.comp_step or 0) >= 4


def _stream2_pcs_for_measure(m: MeasureSpec) -> tuple[int, ...]:
    """Diatonic {C,D,E,F,G,A,B} in Stage 1 of Cycles 1-2; mutating to chromatic in Phases 3-4 & Cycles 3-4."""
    if m.cycle in (1, 2) and (m.stage == "LOOP" or (m.stage == "COMPRESS" and (m.comp_step or 0) <= 3)):
        return STREAM2_DIATONIC_PCS
    return CHROMATIC_PCS


def _cycle_band(m: MeasureSpec, staff: StaffSpec) -> tuple[int, int]:
    """Return active concert pitch bounds (low, high) for `staff` in measure `m`."""
    if m.stage == "TERMINATE":
        # Extreme C1 (24) and C8 (108)
        if staff.low <= 36 and staff.high < 84:
            return (24, 36)
        if staff.high >= 96:
            return (96, 108)
        return (max(staff.low, 84), staff.high) if staff.high >= 84 else (staff.low, min(staff.high, 48))

    if _is_extreme_expansion(m):
        # Leave 49..83 (C#3..B5, strictly enclosing C3..C5) completely empty!
        if staff.high >= 84 and staff.low >= 48:
            # High register: C6..C8 (84..108)
            lo = max(84, staff.low)
            hi = min(108, staff.high)
            if staff.key == "harp":
                lo, hi = 84, 96
            return (lo, hi)
        # Low register: C1..C3 (24..48)
        lo = max(24, staff.low)
        hi = min(48, staff.high)
        return (lo, hi)

    if m.cycle == 1:
        raw_lo, raw_hi = 48, 72  # C3..C5
    elif m.cycle == 2:
        raw_lo, raw_hi = 43, 79  # G2..G5
    elif m.cycle == 3:
        # Extreme register split: C2..F2 (36..41) & D6..A6 (86..93)
        if staff.high >= 86 and staff.low >= 48:
            raw_lo, raw_hi = 86, 93
        else:
            raw_lo, raw_hi = 36, 41
    else:
        raw_lo, raw_hi = 48, 96

    lo = max(staff.low, raw_lo)
    hi = min(staff.high, raw_hi)
    if lo <= hi:
        return (lo, hi)
    # Instrument playable range does not intersect cycle band (e.g. Piccolo in C3-C5): shift by octaves
    if staff.low > raw_hi:
        return (staff.low, min(staff.high, staff.low + 12))
    return (max(staff.low, staff.high - 12), staff.high)


def _stage2_dynamic(comp_step: int) -> str:
    return {1: "mp", 2: "mf", 3: "f", 4: "ff", 5: "fff", 6: "fff", 7: "ffff"}[comp_step]


def _cycle_stage1_dynamic(cycle: int) -> str:
    return {1: "pp", 2: "mp", 3: "mf", 4: "f"}[cycle]


def generate_score_data() -> tuple[
    list[MeasureSpec],
    dict[str, list[str]],
    dict[str, list[dict[str, object]]],
]:
    """Generate LilyPond bar strings and structured pitch/event audit data for all 22 staves."""
    schedule = build_measure_schedule()
    bar_strings: dict[str, list[str]] = {s.key: [] for s in STAVES}
    audit_events: dict[str, list[dict[str, object]]] = {s.key: [] for s in STAVES}

    last_dyn: dict[str, str | None] = {s.key: None for s in STAVES}
    shepard_phase = {"vln1": 0.25, "vln2": 0.50, "vla": 0.75, "vc": 0.00, "hn12": 0.45, "hn34": 0.15, "bsn": 0.05, "cbsn": 0.00, "cb": 0.08}
    shepard_hairpin_open: dict[str, bool] = {s.key: False for s in STAVES if s.group == "B"}
    shepard_fadeout_bar: dict[str, int] = {s.key: 0 for s in STAVES if s.group == "B"}
    shepard_muted: dict[str, bool] = {s.key: False for s in STAVES if s.group == "B"}

    global_pulse = 0
    cluster_center = 60  # C4

    for m in schedule:
        if m.bar_num > 1 and m.cycle != schedule[m.bar_num - 2].cycle:
            cluster_center = {1: 60, 2: 55, 3: 62, 4: 64}[m.cycle]

        # Build accent positions inside this bar
        accent_indices: set[int] = set()
        cell_start_steps: dict[int, int] = {}
        cursor = 0
        for c_len in m.cells:
            accent_indices.add(cursor)
            cell_start_steps[cursor] = 1 if c_len == 2 else (2 if c_len == 3 else 1)
            cursor += c_len

        # 1. Handle Stage 3 (INTERRUPT - Bell Reset) and Cycle 4 END_REST
        if m.stage == "INTERRUPT":
            for s in STAVES:
                tempo_pref = (m.tempo_mark + " ") if (s.key == "picc" and m.tempo_mark) else ""
                prefix = tempo_pref + (f"\\time {m.time_sig} " if (m.bar_num == 1 or m.time_sig != schedule[m.bar_num - 2].time_sig) else "")
                if s.group in ("A", "B"):
                    if s.group == "B" and shepard_hairpin_open[s.key]:
                        shepard_hairpin_open[s.key] = False
                    last_dyn[s.key] = None
                    bar_strings[s.key].append(f"{prefix}R1\\fermata")
                    audit_events[s.key].append({"bar": m.bar_num, "stage": m.stage, "pitches": [], "accented": False})
                else:
                    # Group C polychord: {C#, F#, G#} + {C, E, G, B}
                    if s.is_drum:
                        bar_strings[s.key].append(f"{prefix}cymc1\\ff\\laissezVibrer\\fermata")
                        audit_events[s.key].append({"bar": m.bar_num, "stage": m.stage, "pitches": [0], "accented": True})
                    elif s.key == "tbn":
                        chord = [49, 52, 55]  # C#3, E3, G3
                        tok = _format_sustained_bar(chord, "4/4", s.prefer_flats, "\\ff\\>\\laissezVibrer", "")
                        tok_decay = _ly_chord_or_note(chord, "2", s.prefer_flats) + "\\mp\\fermata"
                        bar_strings[s.key].append(f"{prefix}{_ly_chord_or_note(chord, '2', s.prefer_flats)}\\ff\\>\\laissezVibrer~ {tok_decay}")
                        audit_events[s.key].append({"bar": m.bar_num, "stage": m.stage, "pitches": chord, "accented": True})
                    elif s.key == "tba":
                        p = [36, 42]  # C2, F#2
                        bar_strings[s.key].append(f"{prefix}{_ly_chord_or_note(p, '2', s.prefer_flats)}\\ff\\>\\laissezVibrer~ {_ly_chord_or_note(p, '2', s.prefer_flats)}\\mp\\fermata")
                        audit_events[s.key].append({"bar": m.bar_num, "stage": m.stage, "pitches": p, "accented": True})
                    elif s.key == "timp":
                        p = [43, 49]  # G2, C#3
                        bar_strings[s.key].append(f"{prefix}{_ly_chord_or_note(p, '2', s.prefer_flats)}\\ff\\>\\laissezVibrer~ {_ly_chord_or_note(p, '2', s.prefer_flats)}\\mp\\fermata")
                        audit_events[s.key].append({"bar": m.bar_num, "stage": m.stage, "pitches": p, "accented": True})
                    elif s.key == "bells":
                        chord = [61, 66, 68, 72, 76, 79, 83]  # full 7-pc polychord!
                        bar_strings[s.key].append(f"{prefix}{_ly_chord_or_note(chord, '2', s.prefer_flats)}\\ff\\>\\laissezVibrer~ {_ly_chord_or_note(chord, '2', s.prefer_flats)}\\mp\\fermata")
                        audit_events[s.key].append({"bar": m.bar_num, "stage": m.stage, "pitches": chord, "accented": True})
            global_pulse += m.num_eighths
            continue

        if m.stage == "END_REST":
            for s in STAVES:
                prefix = f"\\time {m.time_sig} " if m.time_sig != schedule[m.bar_num - 2].time_sig else ""
                bar_strings[s.key].append(f'{prefix}r4 \\bar "||"')
            continue

        # 2. Active Stage: LOOP, COMPRESS, or TERMINATE
        prev_ts = schedule[m.bar_num - 2].time_sig if m.bar_num > 1 else None
        ts_prefix = f"\\time {m.time_sig} " if m.time_sig != prev_ts else ""

        # Prepare per-pulse tokens for Group A + (in TERMINATE) Group C
        pulse_tokens: dict[str, list[str]] = {s.key: [] for s in STAVES if s.group in ("A", "C") or m.stage == "TERMINATE"}

        for p_idx in range(m.num_eighths):
            if p_idx in cell_start_steps:
                cluster_center = 54 + ((cluster_center - 54 + cell_start_steps[p_idx]) % 24)

            is_accent = p_idx in accent_indices
            hocket_grp = (global_pulse // 2) % 2  # 0 = WW+Mar, 1 = Pizz+Harp

            if m.stage == "LOOP":
                target_dyn = "sfz" if is_accent else _cycle_stage1_dynamic(m.cycle)
            elif m.stage == "COMPRESS":
                target_dyn = _stage2_dynamic(m.comp_step or 1)
            else:  # TERMINATE
                target_dyn = "fffff"

            is_last_terminate_pulse = (
                m.stage == "TERMINATE"
                and m.bar_num == schedule[-2].bar_num
                and p_idx == m.num_eighths - 1
            )

            for s_idx, s in enumerate(STAVES):
                if s.group == "B" and m.stage != "TERMINATE":
                    continue

                if m.stage == "TERMINATE":
                    # All 22 staves slam at maximum extremes C1 (24) & C8 (108) at fffff
                    if s.is_drum:
                        pitch = 0
                        tok = "cymc8"
                    else:
                        if s.key in ("cbsn", "tba", "cb"):
                            concert = 24  # C1
                        elif s.key in ("picc", "xyl", "vln1"):
                            concert = 108  # C8
                        elif s.high >= 84 and s.low >= 48:
                            concert = nearest_in_pcs(108, (0,), max(84, s.low), s.high)
                        else:
                            concert = nearest_in_pcs(24, (0,), s.low, min(48, s.high))
                        tok = midi_to_ly(concert + s.written_shift, prefer_flats=s.prefer_flats) + "8"
                        pitch = concert

                    tok += "-." if is_last_terminate_pulse else "->"
                    if last_dyn[s.key] != "fffff":
                        tok += "\\fffff"
                        last_dyn[s.key] = "fffff"
                    if is_last_terminate_pulse and s.key == "picc":
                        tok += '^"secco"'
                    pulse_tokens[s.key].append(tok)
                    audit_events[s.key].append({"bar": m.bar_num, "stage": m.stage, "pitches": [pitch], "accented": True})
                    continue

                # Group C is silent during Stages 1 & 2
                if s.group == "C":
                    continue

                # Group A (Stages 1 & 2): Accent doubling vs 2-pulse hocket
                should_play = False
                if is_accent:
                    # Accented eighth notes: Xylophone + Bartok pizz ALWAYS double; WW/Mar/Harp reinforce
                    should_play = True
                else:
                    if hocket_grp == 0 and s.stream == 1:
                        should_play = True
                    elif hocket_grp == 1 and s.stream == 2:
                        should_play = True

                if not should_play:
                    pulse_tokens[s.key].append("r8")
                    continue

                lo, hi = _cycle_band(m, s)
                pcs = STREAM1_PCS if s.stream == 1 else _stream2_pcs_for_measure(m)
                raw_target = cluster_center + ((s_idx % 5) - 2) * 3 + (p_idx % 3)
                # Fold raw_target near [lo, hi]
                while raw_target < lo:
                    raw_target += 12
                while raw_target > hi:
                    raw_target -= 12
                concert = nearest_in_pcs(raw_target, pcs, lo, hi)
                written = concert + s.written_shift
                tok = midi_to_ly(written, prefer_flats=s.prefer_flats) + "8"

                if is_accent:
                    if s.key == "str_pizz":
                        tok += "\\snappizzicato"
                    else:
                        tok += "->"
                    if m.stage == "LOOP":
                        if last_dyn[s.key] != "sfz":
                            tok += "\\sfz"
                            last_dyn[s.key] = "sfz"
                    else:
                        if last_dyn[s.key] != target_dyn:
                            tok += f"\\{target_dyn}"
                            last_dyn[s.key] = target_dyn
                else:
                    if last_dyn[s.key] != target_dyn:
                        tok += f"\\{target_dyn}"
                        last_dyn[s.key] = target_dyn

                pulse_tokens[s.key].append(tok)
                audit_events[s.key].append(
                    {
                        "bar": m.bar_num,
                        "stage": m.stage,
                        "comp_step": m.comp_step,
                        "stream": s.stream,
                        "pitches": [concert],
                        "accented": is_accent,
                        "hocket_grp": hocket_grp,
                    }
                )

            global_pulse += 1

        # Emit Group A and Group C bars
        for s in STAVES:
            if s.group == "B" and m.stage != "TERMINATE":
                continue
            tempo_pref = (m.tempo_mark + " ") if (s.key == "picc" and m.tempo_mark) else ""
            text_mark = ""
            if s.key == "picc" and m.bar_text and m.stage != "TERMINATE":
                pass  # Keep clean layout
            if s.group == "C" and m.stage != "TERMINATE":
                bar_strings[s.key].append(f"{ts_prefix}{WHOLE_BAR_RESTS[m.time_sig]}")
                audit_events[s.key].append({"bar": m.bar_num, "stage": m.stage, "pitches": [], "accented": False})
            else:
                joined = " ".join(pulse_tokens[s.key])
                if s.key == "picc" and m.bar_text:
                    # Attach section label to first token cleanly
                    first, *rest = pulse_tokens[s.key]
                    first += f'^"{m.bar_text}"'
                    joined = " ".join([first, *rest])
                bar_strings[s.key].append(f"{tempo_pref}{ts_prefix}{joined}")

        # 3. Emit Group B (Shepard Continuum) for Stages 1 & 2
        if m.stage != "TERMINATE":
            for s in STAVES:
                if s.group != "B":
                    continue
                lo, hi = _cycle_band(m, s)
                if _is_extreme_expansion(m):
                    # During Steps 4-7, lock into extreme register (leaving 49..83 empty) with Stage 2 dynamic
                    if shepard_hairpin_open[s.key]:
                        shepard_hairpin_open[s.key] = False
                    target_dyn = _stage2_dynamic(m.comp_step or 4)
                    # Whole-tone / chromatic rising motion inside extreme [lo, hi]
                    span = hi - lo
                    concert = lo if span <= 0 else lo + ((round(shepard_phase[s.key] * span) + m.bar_num) % (span + 1))
                    shepard_phase[s.key] = (shepard_phase[s.key] + 0.06) % 1.0
                    suf = f"\\{target_dyn}" if last_dyn[s.key] != target_dyn else ""
                    if suf:
                        last_dyn[s.key] = target_dyn
                    bar_strings[s.key].append(
                        f"{ts_prefix}{_format_sustained_bar(concert + s.written_shift, m.time_sig, s.prefer_flats, suf)}"
                    )
                    audit_events[s.key].append(
                        {"bar": m.bar_num, "stage": m.stage, "comp_step": m.comp_step, "pitches": [concert], "accented": False}
                    )
                    continue

                # Shepard-Tone Ceiling & Floor Reset Rules (Stages 1 & 2 Steps 1-3)
                if shepard_muted[s.key]:
                    # Reset to bottom 15% (Floor Rule) and enter at pppp with crescendo
                    shepard_muted[s.key] = False
                    shepard_phase[s.key] = 0.03
                    concert = s.low + round(shepard_phase[s.key] * (s.high - s.low))
                    suf = "\\pppp\\<"
                    shepard_hairpin_open[s.key] = True
                    last_dyn[s.key] = "pppp"
                    bar_strings[s.key].append(
                        f"{ts_prefix}{_format_sustained_bar(concert + s.written_shift, m.time_sig, s.prefer_flats, suf)}"
                    )
                    audit_events[s.key].append(
                        {"bar": m.bar_num, "stage": m.stage, "comp_step": m.comp_step, "pitches": [concert], "accented": False}
                    )
                    continue

                # Advance phase upward (whole-tone/chromatic Shepard step)
                phase = shepard_phase[s.key]
                concert = s.low + round(phase * (s.high - s.low))
                # Clamp softly toward cycle band in Stage 1 Cycles 1-2 if within playable range
                if m.cycle == 3:
                    concert = lo + (concert - lo) % max(1, hi - lo + 1)

                suf1 = ""
                if phase >= 0.85:
                    # Ceiling Rule: linear dim mf -> pppp al niente over 2 bars, then mute
                    if shepard_fadeout_bar[s.key] == 0:
                        suf1 = "\\mf\\>"
                        shepard_hairpin_open[s.key] = True
                        shepard_fadeout_bar[s.key] = 1
                        last_dyn[s.key] = "mf"
                        shepard_phase[s.key] = min(0.98, phase + 0.05)
                    else:
                        suf1 = '\\pppp^"al niente"'
                        shepard_hairpin_open[s.key] = False
                        shepard_fadeout_bar[s.key] = 0
                        shepard_muted[s.key] = True
                        last_dyn[s.key] = "pppp"
                elif phase < 0.15:
                    # Floor Rule: pppp -> mf over 2 bars
                    if not shepard_hairpin_open[s.key]:
                        suf1 = "\\pppp\\<"
                        shepard_hairpin_open[s.key] = True
                        last_dyn[s.key] = "pppp"
                    shepard_phase[s.key] = phase + 0.06
                else:
                    if shepard_hairpin_open[s.key]:
                        suf1 = "\\mf"
                        shepard_hairpin_open[s.key] = False
                        last_dyn[s.key] = "mf"
                    elif last_dyn[s.key] is None:
                        suf1 = "\\mf"
                        last_dyn[s.key] = "mf"
                    shepard_phase[s.key] = phase + 0.045

                bar_strings[s.key].append(
                    f"{ts_prefix}{_format_sustained_bar(concert + s.written_shift, m.time_sig, s.prefer_flats, suf1)}"
                )
                audit_events[s.key].append(
                    {"bar": m.bar_num, "stage": m.stage, "comp_step": m.comp_step, "pitches": [concert], "accented": False}
                )

    return schedule, bar_strings, audit_events


def verify_invariants(
    schedule: list[MeasureSpec],
    audit_events: dict[str, list[dict[str, object]]],
) -> dict[str, int]:
    """Verify every compositional, pitch-stream, registral, and state-machine invariant."""
    assert len(schedule) == 96, f"Expected 96 bars, got {len(schedule)}"

    # Check Stage bar counts per cycle
    for cyc, exp_loop, exp_comp, exp_int in [(1, 16, 14, 1), (2, 12, 12, 1), (3, 8, 10, 1), (4, 6, 10, 0)]:
        cyc_bars = [m for m in schedule if m.cycle == cyc]
        assert sum(1 for m in cyc_bars if m.stage == "LOOP") == exp_loop
        assert sum(1 for m in cyc_bars if m.stage == "COMPRESS") == exp_comp
        assert sum(1 for m in cyc_bars if m.stage == "INTERRUPT") == exp_int

    total_notes = 0
    stream2_diatonic_notes = 0
    stream2_chromatic_notes = 0

    for s in STAVES:
        for ev in audit_events[s.key]:
            pitches: list[int] = ev["pitches"]  # type: ignore[assignment]
            stage: str = ev["stage"]  # type: ignore[assignment]
            comp_step = ev.get("comp_step")
            if not pitches:
                continue
            total_notes += len(pitches)

            if stage == "INTERRUPT":
                assert s.group == "C", f"Group {s.group} ({s.key}) sounded during INTERRUPT!"

            if stage in ("LOOP", "COMPRESS"):
                if s.stream == 1:
                    for p in pitches:
                        assert (p % 12) in STREAM1_PCS, f"{s.key} violated Stream 1 pentatonic with MIDI {p}"
                if s.stream == 2:
                    bar_spec = schedule[int(ev["bar"]) - 1]  # type: ignore[arg-type]
                    if bar_spec.cycle in (1, 2) and (stage == "LOOP" or (stage == "COMPRESS" and int(comp_step or 0) <= 3)):
                        for p in pitches:
                            assert (p % 12) in STREAM2_DIATONIC_PCS, f"{s.key} violated white-key Stream 2 with {p}"
                            stream2_diatonic_notes += 1
                    else:
                        for p in pitches:
                            if (p % 12) not in STREAM2_DIATONIC_PCS:
                                stream2_chromatic_notes += 1

                # Registral Expansion Rule: leave C3-C5 (and specifically 49..83) completely empty in Steps 4..7!
                if stage == "COMPRESS" and int(comp_step or 0) >= 4:
                    for p in pitches:
                        assert p <= 48 or p >= 84, f"{s.key} entered forbidden middle void (49..83) with MIDI {p}"

    # Verify Cycle 4 TERMINATE hits C1 (24) and C8 (108) across 16 pulses
    term_bars = [m.bar_num for m in schedule if m.stage == "TERMINATE"]
    assert len(term_bars) == 4
    c1_hits = [ev for ev in audit_events["cb"] if ev["stage"] == "TERMINATE" and 24 in ev["pitches"]]  # type: ignore[operator]
    c8_hits = [ev for ev in audit_events["picc"] if ev["stage"] == "TERMINATE" and 108 in ev["pitches"]]  # type: ignore[operator]
    assert len(c1_hits) == 16 and len(c8_hits) == 16

    # Verify Stage 3 polychord contains all 7 required pitch classes
    for b_int in [m.bar_num for m in schedule if m.stage == "INTERRUPT"]:
        pcs_in_bar: set[int] = set()
        for s in STAVES:
            if s.group == "C" and not s.is_drum:
                for ev in audit_events[s.key]:
                    if ev["bar"] == b_int:
                        pcs_in_bar.update(p % 12 for p in ev["pitches"])  # type: ignore[attr-defined]
        assert POLYCHORD_ALL_PCS.issubset(pcs_in_bar), f"Bar {b_int} polychord missing PCs: {POLYCHORD_ALL_PCS - pcs_in_bar}"

    assert stream2_diatonic_notes > 100 and stream2_chromatic_notes > 50
    return {
        "bars": len(schedule),
        "staves": len(STAVES),
        "total_notes": total_notes,
        "stream2_diatonic_notes": stream2_diatonic_notes,
        "stream2_chromatic_notes": stream2_chromatic_notes,
    }


def main() -> None:
    schedule, bar_strings, audit_events = generate_score_data()
    stats = verify_invariants(schedule, audit_events)

    piece_root = Path(__file__).resolve().parent.parent
    meta = json.loads((piece_root / "metadata.json").read_text(encoding="utf-8"))

    rendered_staves: list[str] = []
    for s in STAVES:
        music_lines = "\n".join(f"{line} | % m.{idx + 1}" for idx, line in enumerate(bar_strings[s.key]))
        if s.is_drum:
            rendered_staves.append(render_drum_staff(music_lines, name=s.name, short_name=s.short_name))
        else:
            rendered_staves.append(
                render_staff(
                    music_lines,
                    name=s.name,
                    short_name=s.short_name,
                    midi_instrument=s.midi_instrument,
                    clef=s.clef,
                    instrument_transposition=s.transposition,
                )
            )

    header = render_header(
        title=meta.get("title", "L'Escalier du Diable (Orchestral)"),
        subtitle=meta.get("subtitle", "Orchestral State-Machine Adaptation after Gyorgy Ligeti"),
        composer="Sebastian Adams",
        date=meta.get("date", "2026-11-28"),
        model=(meta.get("ai") or {}).get("model", "gemini-2.5-pro"),
        instrumentation=meta.get("instrumentation", "Full Orchestra"),
        copyright_text=UNLICENSE_COPYRIGHT,
        tagline=UNLICENSE_COPYRIGHT,
    )
    score_ly = render_score(
        staves=[render_staff_group(rendered_staves, group_type="StaffGroup")],
        header=header,
        global_defs="#(set-global-staff-size 13)",
        extra_midi="\\context {\n      \\Score\n      midiChannelMapping = #'instrument\n    }",
    )
    write_lilypond(piece_root / "score.ly", score_ly)
    print(f"Generated {piece_root / 'score.ly'} | stats={stats}")


if __name__ == "__main__":
    main()
