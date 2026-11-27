"""Algorithmic generator for Piece 004: Phase Ignition.

Scored for 2 Pianos, Vibraphone, and Electric Guitar (with distortion).
Tempo: Allegro con fuoco (4 = 160 BPM, 4/4) -> 1 bar = 1.500s; 240 bars = 360.0s (6:00).

Architectural overview:
- Fragment A (D minor pentatonic): [D5, F5, A5, G5, C6, A5, F5, G5]
- Fragment B (D chromatic):        [D5, Eb5, F#5, G5, Ab5, B5, Bb5, C#6]
- Fragment C (A minor pentatonic): [A5, C6, E6, D6, G6, E6, C6, D6]
- mm. 1-44:    Unified Fragment A across all instruments with individual hocketing,
               Reichian phasing, and expanding/contracting fragment lengths.
- mm. 45-80:   Gradual pitch-by-pitch morph A -> B.
- mm. 81-115:  Gradual pitch-by-pitch morph B -> C.
- mm. 116-125: Sudden 15.0s Chorale texture (10 bars at 1.5s/bar).
- mm. 126-159: Second-half freedom combining Fragments A, B, and C across instruments.
- mm. 160-161: Sudden 3.0s Chorale flashback #1 (2 bars).
- mm. 162-193: Free polystylistic hocketing & phasing across A, B, and C.
- mm. 194-195: Sudden 3.0s Chorale flashback #2 (2 bars).
- mm. 196-225: Electric Guitar takes soloistic role playing the Chorale in ff power chords
               while Vibraphone & both Pianos continue melodic fragments.
- mm. 226-240: Escalating climax with fluctuating but progressively shortening fragments,
               ending in a sudden cutoff at m. 239 beat 2.5 with Guitar power-chord resonance
               hanging alone through m. 240 into silence (\\bar "||").
"""

from __future__ import annotations

import json
from fractions import Fraction
from pathlib import Path

from vibe_lib.lily import (
    UNLICENSE_COPYRIGHT,
    render_header,
    render_piano_staff,
    render_score,
    render_staff,
    render_staff_group,
    write_lilypond,
)
from vibe_lib.pitch import fold_to_range
from vibe_lib.rhythm import NoteEvent, events_to_lilypond

TOTAL_BARS = 240
BEATS_PER_BAR = 4
EIGHTHS_PER_BAR = 8
TOTAL_TICKS = TOTAL_BARS * EIGHTHS_PER_BAR  # 1920 eighth-note ticks
TEMPO_BPM = 160  # 1 bar = 1.500s -> 240 bars = 360.0s

# Three 8-note core melodic fragments
FRAG_A: tuple[int, ...] = (74, 77, 81, 79, 84, 81, 77, 79)  # D minor pentatonic
FRAG_B: tuple[int, ...] = (74, 75, 78, 79, 80, 83, 82, 85)  # D chromatic
FRAG_C: tuple[int, ...] = (81, 84, 88, 86, 91, 88, 84, 86)  # A minor pentatonic (dominant)

# 10-bar modal Chorale progression (15.0s at 1.5s/bar)
# Each entry: (vibe_chord, gtr_note_or_chord, p1_rh, p1_lh, p2_rh, p2_lh, gtr_power_chord)
CHORALE_CHORDS: tuple[tuple[tuple[int, ...], tuple[int, ...], tuple[int, ...], tuple[int, ...], tuple[int, ...], tuple[int, ...], tuple[int, ...]], ...] = (
    # 1. Dm9
    ((76, 81), (62,), (65, 69, 76), (38, 45), (69, 74, 77), (50, 57), (50, 57, 62)),
    # 2. Bbmaj7
    ((74, 81), (65,), (62, 69, 77), (34, 41), (65, 70, 74), (46, 53), (46, 53, 58)),
    # 3. Gm11
    ((72, 77), (62,), (62, 67, 72), (43, 50), (65, 70, 74), (43, 50), (43, 50, 55)),
    # 4. Csus2
    ((74, 79), (60,), (62, 67, 74), (36, 43), (67, 72, 74), (48, 55), (48, 55, 60)),
    # 5. Asus4
    ((74, 76), (57,), (62, 64, 69), (33, 40), (69, 74, 76), (45, 52), (45, 52, 57)),
    # 6. Dm9
    ((76, 81), (62,), (65, 69, 76), (38, 45), (69, 74, 77), (50, 57), (50, 57, 62)),
    # 7. Fmaj7
    ((76, 84), (65,), (64, 69, 77), (41, 48), (69, 72, 76), (41, 48), (41, 48, 53)),
    # 8. Gsus2
    ((74, 81), (67,), (62, 69, 74), (43, 50), (67, 74, 79), (43, 50), (43, 50, 55)),
    # 9. Bbmaj7
    ((74, 81), (65,), (62, 69, 77), (34, 41), (65, 70, 74), (46, 53), (46, 53, 58)),
    # 10. A5
    ((76, 81), (64,), (64, 69, 76), (33, 40), (69, 76, 81), (45, 52), (45, 52, 57)),
)


