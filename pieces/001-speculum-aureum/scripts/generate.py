"""Algorithmic generator for Piece 001: Speculum Aureum (String Quartet).

Deterministic composition rules:
1. Palindromic core: each voice's base rhythmic proportion series is an exact
   palindrome derived from an irrational Sturmian/Beatty generator, and the
   pitch architecture uses the four symmetrical row forms P, I, R, and RI.
2. Golden-ratio macro-form: 108 bars at Andante (4 = 72 BPM) = 432 beats = 360.0s.
   Voice entry/exit windows and an asymmetric density envelope produce a single
   summit near bar 67 (~61.8%), followed by a dramatic tail-off to bar 108.
3. Four distinct timescales over partial windows of the piece:
   - Violoncello : bars  1-76  (timescale 1.618, slope 1/phi)
   - Viola       : bars 15-84  (timescale 1.272, slope sqrt(2)-1)
   - Violin II   : bars 31-92  (timescale 1.000, slope sqrt(3)-1)
   - Violin I    : bars 51-108 (timescale 0.786, slope sqrt(5)-2)
4. Sustained Beethoven Op. 132-inspired legato chorale texture (>= 1.5 beats/note).
5. Non-repeating master tone row P beginning and ending in pure F Lydian
   (inversionally self-dual around axis D4 = MIDI 62), progressively multiplied
   and modulated through Lydian regions (F -> C -> G -> D -> A) across its core:
   - Violin I   -> Prime (P)
   - Violin II  -> Inversion (I)
   - Viola      -> Retrograde (R)
   - Violoncello -> Retrograde Inversion (RI)
6. Dynamic arc shaped around the Golden Ratio summit and Op. 132 hush.
7. Two-tier prime-number silence grid (bars 1..108):
   - Every prime bar p silences the sounding note in one voice (p_idx % 4).
   - Every prime ending in 3 or 7 silences the sounding note in ALL active voices.
8. Exact 6:00 duration (360.0 seconds).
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
from vibe_lib.pitch import fold_to_range, invert_row, retrograde_row
from vibe_lib.rhythm import NoteEvent, events_to_lilypond
from vibe_lib.sequences import (
    GOLDEN_RATIO_POINT,
    PHI,
    fibonacci_word,
    golden_density_curve,
    palindromize,
    sieve_primes,
    sturmian_sequence,
    thue_morse,
)

TOTAL_BARS = 108
BEATS_PER_BAR = 4
TOTAL_BEATS = TOTAL_BARS * BEATS_PER_BAR  # 432 beats at 72 BPM = 360.0 s (6:00)
TEMPO_BPM = 72
AXIS_D4 = 62

# F Lydian pitch classes {F, G, A, B, C, D, E} — inversionally invariant around D!
_LYDIAN_OFFSETS = (0, 2, 4, 6, 7, 9, 11)
_LYDIAN_TONICS = (53, 60, 55, 62, 57)  # F3, C4, G3, D4, A3


@dataclass(frozen=True)
class VoiceSpec:
    name: str
    short_name: str
    midi_instrument: str
    clef: str
    row_form: str  # "P", "I", "R", "RI"
    start_bar: int  # 1-indexed inclusive
    end_bar: int    # 1-indexed inclusive
    timescale: float
    sturmian_slope: float
    range_low: int
    range_high: int


VOICES: tuple[VoiceSpec, ...] = (
    VoiceSpec(
        name="Violin I",
        short_name="Vln. I",
        midi_instrument="violin",
        clef="treble",
        row_form="P",
        start_bar=51,
        end_bar=108,
        timescale=0.786,
        sturmian_slope=math.sqrt(5.0) - 2.0,
        range_low=62,   # D4
        range_high=88,  # E6
    ),
    VoiceSpec(
        name="Violin II",
        short_name="Vln. II",
        midi_instrument="violin",
        clef="treble",
        row_form="I",
        start_bar=31,
        end_bar=92,
        timescale=1.000,
        sturmian_slope=math.sqrt(3.0) - 1.0,
        range_low=57,   # A3
        range_high=81,  # A5
    ),
    VoiceSpec(
        name="Viola",
        short_name="Vla.",
        midi_instrument="viola",
        clef="alto",
        row_form="R",
        start_bar=15,
        end_bar=84,
        timescale=1.272,
        sturmian_slope=math.sqrt(2.0) - 1.0,
        range_low=48,   # C3
        range_high=69,  # A4
    ),
    VoiceSpec(
        name="Violoncello",
        short_name="Vc.",
        midi_instrument="cello",
        clef="bass",
        row_form="RI",
        start_bar=1,
        end_bar=76,
        timescale=1.618,
        sturmian_slope=1.0 / PHI,
        range_low=36,   # C2
        range_high=57,  # A3
    ),
)


def build_master_tone_row(length: int) -> list[int]:
    """Generate a non-repeating determinate pitch row beginning/ending in F Lydian."""
    fib = fibonacci_word(length + 8)
    tm = thue_morse(length + 8)
    sturm = sturmian_sequence(length + 8, slope=math.sqrt(2.0) - 1.0)

    # First construct a continuous, non-periodic diatonic step walk in Lydian space
    diatonic_steps: list[int] = []
    for i in range(length):
        step_mag = 1 + (sturm[i] ^ tm[i])  # 1 or 2 scale degrees (seconds/thirds)
        direction = 1 if fib[i] == 1 else -1
        # Keep the walk gently oscillating without stagnant loops
        if i % 5 == 0 and tm[i] == 1:
            direction *= -1
        diatonic_steps.append(direction * step_mag)

    row: list[int] = []
    scale_idx = 3  # Start on A4 / D4 center in F Lydian
    prev_midi = 65  # F4

    for i in range(length):
        pos = i / max(1, length - 1)
        scale_idx = (scale_idx + diatonic_steps[i])
        # Keep index bounded naturally around middle register
        while scale_idx < 0:
            scale_idx += 7
        while scale_idx > 14:
            scale_idx -= 7

        # Determine tonal region (pure F Lydian at ends; circle-of-fifths modulation in center)
        if pos < 0.20 or pos > 0.80:
            region_idx = 0  # F Lydian
            mult = 1.0
        else:
            # Smooth progression F -> C -> G -> D -> A -> D -> G -> C -> F
            interior_pos = (pos - 0.20) / 0.60
            arch = math.sin(math.pi * interior_pos)
            region_idx = min(len(_LYDIAN_TONICS) - 1, int(round(arch * (len(_LYDIAN_TONICS) - 1))))
            mult = 1.0 + 0.55 * arch

        tonic = _LYDIAN_TONICS[region_idx]
        degree = scale_idx % 7
        octave_offset = (scale_idx // 7) * 12
        base_pitch = tonic + _LYDIAN_OFFSETS[degree] + octave_offset

        if i == 0:
            pitch = 65  # F4 opening
        else:
            raw_interval = base_pitch - prev_midi
            scaled_interval = int(round(raw_interval * mult))
            if scaled_interval == 0:
                scaled_interval = 2 if fib[i] else -2
            pitch = fold_to_range(prev_midi + scaled_interval, 53, 81)
            if pitch == prev_midi:
                pitch = fold_to_range(prev_midi + (2 if i % 2 == 0 else -1), 53, 81)

        row.append(pitch)
        prev_midi = pitch

    # Ensure the final note settles cleanly in F Lydian on F4/A4/C5
    row[-1] = 65
    return row


def build_palindromic_rhythm_series(half_len: int, slope: float) -> list[float]:
    """Build an exact palindromic series of base duration proportions (in beats)."""
    sturm = sturmian_sequence(half_len, slope=slope, offset=0.17)
    fib = fibonacci_word(half_len)
    # Chorale proportions: 2.0, 2.5, 3.0, 3.5, 4.0 beats
    half: list[float] = []
    for s, f in zip(sturm, fib):
        val = 2.0 + 0.5 * s + 1.0 * f
        half.append(val)
    return palindromize(half, mirror_center=True)


def snap_half_beat(beats: float) -> Fraction:
    """Snap a positive duration to 0.5-beat units, keeping sustained >= 1.5 beats."""
    halves = max(3, int(round(beats * 2.0)))
    return Fraction(halves, 2)


def generate_voice_events(
    voice: VoiceSpec,
    pitch_row: list[int],
) -> tuple[list[NoteEvent], list[float]]:
    """Generate NoteEvents for a single voice within its active window and timescale."""
    start_beat = Fraction((voice.start_bar - 1) * BEATS_PER_BAR)
    end_beat = Fraction(voice.end_bar * BEATS_PER_BAR)

    # Reserve Bar 108 on Violin I as a serene final whole-note cadence (428..432)
    effective_end = end_beat - Fraction(4) if voice.end_bar == TOTAL_BARS else end_beat

    pal_series = build_palindromic_rhythm_series(half_len=48, slope=voice.sturmian_slope)
    assert pal_series == list(reversed(pal_series)), f"{voice.name} rhythm series is not palindromic"

    events: list[NoteEvent] = []
    cursor = start_beat
    idx = 0

    while cursor < effective_end:
        global_pos = float(cursor) / float(TOTAL_BEATS)
        density = golden_density_curve(global_pos, peak=GOLDEN_RATIO_POINT, rise_power=1.6, fall_power=3.8)
        # Higher density -> shorter sustained notes (~0.62x); tail-off -> expansive long notes (~1.85x)
        density_stretch = 1.85 - 1.23 * density
        base_prop = pal_series[idx % len(pal_series)]
        raw_dur = base_prop * voice.timescale * density_stretch
        dur = snap_half_beat(min(8.0, max(1.5, raw_dur)))

        if cursor + dur > effective_end:
            dur = effective_end - cursor
        if dur < Fraction(1, 2):
            if events:
                events[-1].duration_beats += dur
            break

        raw_midi = pitch_row[idx % len(pitch_row)]
        midi = fold_to_range(raw_midi, voice.range_low, voice.range_high)

        events.append(NoteEvent(start_beat=cursor, duration_beats=dur, midi=midi))
        cursor += dur
        idx += 1

    if voice.end_bar == TOTAL_BARS:
        # Final sustained F4 in Violin I at bar 108 so the 6:00 timeline ends softly sounding
        events.append(NoteEvent(start_beat=Fraction(428), duration_beats=Fraction(4), midi=65))

    return events, pal_series


def apply_prime_silences(
    voice_events: dict[str, list[NoteEvent]],
    total_bars: int = TOTAL_BARS,
) -> dict[str, int]:
    """Delete notes sounding at prime-number bars (Tier 1: per-voice; Tier 2: 3/7 -> tutti)."""
    primes = sieve_primes(total_bars)
    voice_names = [v.name for v in VOICES]
    deleted_counts = {name: 0 for name in voice_names}

    for p_idx, prime_bar in enumerate(primes):
        bar_downbeat = Fraction((prime_bar - 1) * BEATS_PER_BAR)
        is_tutti = (prime_bar % 10) in (3, 7)
        target_voices = voice_names if is_tutti else [voice_names[p_idx % len(voice_names)]]

        for name in target_voices:
            for ev in voice_events[name]:
                if ev.midi is not None and ev.start_beat <= bar_downbeat < ev.start_beat + ev.duration_beats:
                    ev.midi = None
                    deleted_counts[name] += 1
                    break

    return deleted_counts


def apply_dynamics(voice_events: dict[str, list[NoteEvent]]) -> None:
    """Assign an Op. 132-inspired dynamic trajectory centered on the Golden Ratio."""
    # (global_fraction, dynamic_marking)
    stages = [
        (0.00, "pp"),
        (0.22, "p"),
        (0.45, "mp"),
        (0.56, "mf"),
        (0.60, "f"),
        (0.63, "mp"),
        (0.74, "p"),
        (0.84, "pp"),
        (0.93, "ppp"),
    ]

    for ev_list in voice_events.values():
        last_dyn: str | None = None
        for ev in ev_list:
            if ev.midi is None:
                continue
            pos = float(ev.start_beat) / float(TOTAL_BEATS)
            chosen = "pp"
            for threshold, dyn in stages:
                if pos >= threshold:
                    chosen = dyn
            if chosen != last_dyn:
                ev.dynamic = chosen
                last_dyn = chosen


def verify_invariants(
    master_row: list[int],
    voice_events: dict[str, list[NoteEvent]],
    pal_series_map: dict[str, list[float]],
) -> dict[str, float]:
    """Assert every algorithmic rule holds before writing score.ly."""
    # 1. Palindromic rhythmic cores
    for name, series in pal_series_map.items():
        assert series == list(reversed(series)), f"{name} rhythmic series is not a palindrome"

    # 2. Non-repeating master row & F Lydian framing
    lydian_pcs = set(_LYDIAN_OFFSETS)
    for note in master_row[:10] + master_row[-10:]:
        assert (note - 53) % 12 in lydian_pcs, "Master row must open/close in F Lydian"
    # Check non-periodicity (no period <= len/3 repeats identically across the row)
    for period in range(2, len(master_row) // 3):
        assert master_row[:period] != master_row[period : 2 * period], f"Row repeats with period {period}"

    # 3. Single peak near Golden Ratio + dramatic tail-off
    window = 6  # 6-bar moving window of sounding note onsets + active voices
    bar_activity: list[float] = []
    for b in range(TOTAL_BARS):
        b_start = Fraction(b * BEATS_PER_BAR)
        b_end = Fraction((b + 1) * BEATS_PER_BAR)
        onsets = 0
        active_voices = 0
        for ev_list in voice_events.values():
            voice_active = False
            for ev in ev_list:
                if ev.midi is not None:
                    if b_start <= ev.start_beat < b_end:
                        onsets += 1
                    if ev.start_beat < b_end and ev.start_beat + ev.duration_beats > b_start:
                        voice_active = True
            if voice_active:
                active_voices += 1
        bar_activity.append(onsets + 0.5 * active_voices)

    smoothed = [
        sum(bar_activity[max(0, i - window // 2) : min(TOTAL_BARS, i + window // 2 + 1)])
        for i in range(TOTAL_BARS)
    ]
    peak_bar = smoothed.index(max(smoothed)) + 1
    assert 55 <= peak_bar <= 70, f"Density peak expected near golden ratio (~67), got bar {peak_bar}"
    final_quarter_avg = sum(bar_activity[81:]) / max(1, len(bar_activity[81:]))
    peak_avg = max(smoothed) / (window + 1)
    assert final_quarter_avg < 0.45 * peak_avg, (
        f"Expected dramatic tail-off in final quarter ({final_quarter_avg:.2f} vs peak {peak_avg:.2f})"
    )

    # 4. Collective 3/7 prime rests
    tutti_primes = [p for p in sieve_primes(TOTAL_BARS) if p % 10 in (3, 7)]
    for p in tutti_primes:
        downbeat = Fraction((p - 1) * BEATS_PER_BAR)
        for name, ev_list in voice_events.items():
            for ev in ev_list:
                if ev.start_beat <= downbeat < ev.start_beat + ev.duration_beats:
                    assert ev.midi is None, f"Voice {name} was not silenced at 3/7 prime bar {p}"

    return {
        "peak_bar": float(peak_bar),
        "peak_ratio": round(peak_bar / TOTAL_BARS, 3),
        "final_quarter_vs_peak": round(final_quarter_avg / peak_avg, 3),
    }


def main() -> None:
    master_row = build_master_tone_row(length=144)
    row_forms = {
        "P": master_row,
        "I": invert_row(master_row, axis_midi=AXIS_D4),
        "R": retrograde_row(master_row),
        "RI": retrograde_row(invert_row(master_row, axis_midi=AXIS_D4)),
    }

    voice_events: dict[str, list[NoteEvent]] = {}
    pal_series_map: dict[str, list[float]] = {}

    for voice in VOICES:
        evs, pal = generate_voice_events(voice, row_forms[voice.row_form])
        voice_events[voice.name] = evs
        pal_series_map[voice.name] = pal

    deleted = apply_prime_silences(voice_events, total_bars=TOTAL_BARS)
    apply_dynamics(voice_events)
    stats = verify_invariants(master_row, voice_events, pal_series_map)

    staves: list[str] = []
    for idx, voice in enumerate(VOICES):
        tempo = f'\\tempo "Andante" 4 = {TEMPO_BPM}' if idx == 0 else None
        music = events_to_lilypond(
            voice_events[voice.name],
            total_bars=TOTAL_BARS,
            beats_per_bar=BEATS_PER_BAR,
            prefer_flats=False,
            tempo_mark=tempo,
            time_signature="4/4",
            add_legato_slurs=True,
            max_slur_notes=4,
        )
        staves.append(
            render_staff(
                music=music,
                name=voice.name,
                short_name=voice.short_name,
                midi_instrument=voice.midi_instrument,
                clef=voice.clef,
            )
        )

    piece_root = Path(__file__).resolve().parent.parent
    meta = json.loads((piece_root / "metadata.json").read_text(encoding="utf-8"))

    header = render_header(
        title="Speculum Aureum",
        subtitle="Palindromic Chorale in Four Timescales and Prime Silences",
        composer="Sebastian Adams",
        date=meta.get("date", "2026-11-27"),
        model=(meta.get("ai") or {}).get("model", "gemini-2.5-pro"),
        instrumentation="String Quartet",
        copyright_text=UNLICENSE_COPYRIGHT,
        tagline=UNLICENSE_COPYRIGHT,
    )
    quartet_group = render_staff_group(staves, group_type="StaffGroup")
    score_ly = render_score(staves=[quartet_group], header=header)

    out_path = piece_root / "score.ly"
    write_lilypond(out_path, score_ly)
    print(
        f"Generated {out_path} | peak_bar={int(stats['peak_bar'])} ({stats['peak_ratio']}) | "
        f"tail_ratio={stats['final_quarter_vs_peak']} | prime_deletions={deleted}"
    )


if __name__ == "__main__":
    main()
