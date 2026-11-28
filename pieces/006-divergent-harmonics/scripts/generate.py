"""Algorithmic generator for Piece 006: Divergent Harmonics.

Scored for Flute, Oboe, Clarinet in Bb, and Bassoon.
Tempo: Allegro (4 = 120 BPM, 4/4) -> 1 bar = 2.0s; 90 bars = 180.0s (3:00).
Grid: 16 semiquaver positions per bar -> 1,440 positions (0..1439).

Anti-coalescence design (eliminates permanent phase-locking from Piece 005):
- Staggered initial offsets: 0, 1, 2, 3 semiquavers.
- Staggered starting motif sources: Flute=(a), Oboe=(b), Clarinet=(c), Bassoon=(d).
- Staggered starting harmonics (3rd..9th cycle): Flute=3, Oboe=5, Clarinet=7, Bassoon=9.
- Coprime/distinct phrase-length moduli: m = (7, 8, 9, 11) -> (pos % m) + 3 notes.
- Distinct post-motif rest moduli: r = (4, 5, 6, 7) -> (end_pos % r) - 1 semiquavers.
"""

from __future__ import annotations

import json
import math
from dataclasses import dataclass
from fractions import Fraction
from pathlib import Path

from vibe_lib.lily import (
    UNLICENSE_COPYRIGHT,
    render_header,
    render_score,
    render_staff,
    render_staff_group,
    write_lilypond,
)
from vibe_lib.pitch import harmonic_series_midi, transpose_motif_to_range
from vibe_lib.rhythm import NoteEvent, events_to_lilypond

TEMPO_BPM = 120
BEATS_PER_BAR = 4
TOTAL_BARS = 90
TOTAL_BEATS = Fraction(TOTAL_BARS * BEATS_PER_BAR)  # 360 beats = 180.0s at 120 BPM
SEMIQUAVERS_PER_BAR = 16
TOTAL_POSITIONS = TOTAL_BARS * SEMIQUAVERS_PER_BAR  # 1440 semiquaver positions

TRAJECTORY_CENTER = 69.0  # A4
TRAJECTORY_AMP = 9.0      # +/- 9 semitones = 18 semitones = exact diminished 12th (C4..Gb5)
CHIRP_F0 = 18.0           # initial cycles per piece
CHIRP_F1 = 3.0            # final cycles per piece (smooth deceleration)

DYNAMICS_SCALE = ("pp", "p", "mp", "mf", "f", "ff")

# Descending lamenting sigh intervals (up to 13 notes for Bassoon mod 11 -> 3..13)
SIGH_OFFSETS: tuple[float, ...] = (
    0.0, -1.0, -2.0, -3.0, -1.0, -2.0, -4.0, -5.0, -3.0, -4.0, -6.0, -5.0, -7.0
)

# Deterministic rhythm tables for motif (b): semiquavers (1/4), paired dotted semiquavers (3/8), quavers (1/2).
# Every pattern sums to an exact integer number of semiquaver units (multiples of 1/4 beat).
MOTIF_B_RHYTHMS_BY_LEN: dict[int, tuple[tuple[Fraction, ...], ...]] = {
    3: (
        (Fraction(3, 8), Fraction(3, 8), Fraction(1, 4)),
        (Fraction(3, 8), Fraction(3, 8), Fraction(1, 2)),
    ),
    4: ((Fraction(1, 4), Fraction(3, 8), Fraction(3, 8), Fraction(1, 2)),),
    5: ((Fraction(1, 4), Fraction(3, 8), Fraction(3, 8), Fraction(1, 2), Fraction(1, 4)),),
    6: ((Fraction(1, 4), Fraction(1, 4), Fraction(3, 8), Fraction(3, 8), Fraction(1, 2), Fraction(1, 4)),),
    7: ((Fraction(1, 4), Fraction(3, 8), Fraction(3, 8), Fraction(1, 4), Fraction(1, 2), Fraction(1, 4), Fraction(1, 4)),),
    8: ((Fraction(1, 4), Fraction(3, 8), Fraction(3, 8), Fraction(1, 2), Fraction(1, 4), Fraction(3, 8), Fraction(3, 8), Fraction(1, 4)),),
    9: ((Fraction(1, 4), Fraction(1, 4), Fraction(3, 8), Fraction(3, 8), Fraction(1, 2), Fraction(1, 4), Fraction(3, 8), Fraction(3, 8), Fraction(1, 4)),),
    10: ((Fraction(1, 4), Fraction(3, 8), Fraction(3, 8), Fraction(1, 4), Fraction(1, 2), Fraction(1, 4), Fraction(1, 4), Fraction(3, 8), Fraction(3, 8), Fraction(1, 2)),),
    11: ((Fraction(1, 4), Fraction(1, 4), Fraction(3, 8), Fraction(3, 8), Fraction(1, 2), Fraction(1, 4), Fraction(3, 8), Fraction(3, 8), Fraction(1, 4), Fraction(1, 2), Fraction(1, 4)),),
    12: ((Fraction(1, 4), Fraction(3, 8), Fraction(3, 8), Fraction(1, 2), Fraction(1, 4), Fraction(1, 4), Fraction(3, 8), Fraction(3, 8), Fraction(1, 2), Fraction(1, 4), Fraction(1, 4), Fraction(1, 4)),),
    13: ((Fraction(1, 4), Fraction(3, 8), Fraction(3, 8), Fraction(1, 2), Fraction(1, 4), Fraction(3, 8), Fraction(3, 8), Fraction(1, 4), Fraction(1, 2), Fraction(1, 4), Fraction(1, 4), Fraction(1, 4), Fraction(1, 4)),),
}