def morph_fragment(frag_from: tuple[int, ...], frag_to: tuple[int, ...], progress: float) -> tuple[int, ...]:
    """Gradually replace pitches one index at a time from `frag_from` to `frag_to`."""
    p = max(0.0, min(1.0, progress))
    cutoff = int(round(p * len(frag_from)))
    return tuple(frag_to[i] if i < cutoff else frag_from[i] for i in range(len(frag_from)))


def fragment_for_instrument(inst: str, bar: int) -> tuple[int, ...]:
    """Return the active 8-note melodic fragment (or morph) at 1-indexed `bar`."""
    if bar <= 44:
        return FRAG_A
    if bar <= 80:
        return morph_fragment(FRAG_A, FRAG_B, (bar - 44) / 36.0)
    if bar <= 115:
        return morph_fragment(FRAG_B, FRAG_C, (bar - 80) / 35.0)
    if bar <= 159:
        # Second-half freedom: each instrument takes its own fragment / morph
        if inst == "vibe":
            return FRAG_C
        if inst == "gtr":
            return morph_fragment(FRAG_A, FRAG_B, (bar - 126) / 33.0)
        if inst in ("p1_rh", "p1_lh"):
            return morph_fragment(FRAG_C, FRAG_A, (bar - 126) / 33.0)
        return FRAG_B
    if bar <= 193:
        if inst == "vibe":
            return morph_fragment(FRAG_C, FRAG_A, (bar - 162) / 31.0)
        if inst == "gtr":
            return FRAG_B
        if inst in ("p1_rh", "p1_lh"):
            return FRAG_A
        return morph_fragment(FRAG_B, FRAG_C, (bar - 162) / 31.0)
    if bar <= 225:
        if inst == "vibe":
            return FRAG_A
        if inst in ("p1_rh", "p1_lh"):
            return morph_fragment(FRAG_A, FRAG_C, (bar - 196) / 29.0)
        return morph_fragment(FRAG_B, FRAG_A, (bar - 196) / 29.0)
    # Climax (mm. 226-240): converging intensely on D pentatonic / chromatic drive
    if inst in ("p2_rh", "p2_lh"):
        return morph_fragment(FRAG_B, FRAG_A, (bar - 226) / 13.0)
    return FRAG_A


def dynamic_for_bar(bar: int, inst: str) -> str:
    """Dynamic trajectory across the 240-bar form."""
    if 116 <= bar <= 125:
        return "mp"
    if bar in (160, 161, 194, 195):
        return "mf"
    if 196 <= bar <= 225 and inst == "gtr":
        return "ff"
    if bar <= 24:
        return "mp"
    if bar <= 70:
        return "mf"
    if bar <= 115:
        return "f"
    if bar <= 193:
        return "f"
    if bar <= 225:
        return "mf"
    if bar <= 233:
        return "ff"
    return "fff"


