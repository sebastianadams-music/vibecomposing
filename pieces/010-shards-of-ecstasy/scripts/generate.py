#!/usr/bin/env python3
"""Generator for Piece 010: Shards of Ecstasy (Piano Trio).

Formal architecture (60 bars of 4/4 at 4 = 120 BPM = 120.0s, 960 semiquaver ticks):
- Alternating block schedule across 22 blocks (11 "G" phasing glissando blocks
  progressively contracting from 10 bars down to 1 bar; 11 short "M" Messiaenic
  chord interjections of 1-2 bars occurring with accelerating frequency).
- Material 1 ("G"): Coprime algorithmic phasing across Piano RH (very high
  staccato downward glissandi >= C6), Violin & Cello (harshly bowed 24-EDO
  microtonal glissandi with dynamic hairpins), and Piano LH (intermittent low
  intense staccato chords containing an octave or ninth), locking onto key
  convergence ticks (240, 304, 496, 608, 896, 944) while drifting otherwise.
- Material 2 ("M"): Ecstatic fast chordal interjections driven by a persistent
  17 x 11 non-repeating isorhythmic pair (187-chord cycle; < 187 total chords)
  drawn from Messiaen Modes 2 and 3, paired with Piano LH octave/ninth stabs.
- Tonality: Key center descends chromatically semitone-by-semitone every 5 bars
  (C# -> D across all 12 pitch classes); algorithmic pitch spread modulates in
  [2.0, 6.0] semitones (tone to augmented fourth), peaking across mm. 55-60.
"""

from __future__ import annotations

import itertools
import math
import sys
from fractions import Fraction
from pathlib import Path

# Allow running standalone via `PYTHONPATH=shared/python` or directly via uv
REPO_ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(REPO_ROOT / "shared" / "python"))

from vibe_lib.lily import (  # noqa: E402
    UNLICENSE_COPYRIGHT,
    render_header,
    render_piano_staff,
    render_score,
    render_staff,
    render_staff_group,
    write_lilypond,
)
from vibe_lib.rhythm import NoteEvent, events_to_lilypond  # noqa: E402

PIECE_DIR = Path(__file__).resolve().parent.parent
SCORE_PATH = PIECE_DIR / "score.ly"

TOTAL_BARS = 60
BEATS_PER_BAR = 4
TICKS_PER_BAR = 16
TOTAL_TICKS = TOTAL_BARS * TICKS_PER_BAR  # 960 semiquaver ticks = 120.0s at 4 = 120
TICK_DUR = Fraction(1, 4)

# Alternating ("G" = Phasing Glissandi, "M" = Messiaenic Ecstatic Chords)
BLOCK_SCHEDULE: tuple[tuple[str, int], ...] = (
    ("G", 10), ("M", 1),   # mm. 1-11   (ticks 0..176)
    ("G", 8),  ("M", 1),   # mm. 12-20  (ticks 176..320; Convergence #1 at 304)
    ("G", 7),  ("M", 1),   # mm. 21-28  (ticks 320..448)
    ("G", 5),  ("M", 1),   # mm. 29-34  (ticks 448..544)
    ("G", 4),  ("M", 2),   # mm. 35-40  (ticks 544..640; Convergence #2 at 608)
    ("G", 3),  ("M", 1),   # mm. 41-44  (ticks 640..704)
    ("G", 3),  ("M", 1),   # mm. 45-48  (ticks 704..768)
    ("G", 2),  ("M", 1),   # mm. 49-51  (ticks 768..816)
    ("G", 2),  ("M", 1),   # mm. 52-54  (ticks 816..864)
    ("G", 2),  ("M", 2),   # mm. 55-58  (ticks 864..928; Climax Convergence #3 at 896)
    ("G", 1),  ("M", 1),   # mm. 59-60  (ticks 928..960; Final Stinger at 944 + cutoff)
)

# Simultaneous multi-part phasing convergences (internal G alignments + structural M peaks)
INTERNAL_G_CONVERGENCES = frozenset({240, 496})
STRUCTURAL_CONVERGENCES = frozenset({304, 608, 896, 944})
ALL_CONVERGENCES = INTERNAL_G_CONVERGENCES | STRUCTURAL_CONVERGENCES