@dataclass(frozen=True)
class InstrumentSpec:
    """Configuration for one instrument in the woodwind quartet."""

    key: str
    name: str
    short_name: str
    midi_instrument: str
    clef: str
    range_low: float
    range_high: float
    start_offset: int
    start_motif: int
    start_harmonic: int
    length_mod: int
    rest_mod: int
    written_shift: float = 0.0
    transposition: str | None = None
    prefer_flats: bool = False


INSTRUMENTS: tuple[InstrumentSpec, ...] = (
    InstrumentSpec(
        key="flute",
        name="Flute",
        short_name="Fl.",
        midi_instrument="flute",
        clef="treble",
        range_low=60.0,   # C4
        range_high=93.0,  # A6
        start_offset=0,
        start_motif=0,    # (a)
        start_harmonic=3,
        length_mod=7,
        rest_mod=4,
    ),
    InstrumentSpec(
        key="oboe",
        name="Oboe",
        short_name="Ob.",
        midi_instrument="oboe",
        clef="treble",
        range_low=58.0,   # Bb3
        range_high=88.0,  # E6
        start_offset=1,
        start_motif=1,    # (b)
        start_harmonic=5,
        length_mod=8,
        rest_mod=5,
    ),
    InstrumentSpec(
        key="clarinet",
        name="Clarinet in Bb",
        short_name="Cl. (Bb)",
        midi_instrument="clarinet",
        clef="treble",
        range_low=50.0,   # Concert D3 (written E3)
        range_high=86.0,  # Concert D6 (written E6)
        start_offset=2,
        start_motif=2,    # (c)
        start_harmonic=7,
        length_mod=9,
        rest_mod=6,
        written_shift=2.0,
        transposition="bes",
    ),
    InstrumentSpec(
        key="bassoon",
        name="Bassoon",
        short_name="Bsn.",
        midi_instrument="bassoon",
        clef="bass",
        range_low=34.0,   # Bb1
        range_high=70.0,  # Bb4
        start_offset=3,
        start_motif=3,    # (d)
        start_harmonic=9,
        length_mod=11,
        rest_mod=7,
        prefer_flats=True,
    ),
)


@dataclass
class MotifRecord:
    """Audit record for one generated motif (used for strict invariant verification)."""

    instrument_key: str
    start_pos: int
    end_pos: int
    motif_type: int
    harmonic_n: int | None
    n_notes: int
    rest_sq: int
    concert_pitches: list[float]
    durations: list[Fraction]
    dynamic_on_start: str | None
    had_hairpin: bool


def build_tonal_trajectory(length: int = TOTAL_POSITIONS) -> list[int]:
    """Generate a decelerating sinusoidal pitch trajectory spanning an exact diminished 12th."""
    trajectory: list[int] = []
    log_ratio = math.log(CHIRP_F1 / CHIRP_F0)
    for pos in range(length):
        u = pos / (length - 1)
        phi = 2.0 * math.pi * (CHIRP_F0 / log_ratio) * ((CHIRP_F1 / CHIRP_F0) ** u - 1.0)
        pitch = int(round(TRAJECTORY_CENTER + TRAJECTORY_AMP * math.sin(phi)))
        trajectory.append(pitch)
    return trajectory