def _emit_chorale_bar(
    bar_idx_1: int,
    chord_idx: int,
    events: dict[str, list[NoteEvent]],
    mark_text: str | None = None,
) -> None:
    """Emit one full 4/4 Chorale bar across all 6 staves."""
    start = Fraction((bar_idx_1 - 1) * 4)
    dur = Fraction(4)
    vibe_c, gtr_c, p1r, p1l, p2r, p2l, _ = CHORALE_CHORDS[chord_idx % len(CHORALE_CHORDS)]
    dyn = "mp" if 116 <= bar_idx_1 <= 125 else "mf"
    show_dyn = bar_idx_1 in (116, 160, 194)

    events["vibe"].append(NoteEvent(start, dur, vibe_c, dynamic=dyn if show_dyn else None, text=mark_text))
    events["gtr"].append(NoteEvent(start, dur, gtr_c, dynamic=dyn if show_dyn else None))
    events["p1_rh"].append(NoteEvent(start, dur, p1r, dynamic=dyn if show_dyn else None))
    events["p1_lh"].append(NoteEvent(start, dur, p1l))
    events["p2_rh"].append(NoteEvent(start, dur, p2r, dynamic=dyn if show_dyn else None))
    events["p2_lh"].append(NoteEvent(start, dur, p2l))