# Messiaen's Modes of Limited Transposition (semitone sets relative to key_center)
MODE_2 = (0, 1, 3, 4, 6, 7, 9, 10)        # Octatonic
MODE_3 = (0, 2, 3, 4, 6, 7, 8, 10, 11)    # 9-note symmetrical mode

# Non-repeating 17-chord Color x 11-duration Talea (gcd(17, 11) = 1 -> 187 unique states)
MESSIAEN_COLOR: tuple[tuple[str, tuple[int, ...], str], ...] = (
    ("M2", (0, 1, 4, 6), "ff"),
    ("M3", (0, 2, 4, 6), "ff"),
    ("M2", (0, 3, 4, 6), "f"),
    ("M3", (0, 2, 3, 6), "ff"),
    ("M2", (0, 1, 3, 6), "fff"),
    ("M3", (0, 3, 4, 6), "f"),
    ("M2", (0, 1, 4), "ff"),
    ("M3", (0, 2, 6), "fff"),
    ("M2", (0, 3, 6), "ff"),
    ("M3", (0, 4, 6), "ff"),
    ("M2", (0, 1, 3), "f"),
    ("M3", (0, 2, 3, 4), "ff"),
    ("M2", (0, 1, 4, 6), "fff"),
    ("M3", (0, 2, 4), "f"),
    ("M2", (0, 1, 6), "ff"),
    ("M3", (0, 3, 6), "fff"),
    ("M2", (0, 4, 6), "ff"),
)

# Jagged fast Talea in semiquaver ticks (mean ~ 1.73 ticks -> ~129 total M chords < 187)
MESSIAEN_TALEA: tuple[int, ...] = (1, 2, 1, 2, 3, 1, 1, 2, 1, 3, 2)

# Coprime phrasing period tables inside "G" blocks
VOICE_PHASING_CONFIG: dict[str, tuple[tuple[int, ...], int]] = {
    "piano_rh": ((7, 5, 6, 5), 0),
    "violin": ((11, 8, 9, 7), 1),
    "cello": ((13, 10, 11, 8), 2),
    "piano_lh": ((17, 14, 13, 11), 3),
}

LH_OCTAVE_NINTH_VOICINGS: tuple[tuple[int, ...], ...] = (
    (0, 12),
    (0, 13),
    (0, 14),
    (0, 7, 13),
    (0, 6, 12, 14),
    (0, 12, 14),
    (0, 7, 14),
)


def key_center_pc(tick: int) -> int:
    """Return pitch class (0-11), descending chromatically every 5 bars (C# -> D)."""
    clamped = max(0, min(TOTAL_TICKS - 1, tick))
    step = clamped // (5 * TICKS_PER_BAR)  # 0..11 across 60 bars
    return (1 - step) % 12


def pitch_spread(tick: int) -> float:
    """Return ambitus in [2.0, 6.0] semitones quantized to 0.5, climaxing in mm. 55-60."""
    clamped = max(0, min(TOTAL_TICKS - 1, tick))
    if clamped >= 864:
        return 6.0
    if clamped == 0:
        return 2.0
    progress = clamped / 864.0
    base = 2.0 + 2.6 * (progress ** 1.15)
    wave = 1.4 * (0.5 - 0.5 * math.cos(2.0 * math.pi * clamped / 192.0))
    raw = max(2.0, min(6.0, base + wave))
    return round(raw * 2.0) / 2.0


def build_blocks() -> list[tuple[str, int, int, int]]:
    """Expand BLOCK_SCHEDULE into (kind, block_idx, start_tick, end_tick)."""
    blocks: list[tuple[str, int, int, int]] = []
    cur = 0
    for idx, (kind, bars) in enumerate(BLOCK_SCHEDULE):
        end = cur + bars * TICKS_PER_BAR
        blocks.append((kind, idx, cur, end))
        cur = end
    assert cur == TOTAL_TICKS, f"Schedule must total {TOTAL_TICKS} ticks, got {cur}"
    return blocks


