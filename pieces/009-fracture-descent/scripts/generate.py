"""Algorithmic generator for Piece 009: Fracture Descent.

Scored for Piano Trio (Violin, Violoncello, Piano).
Tempo: Agitato, feroce (4 = 120 BPM, 4/4) -> 60 bars = 240 beats = 120.0s (2:00).
Grid: 16 semiquaver ticks per bar -> 960 ticks (0..959).

Compositional system:
- Descending semitone key centre across 12 pitch classes (80 ticks / 5 bars per semitone):
  C# -> C -> B -> Bb -> A -> Ab -> G -> F# -> F -> E -> Eb -> D.
- Dynamic pitch spread (ambitus) constrained strictly to [2.0, 6.0] semitones
  (tone to augmented fourth), expanding to 6.0 across the Bar 57-58 climax.
- Coprime algorithmic phasing schedules across Violin, Violoncello, Piano RH, and Piano LH
  that drift continuously while converging dead-on at key alignment ticks:
  tick 304 (m. 20), tick 624 (m. 40), tick 896 (m. 57 climax), and tick 944 (m. 60 final stinger).
- Piano RH: very high (C6-Bb7) staccato downward chromatic glissandi.
- Violin & Cello: harshly bowed 24-EDO quarter-tone glissandi with \\glissando slides.
- Piano LH: low intense staccato chords always containing an octave (12) or ninth (13/14).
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
    render_piano_staff,
    render_score,
    render_staff,
    render_staff_group,
    write_lilypond,
)
from vibe_lib.rhythm import NoteEvent, events_to_lilypond

TEMPO_BPM = 120
BEATS_PER_BAR = 4
TOTAL_BARS = 60
TOTAL_TICKS = TOTAL_BARS * 16  # 960 semiquaver ticks = 120.0s

ALIGNMENT_TICKS = (304, 624, 896, 944)  # m.20, m.40, m.57 climax, m.60 final stinger

# Coprime phasing period cycles per segment for each part
SEGMENT_BOUNDS = (
    (0, 304),
    (304, 624),
    (624, 896),
    (896, 944),
)

PHASE_PERIODS: dict[str, tuple[tuple[int, ...], ...]] = {
    "piano_rh": (
        (11, 10, 9, 11, 8),
        (9, 8, 11, 7, 9),
        (7, 9, 6, 8, 7),
        (6, 5, 6, 5),
    ),
    "violin": (
        (13, 11, 15, 12),
        (11, 13, 9, 10),
        (9, 11, 8, 7),
        (8, 6, 7, 5),
    ),
    "cello": (
        (17, 13, 14, 11),
        (13, 11, 15, 9),
        (11, 8, 10, 7),
        (8, 7, 6, 5),
    ),
    "piano_lh": (
        (19, 17, 23, 15),
        (17, 13, 19, 11),
        (13, 11, 9, 10),
        (7, 6, 5, 6),
    ),
}


@dataclass
class GestureAudit:
    """Audit record for a single phased instrumental gesture."""

    part: str
    start_tick: int
    end_tick: int
    pitches: list[float]
    chords: list[tuple[int, ...]]
    expected_spread: float


def key_center_pc(tick: int) -> int:
    """Return the descending semitone key centre pitch class (C#=1 down to D=2)."""
    step = min(11, max(0, tick // 80))  # 5 bars (80 ticks) per semitone across 60 bars
    return (1 - step) % 12


def pitch_spread(tick: int) -> float:
    """Return active ambitus in [2.0, 6.0] semitones quantized to 0.5 semitones."""
    if 896 <= tick < 960:
        return 6.0  # Full augmented fourth (tritone) climax
    progress = max(0.0, min(1.0, tick / 896.0))
    # Undulating expansion from tone (2.0) toward augmented fourth (6.0)
    wave = 0.5 - 0.5 * math.cos(progress * 5.0 * math.pi)
    base = 2.0 + 2.2 * progress + 1.8 * wave
    clamped = max(2.0, min(6.0, base))
    return round(clamped * 2.0) / 2.0


def build_phased_starts(t_start: int, t_end: int, periods: tuple[int, ...]) -> list[int]:
    """Generate drifting coprime tick onsets in [t_start, t_end) landing cleanly before t_end."""
    starts: list[int] = [t_start]
    cur = t_start
    idx = 0
    while True:
        step = periods[idx % len(periods)]
        nxt = cur + step
        # Ensure we neither overshoot t_end nor leave an awkwardly tiny (< 4 tick) tail before alignment
        if nxt >= t_end:
            break
        if t_end - nxt < 4:
            break
        starts.append(nxt)
        cur = nxt
        idx += 1
    return starts


def _all_segment_starts(part: str) -> list[tuple[int, int]]:
    """Return list of (start_tick, next_tick_limit) across all 4 segments for `part`."""
    out: list[tuple[int, int]] = []
    for seg_idx, (s_start, s_end) in enumerate(SEGMENT_BOUNDS):
        starts = build_phased_starts(s_start, s_end, PHASE_PERIODS[part][seg_idx])
        for k, st in enumerate(starts):
            nxt = starts[k + 1] if k + 1 < len(starts) else s_end
            out.append((st, nxt))
    # Final unison convergence stinger at tick 944 (m.60 beat 1)
    out.append((944, 948))
    return out


def _dynamic_for_tick(tick: int, is_alignment: bool) -> str:
    if tick >= 896:
        return "fff"
    if is_alignment:
        return "ff" if tick >= 600 else "f"
    if tick < 200:
        return "mf"
    if tick < 520:
        return "f"
    return "ff"


def _emit_piano_rh_gesture(
    start_tick: int,
    next_tick: int,
    events: list[NoteEvent],
    audits: list[GestureAudit],
    last_dyn: list[str | None],
) -> None:
    """Emit a very high staccato downward chromatic glissando in Piano RH."""
    pc = key_center_pc(start_tick)
    spread = pitch_spread(start_tick)
    int_spread = max(2, min(6, int(round(spread))))
    top_pc = (pc + int_spread) % 12
    top = 96 + top_pc
    while top > 106:
        top -= 12
    while top - int_spread < 84:
        top += 12

    pitches = [float(top - i) for i in range(int_spread + 1)]
    gap = next_tick - start_tick
    # Choose 32nd-note burst when climax or tight gap; otherwise semiquaver cascade
    use_32nd = (start_tick >= 864) or (len(pitches) >= gap)
    step_dur = Fraction(1, 8) if use_32nd else Fraction(1, 4)

    is_align = start_tick in ALIGNMENT_TICKS
    dyn = _dynamic_for_tick(start_tick, is_align)

    for idx, p in enumerate(pitches):
        beat = Fraction(start_tick, 4) + idx * step_dur
        if beat >= Fraction(next_tick, 4):
            break
        emit_dyn = dyn if (idx == 0 and dyn != last_dyn[0]) else None
        if emit_dyn:
            last_dyn[0] = emit_dyn
        artic = "->-." if idx == 0 else "-."
        events.append(
            NoteEvent(
                start_beat=beat,
                duration_beats=step_dur,
                midi=p,
                dynamic=emit_dyn,
                articulation=artic,
            )
        )

    audits.append(GestureAudit("piano_rh", start_tick, next_tick, pitches, [], float(int_spread)))


def _emit_string_gesture(
    part: str,
    start_tick: int,
    next_tick: int,
    gesture_idx: int,
    events: list[NoteEvent],
    audits: list[GestureAudit],
    last_dyn: list[str | None],
) -> None:
    """Emit a harshly bowed 24-EDO microtonal glissando gesture for Violin or Violoncello."""
    pc = key_center_pc(start_tick)
    spread = pitch_spread(start_tick)

    if part == "violin":
        base = 64 + ((pc - 4) % 12)  # E4..Eb5 (top <= 75+6 = 81)
    else:
        base = 38 + ((pc - 2) % 12)  # D2..C#3 (top <= 49+6 = 55)

    # Quarter-tone sweep spanning exact [base, base + spread]
    qt_steps = max(4, int(round(spread * 2)))  # number of 0.5-semitone increments
    gap = next_tick - start_tick
    # Reserve 1 tick breath unless final stinger
    avail_ticks = gap if start_tick == 944 else max(3, gap - 1)

    # Build microtonal contour within [base, base + spread] hitting both boundaries
    if gesture_idx % 2 == 0:
        # Ascending microtonal surge (hits base and base+spread)
        raw_offsets = [round((spread * i / (avail_ticks - 1)) * 2.0) / 2.0 for i in range(avail_ticks)]
    else:
        # Jagged microtonal slide up then wrenching quarter-tone drop back to base
        mid = max(1, avail_ticks // 2)
        up = [round((spread * i / mid) * 2.0) / 2.0 for i in range(mid + 1)]
        down = [round((spread * (1.0 - (j + 1) / max(1, avail_ticks - 1 - mid))) * 2.0) / 2.0 for j in range(avail_ticks - 1 - mid)]
        raw_offsets = up + down

    # Ensure at least one genuine quarter-tone (.5) step when possible
    if all(abs(o - round(o)) < 1e-6 for o in raw_offsets) and len(raw_offsets) >= 3:
        raw_offsets[1] = round((raw_offsets[0] + 0.5) * 2.0) / 2.0
        if raw_offsets[1] > spread:
            raw_offsets[1] = spread - 0.5

    pitches = [float(base) + off for off in raw_offsets]
    is_align = start_tick in ALIGNMENT_TICKS
    dyn = _dynamic_for_tick(start_tick, is_align)

    gesture_events: list[NoteEvent] = []
    for idx, p in enumerate(pitches):
        t_cur = start_tick + idx
        crosses_bar = (t_cur // 16) != (t_cur // 16)  # single semiquaver never crosses a barline
        has_next_diff = (idx < len(pitches) - 1) and (abs(pitches[idx + 1] - p) > 1e-6) and not crosses_bar

        emit_dyn = dyn if (idx == 0 and dyn != last_dyn[0]) else None
        if emit_dyn:
            last_dyn[0] = emit_dyn

        if idx == 0 and has_next_diff:
            artic = "->\\glissando"
        elif has_next_diff:
            artic = "\\glissando"
        elif idx == 0:
            artic = "->"
        else:
            artic = None

        text = None
        if start_tick == 0 and idx == 0:
            text = "sul pont., molto marc."
        elif start_tick == 896 and idx == 0:
            text = "feroce"

        gesture_events.append(
            NoteEvent(
                start_beat=Fraction(t_cur, 4),
                duration_beats=Fraction(1, 4),
                midi=p,
                dynamic=emit_dyn,
                articulation=artic,
                text=text,
            )
        )

    if len(gesture_events) >= 3 and start_tick < 896:
        gesture_events[0].hairpin = "<" if gesture_idx % 2 == 0 else ">"
        gesture_events[-1].hairpin = "!"

    events.extend(gesture_events)
    audits.append(GestureAudit(part, start_tick, next_tick, pitches, [], spread))


def _emit_piano_lh_chord(
    start_tick: int,
    next_tick: int,
    chord_idx: int,
    events: list[NoteEvent],
    audits: list[GestureAudit],
    last_dyn: list[str | None],
) -> None:
    """Emit an intense low staccato chord in Piano LH containing an octave or ninth."""
    pc = key_center_pc(start_tick)
    root = 24 + pc  # C1 (24) .. B1 (35)
    is_align = start_tick in ALIGNMENT_TICKS

    if is_align or start_tick >= 896:
        # Monumental octave + 9th strike on convergence points & climax
        chord = (root, root + 12, root + (13 if chord_idx % 2 == 0 else 14))
    else:
        voicing_type = chord_idx % 5
        if voicing_type == 0:
            chord = (root, root + 12)       # octave
        elif voicing_type == 1:
            chord = (root, root + 13)       # minor 9th
        elif voicing_type == 2:
            chord = (root, root + 14)       # major 9th
        elif voicing_type == 3:
            chord = (root, root + 12, root + 13)
        else:
            chord = (root, root + 12, root + 14)

    dyn = "fff" if (is_align or start_tick >= 800) else "ff"
    emit_dyn = dyn if dyn != last_dyn[0] else None
    if emit_dyn:
        last_dyn[0] = emit_dyn

    dur = Fraction(1, 2) if (next_tick - start_tick >= 4 and chord_idx % 3 == 0) else Fraction(1, 4)
    events.append(
        NoteEvent(
            start_beat=Fraction(start_tick, 4),
            duration_beats=dur,
            midi=chord,
            dynamic=emit_dyn,
            articulation="->-.",
        )
    )
    audits.append(GestureAudit("piano_lh", start_tick, next_tick, [], [chord], pitch_spread(start_tick)))


def generate_all() -> tuple[dict[str, list[NoteEvent]], dict[str, list[GestureAudit]]]:
    """Build all 4 instrumental streams and gesture audit records."""
    events: dict[str, list[NoteEvent]] = {k: [] for k in ("violin", "cello", "piano_rh", "piano_lh")}
    audits: dict[str, list[GestureAudit]] = {k: [] for k in ("violin", "cello", "piano_rh", "piano_lh")}
    last_dyn: dict[str, list[str | None]] = {k: [None] for k in events}

    for idx, (st, nxt) in enumerate(_all_segment_starts("piano_rh")):
        _emit_piano_rh_gesture(st, nxt, events["piano_rh"], audits["piano_rh"], last_dyn["piano_rh"])

    for idx, (st, nxt) in enumerate(_all_segment_starts("violin")):
        _emit_string_gesture("violin", st, nxt, idx, events["violin"], audits["violin"], last_dyn["violin"])

    for idx, (st, nxt) in enumerate(_all_segment_starts("cello")):
        _emit_string_gesture("cello", st, nxt, idx, events["cello"], audits["cello"], last_dyn["cello"])

    for idx, (st, nxt) in enumerate(_all_segment_starts("piano_lh")):
        _emit_piano_lh_chord(st, nxt, idx, events["piano_lh"], audits["piano_lh"], last_dyn["piano_lh"])

    return events, audits


def verify_invariants(
    events: dict[str, list[NoteEvent]],
    audits: dict[str, list[GestureAudit]],
) -> dict[str, object]:
    """Verify every rhythmic, phasing, registral, microtonal, and harmonic invariant."""
    # 1. Descending semitone key centre spans all 12 pitch classes C# (1) -> D (2)
    pcs = [key_center_pc(b * 80) for b in range(12)]
    assert pcs == [1, 0, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2], f"Unexpected key centres: {pcs}"

    # 2. Pitch spread stays strictly inside [2.0, 6.0] and spans full range
    spreads = [pitch_spread(t) for t in range(TOTAL_TICKS)]
    assert min(spreads) == 2.0 and max(spreads) == 6.0

    # 3. Verify non-overlapping NoteEvents and alignment points across all 4 parts
    start_sets: dict[str, set[int]] = {}
    for part, evs in events.items():
        prev_end = Fraction(0)
        for ev in evs:
            assert ev.start_beat >= prev_end, f"{part} overlapping event at {ev.start_beat}"
            assert ev.start_beat + ev.duration_beats <= Fraction(TOTAL_BARS * 4)
            prev_end = ev.start_beat + ev.duration_beats
        start_sets[part] = {a.start_tick for a in audits[part]}
        for align in ALIGNMENT_TICKS:
            assert align in start_sets[part], f"{part} missed alignment tick {align}"

    # Verify parts drift out of phase between alignment points
    common_all = set.intersection(*(start_sets[p] for p in start_sets))
    off_anchor_common = common_all - set(ALIGNMENT_TICKS) - {0}
    assert len(off_anchor_common) <= 3, f"Too many accidental 4-part alignments: {sorted(off_anchor_common)}"

    # 4. Piano RH high register (>= 84), downward, staccato, ambitus in [2, 6]
    for aud in audits["piano_rh"]:
        assert all(p >= 84.0 for p in aud.pitches), f"Piano RH dropped below C6: {aud.pitches}"
        assert all(aud.pitches[i] > aud.pitches[i + 1] for i in range(len(aud.pitches) - 1))
        span = max(aud.pitches) - min(aud.pitches)
        assert 2.0 <= span <= 6.0, f"Piano RH ambitus {span} outside [2, 6]"

    # 5. Violin & Cello microtonal quarter-tones & ambitus in [2.0, 6.0]
    qt_count = 0
    for part in ("violin", "cello"):
        for aud in audits[part]:
            span = max(aud.pitches) - min(aud.pitches)
            assert 2.0 <= span <= 6.0, f"{part} ambitus {span} outside [2, 6]"
            qt_count += sum(1 for p in aud.pitches if abs(p - round(p)) > 1e-6)
    assert qt_count > 200, f"Expected substantial microtonality, got {qt_count}"

    # 6. Piano LH low intense staccato chords always with octave (12) or ninth (13/14)
    lh_chords = 0
    for aud in audits["piano_lh"]:
        for ch in aud.chords:
            lh_chords += 1
            assert ch[0] <= 46
            intervals = {b - a for i, a in enumerate(ch) for b in ch[i + 1:]}
            assert intervals & {12, 13, 14}, f"LH chord {ch} lacks octave or 9th"

    total_notes = sum(len(evs) for evs in events.values())
    return {
        "total_events": total_notes,
        "quarter_tone_notes": qt_count,
        "lh_chords": lh_chords,
        "off_anchor_4part_syncs": len(off_anchor_common),
    }


def main() -> None:
    events, audits = generate_all()
    stats = verify_invariants(events, audits)

    piece_root = Path(__file__).resolve().parent.parent
    meta = json.loads((piece_root / "metadata.json").read_text(encoding="utf-8"))

    vln_ly = events_to_lilypond(
        events["violin"],
        total_bars=TOTAL_BARS,
        beats_per_bar=BEATS_PER_BAR,
        prefer_flats=True,
        tempo_mark=f'\\tempo "Agitato, feroce" 4 = {TEMPO_BPM}',
        add_legato_slurs=False,
        final_barline="||",
    )
    vc_ly = events_to_lilypond(
        events["cello"],
        total_bars=TOTAL_BARS,
        beats_per_bar=BEATS_PER_BAR,
        prefer_flats=True,
        add_legato_slurs=False,
        final_barline="||",
    )
    pno_rh_ly = events_to_lilypond(
        events["piano_rh"],
        total_bars=TOTAL_BARS,
        beats_per_bar=BEATS_PER_BAR,
        prefer_flats=True,
        add_legato_slurs=False,
        final_barline="||",
    )
    pno_lh_ly = events_to_lilypond(
        events["piano_lh"],
        total_bars=TOTAL_BARS,
        beats_per_bar=BEATS_PER_BAR,
        prefer_flats=True,
        add_legato_slurs=False,
        final_barline="||",
    )

    staves = [
        render_staff(vln_ly, name="Violin", short_name="Vln.", midi_instrument="violin", clef="treble"),
        render_staff(vc_ly, name="Violoncello", short_name="Vc.", midi_instrument="cello", clef="bass"),
        render_piano_staff(pno_rh_ly, pno_lh_ly, name="Piano", short_name="Pno."),
    ]

    header = render_header(
        title=meta.get("title", "Fracture Descent"),
        subtitle=meta.get("subtitle", "Phasing Study for Piano Trio"),
        composer="Sebastian Adams",
        date=meta.get("date", "2026-11-30"),
        model=(meta.get("ai") or {}).get("model", "gemini-2.5-pro"),
        instrumentation=meta.get("instrumentation", "Violin, Violoncello, Piano"),
        copyright_text=UNLICENSE_COPYRIGHT,
        tagline=UNLICENSE_COPYRIGHT,
    )
    score_ly = render_score(staves=[render_staff_group(staves, group_type="StaffGroup")], header=header)
    write_lilypond(piece_root / "score.ly", score_ly)
    print(f"Generated {piece_root / 'score.ly'} | stats={stats}")


if __name__ == "__main__":
    main()