def _generate_motor_stream(
    inst: str,
    start_bar: int,
    end_bar: int,
    len_cycle: tuple[int, ...],
    phase_step: int,
    initial_phase: int,
    hocket_mod: int,
    hocket_hits: set[int],
    range_low: int,
    range_high: int,
    events_out: list[NoteEvent],
    last_dyn: list[str | None],
    climax_mode: bool = False,
) -> None:
    """Populate eighth-note motor events across [start_bar, end_bar] inclusive."""
    t_start = (start_bar - 1) * EIGHTHS_PER_BAR
    t_end = end_bar * EIGHTHS_PER_BAR  # exclusive

    climax_lengths = (7, 5, 6, 4, 5, 3, 4, 3, 2, 3, 2, 2, 2, 2)

    t = t_start
    cycle_idx = 0
    while t < t_end:
        bar_1 = (t // EIGHTHS_PER_BAR) + 1
        frag = fragment_for_instrument(inst, bar_1)

        if climax_mode:
            # Progressively compress while retaining fluctuations (Rule 10)
            c_idx = min(len(climax_lengths) - 1, (bar_1 - 226))
            frag_len = climax_lengths[c_idx]
        else:
            frag_len = len_cycle[cycle_idx % len(len_cycle)]

        phase_offset = initial_phase + (cycle_idx * phase_step)
        for pos_in_cycle in range(frag_len):
            tick = t + pos_in_cycle
            if tick >= t_end:
                break
            cur_bar = (tick // EIGHTHS_PER_BAR) + 1
            # In final climax (mm. 233-239), open up hocketing so all voices converge into full-throttle drive
            if climax_mode and cur_bar >= 234:
                hit = True
            else:
                hit = (tick % hocket_mod) in hocket_hits

            if hit:
                raw_pitch = frag[(pos_in_cycle + phase_offset) % len(frag)]
                pitch = fold_to_range(raw_pitch, range_low, range_high)
                dyn = dynamic_for_bar(cur_bar, inst)
                emit_dyn = dyn if dyn != last_dyn[0] else None
                if emit_dyn:
                    last_dyn[0] = emit_dyn
                artic = "->" if pos_in_cycle == 0 else None
                events_out.append(
                    NoteEvent(
                        start_beat=Fraction(tick, 2),
                        duration_beats=Fraction(1, 2),
                        midi=pitch,
                        dynamic=emit_dyn,
                        articulation=artic,
                    )
                )
        t += frag_len
        cycle_idx += 1


def generate_all_events() -> dict[str, list[NoteEvent]]:
    """Build all 6 instrumental streams across the 240-bar form."""
    events: dict[str, list[NoteEvent]] = {
        "vibe": [],
        "gtr": [],
        "p1_rh": [],
        "p1_lh": [],
        "p2_rh": [],
        "p2_lh": [],
    }
    last_dyn: dict[str, list[str | None]] = {k: [None] for k in events}

    # Motor stream configurations per staff:
    # (len_cycle, phase_step, initial_phase, hocket_mod, hocket_hits, low, high)
    specs = {
        "vibe": ((6, 5, 7, 4, 8, 6), 1, 0, 8, {0, 2, 4, 5}, 69, 93),
        "gtr": ((5, 7, 6, 8, 4, 5), 2, 1, 8, {1, 3, 6, 7}, 55, 79),
        "p1_rh": ((7, 6, 8, 5, 4, 6), 1, 2, 8, {0, 3, 4, 7}, 65, 91),
        "p1_lh": ((4, 6, 5, 7, 6, 4), 1, 0, 8, {0, 2, 5, 6}, 38, 60),
        "p2_rh": ((8, 5, 6, 7, 4, 5), 3, 3, 8, {1, 2, 5, 6}, 62, 88),
        "p2_lh": ((5, 4, 7, 6, 5, 6), 2, 2, 8, {1, 3, 4, 7}, 36, 58),
    }

    motor_spans = [
        (1, 115, False),
        (126, 159, False),
        (162, 193, False),
        (196, 225, False),
        (226, 238, True),
    ]

    for b_start, b_end, is_climax in motor_spans:
        for inst, (len_cycle, p_step, p_init, h_mod, h_hits, r_lo, r_hi) in specs.items():
            # Rule 9: in mm. 196-225, Guitar plays the Chorale in power chords instead of motor fragments
            if b_start == 196 and inst == "gtr":
                continue
            _generate_motor_stream(
                inst=inst,
                start_bar=b_start,
                end_bar=b_end,
                len_cycle=len_cycle,
                phase_step=p_step,
                initial_phase=p_init,
                hocket_mod=h_mod,
                hocket_hits=h_hits,
                range_low=r_lo,
                range_high=r_hi,
                events_out=events[inst],
                last_dyn=last_dyn[inst],
                climax_mode=is_climax,
            )

    # Rule 8: Midpoint Chorale (mm. 116-125 = 15.0s)
    for idx, bar_1 in enumerate(range(116, 126)):
        _emit_chorale_bar(bar_1, idx, events, mark_text="Chorale (subito)" if idx == 0 else None)

    # Rule 8: Flashback #1 (mm. 160-161 = 3.0s)
    for idx, bar_1 in enumerate((160, 161)):
        _emit_chorale_bar(bar_1, idx, events, mark_text="Chorale" if idx == 0 else None)

    # Rule 8: Flashback #2 (mm. 194-195 = 3.0s)
    for idx, bar_1 in enumerate((194, 195)):
        _emit_chorale_bar(bar_1, idx + 2, events, mark_text="Chorale" if idx == 0 else None)

    # Rule 9: Guitar Power-Chord Chorale Solo (mm. 196-225)
    for idx, bar_1 in enumerate(range(196, 226)):
        power_chord = CHORALE_CHORDS[idx % len(CHORALE_CHORDS)][6]
        start_b = Fraction((bar_1 - 1) * 4)
        events["gtr"].append(
            NoteEvent(
                start_beat=start_b,
                duration_beats=Fraction(4),
                midi=power_chord,
                dynamic="ff" if idx == 0 else None,
                text="Solo (distorted power chords)" if idx == 0 else None,
            )
        )

    # Rule 10: Final escalation & sudden stop (mm. 239-240)
    # m. 239 beat 1..2 (beats 952..954) -> insistent 2-note climax across all voices, then sudden stop!
    for inst in ("vibe", "p1_rh", "p1_lh", "p2_rh", "p2_lh"):
        r_lo, r_hi = specs[inst][5], specs[inst][6]
        p1 = fold_to_range(FRAG_A[0], r_lo, r_hi)
        p2 = fold_to_range(FRAG_A[2], r_lo, r_hi)
        events[inst].append(NoteEvent(Fraction(952), Fraction(1, 2), p1, dynamic="fff", articulation="->"))
        events[inst].append(NoteEvent(Fraction(952) + Fraction(1, 2), Fraction(1, 2), p2, articulation="->"))
        events[inst].append(NoteEvent(Fraction(953), Fraction(1, 2), p1, articulation="->"))
        # Beat 2.5 onward + entire m. 240: sudden total silence!

    # Electric Guitar strikes the final power chord on beat 2 of m. 239 and hangs alone into m. 240 silence
    events["gtr"].append(NoteEvent(Fraction(952), Fraction(1, 2), 62, dynamic="fff", articulation="->"))
    events["gtr"].append(NoteEvent(Fraction(952) + Fraction(1, 2), Fraction(1, 2), 69, articulation="->"))
    events["gtr"].append(
        NoteEvent(
            start_beat=Fraction(953),
            duration_beats=Fraction(7),
            midi=(50, 57, 62),
            dynamic="fff",
            articulation="->",
            text="let ring into silence",
            fermata=True,
        )
    )

    return events


def verify_invariants(events: dict[str, list[NoteEvent]]) -> None:
    """Confirm structural, duration, and ending invariants."""
    assert len(FRAG_A) == 8 and len(FRAG_B) == 8 and len(FRAG_C) == 8
    # Verify m. 240 (beats 956..960) is silent in Vibe/P1/P2 while Guitar rings
    for inst in ("vibe", "p1_rh", "p1_lh", "p2_rh", "p2_lh"):
        for ev in events[inst]:
            assert ev.start_beat + ev.duration_beats <= Fraction(956), f"{inst} did not stop before m.240"
    gtr_last = events["gtr"][-1]
    assert gtr_last.start_beat + gtr_last.duration_beats == Fraction(960)
    assert isinstance(gtr_last.midi, tuple) and len(gtr_last.midi) == 3


def main() -> None:
    events = generate_all_events()
    verify_invariants(events)

    piece_root = Path(__file__).resolve().parent.parent
    meta = json.loads((piece_root / "metadata.json").read_text(encoding="utf-8"))

    vibe_ly = events_to_lilypond(
        events["vibe"],
        total_bars=TOTAL_BARS,
        beats_per_bar=BEATS_PER_BAR,
        tempo_mark=f'\\tempo "Allegro con fuoco" 4 = {TEMPO_BPM}',
        add_legato_slurs=False,
        final_barline="||",
    )
    gtr_ly = events_to_lilypond(
        events["gtr"],
        total_bars=TOTAL_BARS,
        beats_per_bar=BEATS_PER_BAR,
        add_legato_slurs=False,
        final_barline="||",
    )
    p1_rh_ly = events_to_lilypond(events["p1_rh"], total_bars=TOTAL_BARS, add_legato_slurs=False, final_barline="||")
    p1_lh_ly = events_to_lilypond(events["p1_lh"], total_bars=TOTAL_BARS, add_legato_slurs=False, final_barline="||")
    p2_rh_ly = events_to_lilypond(events["p2_rh"], total_bars=TOTAL_BARS, add_legato_slurs=False, final_barline="||")
    p2_lh_ly = events_to_lilypond(events["p2_lh"], total_bars=TOTAL_BARS, add_legato_slurs=False, final_barline="||")

    staves = [
        render_staff(vibe_ly, name="Vibraphone", short_name="Vib.", midi_instrument="vibraphone", clef="treble"),
        render_staff(gtr_ly, name="Electric Guitar (dist.)", short_name="E. Gtr.", midi_instrument="distortion guitar", clef="treble"),
        render_piano_staff(p1_rh_ly, p1_lh_ly, name="Piano I", short_name="Pno. I"),
        render_piano_staff(p2_rh_ly, p2_lh_ly, name="Piano II", short_name="Pno. II"),
    ]

    header = render_header(
        title="Phase Ignition",
        subtitle="Minimalist Study for Two Pianos, Vibraphone, and Electric Guitar",
        composer="Sebastian Adams",
        date=meta.get("date", "2026-11-27"),
        model=(meta.get("ai") or {}).get("model", "gemini-2.5-pro"),
        instrumentation="2 Pianos, Vibraphone, Electric Guitar (dist.)",
        copyright_text=UNLICENSE_COPYRIGHT,
        tagline=UNLICENSE_COPYRIGHT,
    )
    score_ly = render_score(staves=[render_staff_group(staves, group_type="StaffGroup")], header=header)
    write_lilypond(piece_root / "score.ly", score_ly)
    print(f"Generated {piece_root / 'score.ly'} ({TOTAL_BARS} bars at 4={TEMPO_BPM} = 360.0s)")


if __name__ == "__main__":
    main()