def _append_rest_ticks(events: list[NoteEvent], start_tick: int, end_tick: int) -> None:
    """Fill [start_tick, end_tick) with barline-aligned rests."""
    cur = start_tick
    while cur < end_tick:
        next_bar = ((cur // TICKS_PER_BAR) + 1) * TICKS_PER_BAR
        seg_end = min(end_tick, next_bar)
        events.append(
            NoteEvent(
                start_beat=Fraction(cur, 4),
                duration_beats=Fraction(seg_end - cur, 4),
                midi=None,
            )
        )
        cur = seg_end


def _build_g_onsets(
    voice: str,
    block_idx: int,
    start_tick: int,
    end_tick: int,
) -> list[int]:
    """Generate coprime phased onset ticks inside a "G" block, locking at key alignments."""
    periods, base_offset = VOICE_PHASING_CONFIG[voice]
    aligns = sorted(t for t in INTERNAL_G_CONVERGENCES if start_tick <= t < end_tick)
    onsets: list[int] = []

    offset = 0 if start_tick in aligns else (base_offset + block_idx) % 5
    cur = start_tick + offset
    step_idx = block_idx

    while cur < end_tick:
        # Snap to any alignment tick cleanly without crowding
        for a in aligns:
            if cur <= a < cur + 4:
                cur = a
                break
            if onsets and onsets[-1] < a < cur:
                # We jumped past an alignment; insert it if far enough from prev onset
                if a - onsets[-1] >= 4:
                    onsets.append(a)
                else:
                    onsets[-1] = a
                break

        if cur >= end_tick:
            break
        if not onsets or cur > onsets[-1]:
            onsets.append(cur)

        period = periods[step_idx % len(periods)]
        # Accelerate slightly toward the climax in later G blocks
        if block_idx >= 12 and period > 5:
            period = max(4, period - 2)
        cur += period
        step_idx += 1

    # Ensure every internal convergence inside this G block is strictly present with clearance
    for a in aligns:
        onsets = [x for x in onsets if x == a or abs(x - a) >= 5]
        if a not in onsets:
            onsets.append(a)
    onsets.sort()
    return [x for x in onsets if start_tick <= x < end_tick]


def _clamp_piano_rh_pitch(pitch: int) -> int:
    """Keep Piano RH strictly in high register >= 84 (C6..B7)."""
    while pitch < 84:
        pitch += 12
    while pitch > 107:
        pitch -= 12
    return pitch


def _make_piano_rh_gliss_pitches(tick: int, n_steps: int, idx: int) -> list[int]:
    """Build strictly downward chromatic glissando within pitch_spread(tick), >= 84."""
    spread_int = max(2, min(6, int(round(pitch_spread(tick)))))
    kc = key_center_pc(tick)
    base_top = 92 + kc + (5 if tick >= 768 else 0)
    top = _clamp_piano_rh_pitch(base_top + (idx % 3))
    if top - spread_int < 84:
        top = 84 + spread_int

    n_steps = max(2, min(n_steps, spread_int + 1))
    if n_steps == spread_int + 1:
        pitches = [top - i for i in range(n_steps)]
    else:
        pitches = [top - round(i * spread_int / (n_steps - 1)) for i in range(n_steps)]
        # Ensure strictly descending
        for i in range(1, len(pitches)):
            if pitches[i] >= pitches[i - 1]:
                pitches[i] = pitches[i - 1] - 1
    assert min(pitches) >= 84 and pitches[0] - pitches[-1] <= 6
    return pitches


def _make_string_microtonal_gliss_pitches(
    instrument: str,
    tick: int,
    n_steps: int,
    idx: int,
) -> list[float]:
    """Build 24-EDO quarter-tone glissando with no adjacent repeats inside pitch_spread."""
    spread = pitch_spread(tick)
    kc = key_center_pc(tick)
    if instrument == "violin":
        floor_base = 64 + kc + (4 if tick >= 768 else 0)  # E4..A5 range
        while floor_base + spread > 81:
            floor_base -= 12
        while floor_base < 64:
            floor_base += 12
    else:
        floor_base = 38 + kc + (2 if tick >= 768 else 0)  # D2..G3 range
        while floor_base + spread > 55:
            floor_base -= 12
        while floor_base < 38:
            floor_base += 12

    floor_p = float(floor_base)
    top_p = floor_p + spread
    n_steps = max(3, n_steps)

    # Pick an inflection shape so every note differs from its neighbor and touches ambitus
    shape = idx % 3
    raw: list[float] = []
    for k in range(n_steps):
        u = k / (n_steps - 1)
        if shape == 0:
            val = floor_p + spread * math.sin(math.pi * u)
        elif shape == 1:
            val = floor_p + spread * u
        else:
            val = top_p - spread * u
        # Microtonal inflection bias toward quarter-tone center steps
        if 0 < k < n_steps - 1 and abs((val * 2.0) - round(val * 2.0)) < 0.2:
            val += 0.5 if (k % 2 == 1) else -0.5
        q = round(max(floor_p, min(top_p, val)) * 2.0) / 2.0
        raw.append(q)

    # Guarantee hits on both bounds when n_steps >= 3 so ambitus == spread
    if shape == 0 and n_steps >= 3:
        raw[0] = floor_p
        raw[n_steps // 2] = top_p
        raw[-1] = floor_p
    elif shape == 1:
        raw[0] = floor_p
        raw[-1] = top_p
    else:
        raw[0] = top_p
        raw[-1] = floor_p

    # Eliminate consecutive identical pitches so LilyPond \glissando always has a target
    for k in range(1, n_steps):
        if raw[k] == raw[k - 1]:
            candidate_up = raw[k] + 0.5
            candidate_down = raw[k] - 0.5
            if k < n_steps - 1:
                raw[k] = candidate_up if candidate_up <= top_p else candidate_down
            else:
                raw[k - 1] = candidate_down if candidate_down >= floor_p else candidate_up
                if k >= 2 and raw[k - 1] == raw[k - 2]:
                    raw[k - 1] = floor_p + 0.5 if floor_p + 0.5 != raw[k] else top_p - 0.5
    return raw


def _piano_lh_chord(tick: int, chord_idx: int, in_messiaen: bool = False) -> tuple[int, ...]:
    """Low intense Piano LH chord (root <= 46) always containing an octave (12) or ninth (13/14)."""
    root = 24 + key_center_pc(tick)  # C1 (24) .. B1 (35)
    pool = LH_OCTAVE_NINTH_VOICINGS[3:] if in_messiaen or tick >= 768 else LH_OCTAVE_NINTH_VOICINGS
    template = pool[chord_idx % len(pool)]
    return tuple(root + off for off in template)


def _messiaen_chord_notes(
    voice: str,
    tick: int,
    color_entry: tuple[str, tuple[int, ...], str],
    color_idx: int,
) -> tuple[int, ...]:
    """Build instrument-specific Messiaen Mode 2/3 chord strictly honoring pitch_spread."""
    mode_name, base_offsets, _ = color_entry
    mode = MODE_2 if mode_name == "M2" else MODE_3
    kc = key_center_pc(tick)
    max_span = max(2, min(6, int(round(pitch_spread(tick)))))

    # Candidate offsets inside [0, max_span] belonging to the active Messiaen mode
    valid = [x for x in mode if 0 < x <= max_span]
    if not valid:
        valid = [max_span]

    if voice == "piano_rh":
        shift = (color_idx % 2) if max_span >= 4 else 0
        root = 72 + kc + shift + (12 if (tick >= 704 and color_idx % 2 == 0) else 0)
        root = min(96, max(72, root))
        chosen = [0]
        for off in base_offsets:
            if 0 < off <= max_span and off not in chosen:
                chosen.append(off)
        for off in valid:
            if len(chosen) >= (2 if max_span <= 2 else 3):
                break
            if off not in chosen:
                chosen.append(off)
        if max_span not in chosen:
            chosen.append(max_span)
        chosen = sorted(set(chosen))
        return tuple(_clamp_piano_rh_pitch(root + x) for x in chosen) if root >= 84 else tuple(root + x for x in chosen)

    if voice == "violin":
        step_off = valid[color_idx % len(valid)] if (len(valid) > 1 and max_span >= 4) else 0
        root = 60 + kc + (step_off % 3) + (5 if tick >= 816 else 0)  # C4..F5
        while root > 74:
            root -= 12
        spans = [x for x in valid if 2 <= x <= max_span]
        top_off = spans[color_idx % len(spans)] if spans else max_span
        return (root, root + top_off)

    # Cello double-stop in [36, 54]
    step_off = valid[(color_idx + 1) % len(valid)] if (len(valid) > 1 and max_span >= 4) else 0
    root = 36 + kc + (step_off % 2)
    while root > 48:
        root -= 12
    spans = [x for x in valid if 2 <= x <= max_span]
    top_off = spans[(color_idx + 1) % len(spans)] if spans else max_span
    return (root, root + top_off)


def _g_dynamic_for_tick(tick: int) -> str:
    if tick < 240:
        return "mf"
    if tick < 544:
        return "f"
    if tick < 816:
        return "ff"
    return "fff"


def generate_parts() -> dict[str, list[NoteEvent]]:
    """Generate complete NoteEvent timelines for all 4 staves across all 60 bars."""
    blocks = build_blocks()
    parts: dict[str, list[NoteEvent]] = {
        "violin": [],
        "cello": [],
        "piano_rh": [],
        "piano_lh": [],
    }
    cursors = {v: 0 for v in parts}
    gesture_counts = {v: 0 for v in parts}

    # Persistent non-repeating Messiaen Color x Talea indices across ALL "M" blocks
    color_idx = 0
    talea_idx = 0
    m_chords_emitted = 0

    for kind, block_idx, b_start, b_end in blocks:
        if kind == "G":
            # 1) Piano RH: High staccato downward glissandi
            prh_onsets = _build_g_onsets("piano_rh", block_idx, b_start, b_end)
            for i, onset in enumerate(prh_onsets):
                limit = prh_onsets[i + 1] - 1 if i + 1 < len(prh_onsets) else b_end
                avail = min(limit, b_end) - onset
                if avail < 2:
                    continue
                if cursors["piano_rh"] < onset:
                    _append_rest_ticks(parts["piano_rh"], cursors["piano_rh"], onset)
                    cursors["piano_rh"] = onset
                pitches = _make_piano_rh_gliss_pitches(
                    onset, min(avail, 6), gesture_counts["piano_rh"]
                )
                dyn = _g_dynamic_for_tick(onset) if (i == 0 or onset in ALL_CONVERGENCES) else None
                for j, p in enumerate(pitches):
                    t = onset + j
                    txt = None
                    if onset in INTERNAL_G_CONVERGENCES and j == 0:
                        txt = "secco, align"
                    parts["piano_rh"].append(
                        NoteEvent(
                            start_beat=Fraction(t, 4),
                            duration_beats=TICK_DUR,
                            midi=p,
                            dynamic=dyn if j == 0 else None,
                            articulation="-.",
                            text=txt,
                        )
                    )
                cursors["piano_rh"] = onset + len(pitches)
                gesture_counts["piano_rh"] += 1
            if cursors["piano_rh"] < b_end:
                _append_rest_ticks(parts["piano_rh"], cursors["piano_rh"], b_end)
                cursors["piano_rh"] = b_end

            # 2) Violin & Cello: Harshly bowed 24-EDO microtonal glissandi
            for inst in ("violin", "cello"):
                onsets = _build_g_onsets(inst, block_idx, b_start, b_end)
                for i, onset in enumerate(onsets):
                    if cursors[inst] < onset:
                        _append_rest_ticks(parts[inst], cursors[inst], onset)
                        cursors[inst] = onset
                    limit = onsets[i + 1] - 1 if i + 1 < len(onsets) else b_end
                    avail = limit - onset
                    if avail < 3:
                        continue
                    n_steps = min(avail, 6 + (gesture_counts[inst] % 3))
                    pitches = _make_string_microtonal_gliss_pitches(
                        inst, onset, n_steps, gesture_counts[inst]
                    )
                    dyn = _g_dynamic_for_tick(onset) if (i == 0 or onset in ALL_CONVERGENCES) else None
                    hp_open = "<" if gesture_counts[inst] % 2 == 0 else ">"
                    phrase_txt = None
                    if i == 0 and block_idx in (0, 6, 12, 18):
                        phrase_txt = "molto sul pont., feroce"
                    elif onset in INTERNAL_G_CONVERGENCES:
                        phrase_txt = "crushed bow"

                    for j, p in enumerate(pitches):
                        t = onset + j
                        is_first = j == 0
                        is_last = j == len(pitches) - 1
                        if is_first:
                            art = r"->\glissando" if not is_last else "->"
                        elif not is_last:
                            art = r"\glissando"
                        else:
                            art = None
                        parts[inst].append(
                            NoteEvent(
                                start_beat=Fraction(t, 4),
                                duration_beats=TICK_DUR,
                                midi=p,
                                dynamic=dyn if is_first else None,
                                articulation=art,
                                hairpin=hp_open if is_first else ("!" if is_last else None),
                                text=phrase_txt if is_first else None,
                            )
                        )
                    cursors[inst] = onset + len(pitches)
                    gesture_counts[inst] += 1
                if cursors[inst] < b_end:
                    _append_rest_ticks(parts[inst], cursors[inst], b_end)
                    cursors[inst] = b_end

            # 3) Piano LH: Intermittent low intense staccato chords (octave/ninth)
            lh_onsets = _build_g_onsets("piano_lh", block_idx, b_start, b_end)
            for i, onset in enumerate(lh_onsets):
                if onset + 1 > b_end:
                    break
                if cursors["piano_lh"] < onset:
                    _append_rest_ticks(parts["piano_lh"], cursors["piano_lh"], onset)
                    cursors["piano_lh"] = onset
                chord = _piano_lh_chord(onset, gesture_counts["piano_lh"], in_messiaen=False)
                dyn = "fff" if onset >= 768 else "ff"
                parts["piano_lh"].append(
                    NoteEvent(
                        start_beat=Fraction(onset, 4),
                        duration_beats=TICK_DUR,
                        midi=chord,
                        dynamic=dyn if (i == 0 or onset in ALL_CONVERGENCES) else None,
                        articulation="-.",
                    )
                )
                cursors["piano_lh"] = onset + 1
                gesture_counts["piano_lh"] += 1
            if cursors["piano_lh"] < b_end:
                _append_rest_ticks(parts["piano_lh"], cursors["piano_lh"], b_end)
                cursors["piano_lh"] = b_end

        else:
            # Material 2 ("M"): Ecstatic fast Messiaen chords with persistent 17 x 11 series
            is_final_block = b_end == TOTAL_TICKS
            effective_end = b_end - 4 if is_final_block else b_end  # Abrupt cutoff at beat 4 of m. 60
            cur = b_start
            first_in_block = True

            while cur < effective_end:
                raw_dur = MESSIAEN_TALEA[talea_idx % len(MESSIAEN_TALEA)]
                # Tighten speed slightly during climax blocks
                if cur >= 800 and raw_dur == 3 and (talea_idx % 2 == 0):
                    raw_dur = 2
                dur = min(raw_dur, effective_end - cur)
                c_entry = MESSIAEN_COLOR[color_idx % len(MESSIAEN_COLOR)]
                base_dyn = "fff" if cur >= 800 else c_entry[2]

                for inst in ("violin", "cello", "piano_rh"):
                    if cursors[inst] < cur:
                        _append_rest_ticks(parts[inst], cursors[inst], cur)
                        cursors[inst] = cur
                    chord = _messiaen_chord_notes(inst, cur, c_entry, color_idx)
                    txt = None
                    if first_in_block and inst == "piano_rh":
                        txt = "ecstatico, brillante" if not is_final_block else "estatico, tutta forza!"
                    elif first_in_block and inst == "violin":
                        txt = "ord., non div."
                    art = "-^" if (first_in_block or dur >= 2 or cur >= 896) else "->"
                    parts[inst].append(
                        NoteEvent(
                            start_beat=Fraction(cur, 4),
                            duration_beats=Fraction(dur, 4),
                            midi=chord,
                            dynamic=base_dyn if first_in_block else None,
                            articulation=art,
                            text=txt,
                        )
                    )
                    cursors[inst] = cur + dur

                # Piano LH punctuates M blocks intermittently with low octave/ninth stabs
                strike_lh = first_in_block or dur >= 2 or cur >= 896 or (color_idx % 2 == 0)
                if strike_lh:
                    if cursors["piano_lh"] < cur:
                        _append_rest_ticks(parts["piano_lh"], cursors["piano_lh"], cur)
                        cursors["piano_lh"] = cur
                    lh_chord = _piano_lh_chord(cur, gesture_counts["piano_lh"], in_messiaen=True)
                    parts["piano_lh"].append(
                        NoteEvent(
                            start_beat=Fraction(cur, 4),
                            duration_beats=TICK_DUR,
                            midi=lh_chord,
                            dynamic="fff" if cur >= 800 else ("ff" if first_in_block else None),
                            articulation="-.",
                        )
                    )
                    cursors["piano_lh"] = cur + 1
                    gesture_counts["piano_lh"] += 1

                cur += dur
                color_idx += 1
                talea_idx += 1
                m_chords_emitted += 1
                first_in_block = False

            for inst in parts:
                if cursors[inst] < b_end:
                    _append_rest_ticks(parts[inst], cursors[inst], b_end)
                    cursors[inst] = b_end

    print(
        f"Generated Shards of Ecstasy: {m_chords_emitted} M-chords "
        f"(non-repeating cycle 17x11=187; used {m_chords_emitted}/187 states)"
    )
    return parts


def verify_invariants(parts: dict[str, list[NoteEvent]]) -> dict[str, int]:
    """Assert all musical, durational, range, pitch-spread, and LH constraints."""
    expected_beats = Fraction(TOTAL_BARS * BEATS_PER_BAR)

    # 1) Exact timeline coverage, no overlaps, no gaps, no open hairpins
    total_events = 0
    quarter_tone_notes = 0
    for name, evs in parts.items():
        pos = Fraction(0)
        hp_open = False
        for ev in evs:
            assert ev.start_beat == pos, f"{name}: expected beat {pos}, got {ev.start_beat}"
            assert ev.duration_beats > 0
            pos += ev.duration_beats
            if ev.midi is None:
                assert not hp_open, f"{name}: rest at beat {ev.start_beat} while hairpin open"
                continue
            total_events += 1
            if ev.hairpin in ("<", ">"):
                hp_open = True
            elif ev.hairpin == "!" or ev.dynamic is not None:
                hp_open = False
            pitches = ev.midi if isinstance(ev.midi, (tuple, list)) else (ev.midi,)
            for p in pitches:
                if abs((p % 1.0) - 0.5) < 1e-6:
                    quarter_tone_notes += 1
        assert pos == expected_beats, f"{name}: total beats {pos} != {expected_beats}"
        assert not hp_open, f"{name}: unterminated hairpin at end of score"

    assert quarter_tone_notes >= 100, f"Too few quarter-tone pitches: {quarter_tone_notes}"

    # 2) Key center traverses all 12 pitch classes descending semitone by semitone
    pcs = [key_center_pc(m * 5 * TICKS_PER_BAR) for m in range(12)]
    assert pcs == [1, 0, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2], f"Bad key centers: {pcs}"

    # 3) Pitch spread bounds [2.0, 6.0]
    spreads = [pitch_spread(t) for t in range(TOTAL_TICKS)]
    assert min(spreads) == 2.0 and max(spreads) == 6.0

    # 4) Piano RH in G blocks strictly >= 84
    blocks = build_blocks()
    g_ranges = [(s, e) for k, _, s, e in blocks if k == "G"]
    for ev in parts["piano_rh"]:
        if ev.midi is None:
            continue
        t = int(ev.start_beat * 4)
        if any(s <= t < e for s, e in g_ranges):
            pitches = ev.midi if isinstance(ev.midi, (tuple, list)) else (ev.midi,)
            assert all(p >= 84 for p in pitches), f"PRH G note < 84 at tick {t}: {pitches}"

    # 5) Piano LH chords always low (min <= 46) and contain octave (12) or ninth (13/14)
    lh_chords = 0
    for ev in parts["piano_lh"]:
        if ev.midi is None:
            continue
        pitches = sorted(ev.midi if isinstance(ev.midi, (tuple, list)) else (ev.midi,))
        assert min(pitches) <= 46, f"Piano LH too high: {pitches}"
        intervals = {b - a for a, b in itertools.combinations(pitches, 2)}
        assert intervals & {12, 13, 14}, f"Piano LH missing 8ve/9th: {pitches}"
        lh_chords += 1
    assert lh_chords >= 40, f"Too few Piano LH chords: {lh_chords}"

    # 6) Check convergence ticks hit simultaneously in all 4 parts
    onset_maps = {
        k: {int(ev.start_beat * 4) for ev in evs if ev.midi is not None}
        for k, evs in parts.items()
    }
    for conv in ALL_CONVERGENCES:
        for k in parts:
            assert conv in onset_maps[k], f"{k} missed convergence at tick {conv}"

    stats = {
        "total_events": total_events,
        "quarter_tone_notes": quarter_tone_notes,
        "lh_chords": lh_chords,
        "convergences": len(ALL_CONVERGENCES),
    }
    print(f"All invariants verified: {stats}")
    return stats


def render_piece() -> str:
    """Render full LilyPond score string for Piece 010."""
    parts = generate_parts()
    verify_invariants(parts)

    violin_ly = events_to_lilypond(
        parts["violin"],
        TOTAL_BARS,
        beats_per_bar=BEATS_PER_BAR,
        tempo_mark=r'\tempo "Ferocissimo ed ecstatico" 4 = 120',
        add_legato_slurs=False,
        final_barline="||",
    )
    cello_ly = events_to_lilypond(
        parts["cello"],
        TOTAL_BARS,
        beats_per_bar=BEATS_PER_BAR,
        add_legato_slurs=False,
        final_barline="||",
    )
    piano_rh_ly = events_to_lilypond(
        parts["piano_rh"],
        TOTAL_BARS,
        beats_per_bar=BEATS_PER_BAR,
        add_legato_slurs=False,
        final_barline="||",
    )
    piano_lh_ly = events_to_lilypond(
        parts["piano_lh"],
        TOTAL_BARS,
        beats_per_bar=BEATS_PER_BAR,
        add_legato_slurs=False,
        final_barline="||",
    )

    strings_group = render_staff_group(
        [
            render_staff(violin_ly, "Violin", short_name="Vln.", midi_instrument="violin", clef="treble"),
            render_staff(cello_ly, "Violoncello", short_name="Vc.", midi_instrument="cello", clef="bass"),
        ],
        group_type="StaffGroup",
    )
    piano_staff = render_piano_staff(
        piano_rh_ly,
        piano_lh_ly,
        name="Piano",
        short_name="Pno.",
        midi_instrument="acoustic grand",
    )

    header = render_header(
        title="Shards of Ecstasy",
        subtitle="Phasing Glissandi and Messiaenic Interjections for Piano Trio",
        composer="Sebastian Adams",
        date="2026-11-30",
        model="gemini-2.5-pro",
        instrumentation="Violin, Violoncello, Piano",
        copyright_text=UNLICENSE_COPYRIGHT,
        tagline=UNLICENSE_COPYRIGHT,
    )

    return render_score(
        staves=[strings_group, piano_staff],
        header=header,
        version="2.24.4",
        include_midi=True,
    )


def main() -> None:
    ly_text = render_piece()
    write_lilypond(SCORE_PATH, ly_text)
    print(f"Wrote {SCORE_PATH}")


if __name__ == "__main__":
    main()