def _choose_motif_dynamic(pos: int, inst_idx: int, motif_type: int) -> str:
    """Deterministically choose an expressive dynamic level based on form position and motif."""
    progress = pos / max(1, TOTAL_POSITIONS - 1)
    arch = math.sin(math.pi * (0.12 + 0.82 * progress))
    base_idx = 1 + round(arch * 3.0)
    if motif_type == 0:
        offset = 0
    elif motif_type == 1:
        offset = 1
    elif motif_type == 2:
        offset = -1
    else:
        offset = 1 if (inst_idx % 2 == 0) else 0
    idx = max(0, min(len(DYNAMICS_SCALE) - 1, base_idx + offset))
    return DYNAMICS_SCALE[idx]


def generate_instrument_stream(
    spec: InstrumentSpec,
    inst_idx: int,
    trajectory: list[int],
) -> tuple[list[NoteEvent], list[MotifRecord]]:
    """Build the full 90-bar NoteEvent stream and motif audit log for one instrument."""
    events: list[NoteEvent] = []
    records: list[MotifRecord] = []

    pos = spec.start_offset
    motif_type = spec.start_motif
    asc_harm_step = spec.start_harmonic - 3
    desc_harm_step = spec.start_harmonic - 3
    b_variant_step = 0
    last_dynamic: str | None = None
    prev_had_hairpin = False

    while pos < TOTAL_POSITIONS:
        n_notes = (pos % spec.length_mod) + 3
        root = float(trajectory[pos])

        harmonic_n: int | None = None
        artics: list[str | None] = [None] * n_notes
        slur_range: tuple[int, int] | None = None
        hairpin_dir: str | None = None

        if motif_type == 0:
            # (a) Ascending harmonic series run starting on consecutive 3rd..9th harmonic
            harmonic_n = 3 + (asc_harm_step % 7)
            asc_harm_step += 1
            raw_pitches = [harmonic_series_midi(root, harmonic_n + i, quarter_tone=True) for i in range(n_notes)]
            durations = [Fraction(1, 4)] * n_notes
            slur_range = (0, n_notes - 1)
            hairpin_dir = "<"
        elif motif_type == 1:
            # (b) Descending microtonal chromatic staccato hits (16, 16., 8)
            raw_pitches = [root - 0.5 * i for i in range(n_notes)]
            patterns = MOTIF_B_RHYTHMS_BY_LEN[n_notes]
            durations = list(patterns[b_variant_step % len(patterns)])
            b_variant_step += 1
            artics = ["-."] * n_notes
        elif motif_type == 2:
            # (c) Short legato lamenting sighs
            raw_pitches = [root + SIGH_OFFSETS[i] for i in range(n_notes)]
            durations = [Fraction(1, 4)] * (n_notes - 1) + [Fraction(1, 2)]
            slur_range = (0, n_notes - 1)
            hairpin_dir = ">"
        else:
            # (d) Octave jumps followed by descending harmonic series run (3rd..9th)
            harmonic_n = 3 + (desc_harm_step % 7)
            desc_harm_step += 1
            p_h = harmonic_series_midi(root, harmonic_n, quarter_tone=True)
            run_len = min(harmonic_n, max(2, n_notes // 2))
            jump_count = n_notes - run_len

            t_lo = root + 12.0 * math.floor((p_h - root) / 12.0)
            t_hi = t_lo + 12.0
            jumps = [t_hi if (jump_count - 1 - j) % 2 == 1 else t_lo for j in range(jump_count)]
            desc_run = [harmonic_series_midi(root, harmonic_n - j, quarter_tone=True) for j in range(run_len)]
            raw_pitches = jumps + desc_run
            durations = [Fraction(1, 4)] * n_notes
            for j in range(jump_count):
                artics[j] = "-."
            if run_len >= 2:
                slur_range = (jump_count, n_notes - 1)
            hairpin_dir = ">"

        concert_pitches = transpose_motif_to_range(raw_pitches, spec.range_low, spec.range_high)

        # Build NoteEvents, clipping cleanly at bar 90 boundary (TOTAL_BEATS = 360)
        motif_events: list[NoteEvent] = []
        cursor_beat = Fraction(pos, 4)
        for idx in range(n_notes):
            if cursor_beat >= TOTAL_BEATS:
                break
            dur = min(durations[idx], TOTAL_BEATS - cursor_beat)
            motif_events.append(
                NoteEvent(
                    start_beat=cursor_beat,
                    duration_beats=dur,
                    midi=concert_pitches[idx] + spec.written_shift,
                    articulation=artics[idx],
                )
            )
            cursor_beat += durations[idx]

        if not motif_events:
            break

        # Dynamics change only on motif beginnings
        chosen_dyn = _choose_motif_dynamic(pos, inst_idx, motif_type)
        emit_dyn = chosen_dyn if (last_dynamic is None or chosen_dyn != last_dynamic or prev_had_hairpin) else None
        if emit_dyn is not None:
            motif_events[0].dynamic = emit_dyn
            last_dynamic = emit_dyn

        clipped_len = len(motif_events)
        if slur_range is not None:
            s_start, s_end = slur_range
            s_end_clipped = min(s_end, clipped_len - 1)
            if s_start < s_end_clipped:
                motif_events[s_start].slur_start = True
                motif_events[s_end_clipped].slur_end = True

        did_hairpin = False
        if hairpin_dir is not None and clipped_len >= 2:
            motif_events[0].hairpin = hairpin_dir
            motif_events[-1].hairpin = "!"
            did_hairpin = True
        prev_had_hairpin = did_hairpin

        events.extend(motif_events)

        total_motif_beats = sum(durations, Fraction(0))
        assert (total_motif_beats * 4).denominator == 1, f"Motif duration {total_motif_beats} not aligned to semiquavers"
        motif_sq = int(total_motif_beats * 4)
        end_pos = pos + motif_sq
        rest_sq = (end_pos % spec.rest_mod) - 1

        records.append(
            MotifRecord(
                instrument_key=spec.key,
                start_pos=pos,
                end_pos=end_pos,
                motif_type=motif_type,
                harmonic_n=harmonic_n,
                n_notes=n_notes,
                rest_sq=rest_sq,
                concert_pitches=concert_pitches,
                durations=durations,
                dynamic_on_start=emit_dyn,
                had_hairpin=did_hairpin,
            )
        )

        pos = end_pos + rest_sq if rest_sq > 0 else end_pos
        motif_type = (motif_type + 1) % 4

    return events, records


def generate_all() -> tuple[list[int], dict[str, list[NoteEvent]], dict[str, list[MotifRecord]]]:
    """Generate the shared trajectory, all instrumental NoteEvents, and audit logs."""
    trajectory = build_tonal_trajectory(TOTAL_POSITIONS)
    all_events: dict[str, list[NoteEvent]] = {}
    all_records: dict[str, list[MotifRecord]] = {}
    for idx, spec in enumerate(INSTRUMENTS):
        evs, recs = generate_instrument_stream(spec, idx, trajectory)
        all_events[spec.key] = evs
        all_records[spec.key] = recs
    return trajectory, all_events, all_records


def verify_invariants(
    trajectory: list[int],
    all_events: dict[str, list[NoteEvent]],
    all_records: dict[str, list[MotifRecord]],
) -> dict[str, float | int]:
    """Verify every compositional rule including zero permanent lock-in across instruments."""
    assert len(trajectory) == TOTAL_POSITIONS
    assert min(trajectory) == 60 and max(trajectory) == 78, (
        f"Expected diminished 12th span [60, 78], got [{min(trajectory)}, {max(trajectory)}]"
    )

    crossings = [
        i for i in range(1, len(trajectory))
        if (trajectory[i - 1] < TRAJECTORY_CENTER <= trajectory[i])
        or (trajectory[i - 1] > TRAJECTORY_CENTER >= trajectory[i])
    ]
    mid_idx = len(crossings) // 2
    first_half_period = (crossings[mid_idx] - crossings[0]) / max(1, mid_idx)
    second_half_period = (crossings[-1] - crossings[mid_idx]) / max(1, len(crossings) - 1 - mid_idx)
    assert second_half_period > first_half_period * 1.5, (
        f"Trajectory did not decelerate sufficiently: {first_half_period:.2f} -> {second_half_period:.2f}"
    )

    total_notes = 0
    semiquaver_notes = 0
    quarter_tone_notes = 0

    for spec in INSTRUMENTS:
        recs = all_records[spec.key]
        evs = all_events[spec.key]
        assert recs[0].start_pos == spec.start_offset

        asc_expected = spec.start_harmonic - 3
        desc_expected = spec.start_harmonic - 3
        for m_idx, rec in enumerate(recs):
            assert rec.motif_type == (spec.start_motif + m_idx) % 4
            assert rec.n_notes == (rec.start_pos % spec.length_mod) + 3
            if rec.motif_type == 0:
                assert rec.harmonic_n == 3 + (asc_expected % 7)
                asc_expected += 1
            elif rec.motif_type == 3:
                assert rec.harmonic_n == 3 + (desc_expected % 7)
                desc_expected += 1
            for p in rec.concert_pitches:
                assert spec.range_low <= p <= spec.range_high, (
                    f"{spec.key} pitch {p} outside [{spec.range_low}, {spec.range_high}]"
                )
                if abs(p - round(p)) > 1e-6:
                    quarter_tone_notes += 1

        motif_starts = {Fraction(rec.start_pos, 4) for rec in recs}
        prev_end = Fraction(0)
        for ev in evs:
            assert ev.start_beat >= prev_end, (
                f"{spec.key} overlapping NoteEvent at beat {ev.start_beat} (prev_end={prev_end})"
            )
            prev_end = ev.start_beat + ev.duration_beats
            total_notes += 1
            if ev.duration_beats == Fraction(1, 4):
                semiquaver_notes += 1
            if ev.dynamic is not None:
                assert ev.start_beat in motif_starts, (
                    f"{spec.key} dynamic {ev.dynamic} emitted mid-motif at beat {ev.start_beat}"
                )

    # Anti-coalescence audit across all 6 instrument pairs
    max_consecutive_locked = 0
    shared_state_hits = 0
    inst_keys = [s.key for s in INSTRUMENTS]
    for i in range(len(inst_keys)):
        for j in range(i + 1, len(inst_keys)):
            recs_a = all_records[inst_keys[i]]
            state_b = {(r.start_pos, r.motif_type) for r in all_records[inst_keys[j]]}
            run = 0
            for r in recs_a:
                if (r.start_pos, r.motif_type) in state_b:
                    shared_state_hits += 1
                    run += 1
                    max_consecutive_locked = max(max_consecutive_locked, run)
                else:
                    run = 0
    assert max_consecutive_locked <= 2, (
        f"Instruments locked consecutively for {max_consecutive_locked} motifs"
    )

    semiquaver_ratio = semiquaver_notes / max(1, total_notes)
    assert semiquaver_ratio > 0.65, f"Expected majority semiquavers, got {semiquaver_ratio:.3f}"
    assert quarter_tone_notes > 50, f"Expected microtonal notes, got {quarter_tone_notes}"

    return {
        "total_notes": total_notes,
        "semiquaver_notes": semiquaver_notes,
        "semiquaver_ratio": round(semiquaver_ratio, 4),
        "quarter_tone_notes": quarter_tone_notes,
        "first_half_period_sq": round(first_half_period, 2),
        "second_half_period_sq": round(second_half_period, 2),
        "shared_state_hits": shared_state_hits,
        "max_consecutive_locked": max_consecutive_locked,
    }


def main() -> None:
    trajectory, all_events, all_records = generate_all()
    stats = verify_invariants(trajectory, all_events, all_records)

    piece_root = Path(__file__).resolve().parent.parent
    meta = json.loads((piece_root / "metadata.json").read_text(encoding="utf-8"))

    staves: list[str] = []
    for idx, spec in enumerate(INSTRUMENTS):
        staff_ly = events_to_lilypond(
            all_events[spec.key],
            total_bars=TOTAL_BARS,
            beats_per_bar=BEATS_PER_BAR,
            prefer_flats=spec.prefer_flats,
            tempo_mark=f'\\tempo "Allegro" 4 = {TEMPO_BPM}' if idx == 0 else None,
            time_signature="4/4",
            add_legato_slurs=False,
            final_barline="||",
        )
        staves.append(
            render_staff(
                staff_ly,
                name=spec.name,
                short_name=spec.short_name,
                midi_instrument=spec.midi_instrument,
                clef=spec.clef,
                instrument_transposition=spec.transposition,
            )
        )

    header = render_header(
        title=meta.get("title", "Divergent Harmonics"),
        subtitle=meta.get("subtitle", "Algorithmic Study II for Flute, Oboe, Clarinet in Bb, and Bassoon"),
        composer="Sebastian Adams",
        date=meta.get("date", "2026-11-28"),
        model=(meta.get("ai") or {}).get("model", "gemini-2.5-pro"),
        instrumentation=meta.get("instrumentation", "Flute, Oboe, Clarinet in Bb, Bassoon"),
        copyright_text=UNLICENSE_COPYRIGHT,
        tagline=UNLICENSE_COPYRIGHT,
    )
    score_ly = render_score(staves=[render_staff_group(staves, group_type="StaffGroup")], header=header)
    write_lilypond(piece_root / "score.ly", score_ly)
    print(f"Generated {piece_root / 'score.ly'} | stats={stats}")


if __name__ == "__main__":
    main()
