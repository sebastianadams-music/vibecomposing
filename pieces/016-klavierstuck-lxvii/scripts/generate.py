#!/usr/bin/env python3
"""Deterministic score generator for Piece 016: Klavierstück LXVII (Six-Seven, Pure Craic).

Fuses Karlheinz Stockhausen's piano serialism (Klavierstücke V, VII, IX, X;
Gruppen; Tierkreis; LICHT super-formula) with Irish Gen Alpha Momentform chaos:
- Moment I  (mm. 1-10):  "6-7" Klavierstück IX repeated-chord ostinato & constellation burst
- Moment II (mm. 11-20): "Mewing & Sympathetic Resonance" (Klavierstück V/VII halo)
- Moment III(mm. 21-32): "Skibidi Gruppen" (total-serialist P/I/R/RI hyper-pointillism)
- Moment IV (mm. 33-42): "Céilí on Sirius" (12-tone cosmic Irish jig/reel)
- Moment V  (mm. 43-50): "Chicken Fillet Roll Cluster Slabs" (Klavierstück X extremes)
- Moment VI (mm. 51-60): "Tierkreis Sign-Off & Final 6-7 Glitch" (LICHT coda -> C1/C7)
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
    write_lilypond,
)
from vibe_lib.pitch import (  # noqa: E402
    fold_to_range,
    invert_row,
    midi_to_ly,
    retrograde_row,
)
from vibe_lib.sequences import sturmian_sequence, thue_morse  # noqa: E402

PIECE_DIR = Path(__file__).resolve().parent.parent
SCORE_PATH = PIECE_DIR / "score.ly"

# 12-tone Formula Row (all 12 pitch classes; opens with tritone C-F# & major 7th)
FORMULA_ROW: list[int] = [60, 66, 61, 71, 64, 65, 70, 62, 69, 63, 68, 67]

# Signature Klavierstück IX / "6-7" four-note dissonant chord
CHORD_67: tuple[int, ...] = (60, 61, 66, 71)
LH_RESONANCE_67: tuple[int, ...] = (30, 36, 41)  # F#1, C2, F2 (span 11)

STAFF_BOUNDS: dict[str, tuple[int, int, int]] = {
    "rh": (55, 98, 4),  # G3 - D7, max 4 notes
    "lh": (24, 67, 4),  # C1 - G4, max 4 notes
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

SERIAL_DYNAMICS: list[str] = [r"\ppp", r"\pp", r"\mp", r"\f", r"\ff", r"\fff"]
SERIAL_ARTICS: list[str] = ["-.", "->", "--", "-^", ""]

Event = tuple[int | tuple[int, ...] | list[int] | None, int, str]


def _clamp_chord(notes: Sequence[int], low: int, high: int, max_notes: int = 4) -> tuple[int, ...]:
    folded = sorted({fold_to_range(int(p), low, high) for p in notes})
    if len(folded) > max_notes:
        folded = folded[:max_notes]
    while len(folded) > 1 and (folded[-1] - folded[0]) > 12:
        folded.pop()
    return tuple(folded)


def _format_event(ev: Event, prefer_flats: bool = False) -> str:
    pitches, dur_16, attrs = ev
    if dur_16 not in DURATION_LABELS:
        raise ValueError(f"Unsupported duration: {dur_16}")
    d_str = DURATION_LABELS[dur_16]
    if pitches is None:
        tok = f"r{d_str}"
    elif isinstance(pitches, (tuple, list)):
        if len(pitches) == 1:
            tok = f"{midi_to_ly(pitches[0], prefer_flats=prefer_flats)}{d_str}"
        else:
            inner = " ".join(midi_to_ly(p, prefer_flats=prefer_flats) for p in sorted(pitches))
            tok = f"<{inner}>{d_str}"
    else:
        tok = f"{midi_to_ly(pitches, prefer_flats=prefer_flats)}{d_str}"
    return f"{tok}{attrs}"


def _format_bars(
    bars: list[list[Event]],
    *,
    tempo_changes: dict[int, str] | None = None,
    prefer_flats_bars: set[int] | None = None,
    final_barline: str = "||",
) -> str:
    lines: list[str] = ["\\time 4/4"]
    t_map = tempo_changes or {}
    f_bars = prefer_flats_bars or set()
    total = len(bars)
    for idx, bar in enumerate(bars):
        bar_num = idx + 1
        if bar_num in t_map:
            lines.append(t_map[bar_num])
        bar_str = " ".join(_format_event(ev, prefer_flats=(bar_num in f_bars)) for ev in bar)
        if bar_num == total and final_barline:
            lines.append(f'{bar_str} | \\bar "{final_barline}"')
        else:
            lines.append(f"{bar_str} |")
    return "\n".join(lines)


def build_moment_1(
    tm: list[int],
    row_forms: list[list[int]],
) -> tuple[list[list[Event]], list[list[Event]]]:
    """Moment I (mm. 1-10): '6-7' Klavierstück IX Brainrot Ostinato & Constellation Burst."""
    rh_bars: list[list[Event]] = []
    lh_bars: list[list[Event]] = []

    # mm. 1-6: 6+7 repeated-chord bursts (6 hits then 7 hits, Klavierstück IX style)
    # Pattern per 2-bar pair (32 sixteenths):
    # Bar A: 6 eighth-note hits of CHORD_67 (12 sixteenths) + 4 sixteenth rest (r4)
    # Bar B: 7 eighth-note hits of CHORD_67 (14 sixteenths) + 2 sixteenth rest (r8)
    for idx in range(6):
        bar_num = idx + 1
        if idx % 2 == 0:
            # 6 hits (8ths) + r4
            rh: list[Event] = []
            for k in range(6):
                attr = ""
                if bar_num == 1 and k == 0:
                    attr = r'''\fff->^"6-7! dead serious, no cap"'''
                elif k == 0:
                    attr = r"\fff->" if idx == 4 else r"\pp->"
                elif k == 5:
                    attr = "-^"
                rh.append((CHORD_67, 2, attr))
            rh.append((None, 4, ""))
            lh: list[Event] = [
                (LH_RESONANCE_67, 12, r"\fff->" if bar_num == 1 else (r"\pp" if idx == 2 else r"\fff->")),
                (None, 4, ""),
            ]
        else:
            # 7 hits (8ths) + r8
            rh = []
            for k in range(7):
                attr = ""
                if k == 0:
                    attr = r'''\fff->^"keep counting: 6-7"''' if bar_num == 2 else r"\fff->"
                elif k == 6:
                    attr = "-^"
                rh.append((CHORD_67, 2, attr))
            rh.append((None, 2, ""))
            lh = [
                (None, 4, ""),
                ((25, 31, 36), 8, r"\ff->" if bar_num == 2 else r"\mp->"),
                (None, 4, ""),
            ]
        rh_bars.append(rh)
        lh_bars.append(lh)

    # mm. 7-10: Sudden explosion into wide-register 16th-note Darmstadt constellations (MIDI 28-96)
    for b in range(4):
        row = row_forms[b % len(row_forms)]
        rh = []
        lh = []
        for j in range(16):
            p = row[j % 12]
            if tm[(b * 16 + j) % len(tm)] == 0:
                hi = fold_to_range(p + 24, 72, 96)
                dyn = SERIAL_DYNAMICS[(b * 5 + j) % len(SERIAL_DYNAMICS)]
                art = SERIAL_ARTICS[(b + j) % len(SERIAL_ARTICS)]
                rh.append((hi, 1, f"{dyn}{art}" if j % 3 == 0 else art))
                lh.append((None, 1, ""))
            else:
                lo = fold_to_range(p - 24, 28, 54)
                dyn = SERIAL_DYNAMICS[(b * 3 + j + 2) % len(SERIAL_DYNAMICS)]
                art = SERIAL_ARTICS[(b + j + 1) % len(SERIAL_ARTICS)]
                rh.append((None, 1, ""))
                lh.append((lo, 1, f"{dyn}{art}" if j % 3 == 0 else art))
        rh_bars.append(rh)
        lh_bars.append(lh)

    return rh_bars, lh_bars


def build_moment_2(
    row_forms: list[list[int]],
    sturm: list[int],
) -> tuple[list[list[Event]], list[list[Event]]]:
    """Moment II (mm. 11-20): 'Mewing & Sympathetic Resonance' (Klavierstück V/VII halo)."""
    rh_bars: list[list[Event]] = []
    lh_bars: list[list[Event]] = []

    bass_chords = [
        (36, 42, 47),  # C2, F#2, B2
        (37, 43, 48),  # C#2, G2, C3
        (38, 45, 50),  # D2, A2, D3
        (31, 37, 43),  # G1, C#2, G2
    ]

    for b in range(10):
        row = row_forms[b % len(row_forms)]
        chord = bass_chords[b % len(bass_chords)]
        lh_attr = r'''\pp^"damper down — locked in"''' if b == 0 else r"\pp"
        lh: list[Event] = [(chord, 16, lh_attr)]

        # Delicate wide-interval high-register serial points (MIDI 76-98) with sudden \f-> pings
        rh: list[Event] = []
        p0 = fold_to_range(row[0] + 24, 76, 98)
        p1 = fold_to_range(row[5] + 24, 76, 98)
        p2 = fold_to_range(row[9] + 24, 76, 98)
        if b % 3 == 0:
            attr0 = r'''\ppp^"aura +1000"''' if b == 0 else r"\ppp"
            rh = [(None, 4, ""), (p0, 2, attr0), (None, 4, ""), (p1, 1, r"\f->"), (None, 3, ""), (p2, 2, r"\pp--")]
        elif sturm[b % len(sturm)] == 1:
            rh = [(p0, 1, r"\f->"), (None, 6, ""), (p1, 3, r"\pp"), (None, 4, ""), (p2, 2, r"\ppp-.")]
        else:
            rh = [(None, 6, ""), (p0, 2, r"\pp--"), (None, 2, ""), (p1, 2, r"\ppp"), (None, 2, ""), (p2, 1, r"\f->"), (None, 1, "")]

        rh_bars.append(rh)
        lh_bars.append(lh)

    return rh_bars, lh_bars


def build_moment_3(
    row_forms: list[list[int]],
    tm: list[int],
    sturm: list[int],
) -> tuple[list[list[Event]], list[list[Event]]]:
    """Moment III (mm. 21-32): 'Skibidi Gruppen' (Total-Serialist Hyper-Pointillism)."""
    rh_bars: list[list[Event]] = []
    lh_bars: list[list[Event]] = []

    markups = {
        0: r'^"no cap, 100% Darmstadt"',
        4: r'^"what the sigma?"',
        8: r'^"massive aura"',
    }
    durs_cycle = [1, 2, 1, 3, 2, 1, 4, 2]  # sum = 16!

    for b in range(12):
        row = row_forms[b % len(row_forms)]
        rh: list[Event] = []
        lh: list[Event] = []
        for idx, d in enumerate(durs_cycle):
            pitch_base = row[(b * 5 + idx) % 12]
            dyn = SERIAL_DYNAMICS[(b * 7 + idx * 3) % len(SERIAL_DYNAMICS)]
            art = SERIAL_ARTICS[(b * 3 + idx) % len(SERIAL_ARTICS)]
            m_txt = markups[b] if (b in markups and idx == 0) else ""
            use_rh = (tm[(b * 8 + idx) % len(tm)] ^ sturm[(b + idx) % len(sturm)]) == 0
            if idx % 5 == 4:
                # Occasional 2-note wide dyad or rest for Darmstadt breath
                rh.append((None, d, m_txt))
                lh.append((fold_to_range(pitch_base - 24, 24, 52), d, f"{dyn}{art}"))
            elif use_rh:
                p = fold_to_range(pitch_base + (24 if idx % 2 == 0 else 12), 62, 97)
                rh.append((p, d, f"{dyn}{art}{m_txt}"))
                lh.append((None, d, ""))
            else:
                p = fold_to_range(pitch_base - (24 if idx % 2 == 0 else 12), 26, 62)
                rh.append((None, d, m_txt))
                lh.append((p, d, f"{dyn}{art}"))
        rh_bars.append(rh)
        lh_bars.append(lh)

    return rh_bars, lh_bars


def build_moment_4(
    row_forms: list[list[int]],
) -> tuple[list[list[Event]], list[list[Event]]]:
    """Moment IV (mm. 33-42): 'Céilí on Sirius' (12-Tone Cosmic Irish Jig/Reel)."""
    rh_bars: list[list[Event]] = []
    lh_bars: list[list[Event]] = []

    # D-mixolydian / A-dorian ornamental reel cells colliding with FORMULA_ROW tritones
    reel_motif = [74, 76, 78, 79, 81, 79, 78, 76, 74, 72, 74, 78]  # D5, E5, F#5, G5, A5...
    durs_332 = [2, 1, 1, 2, 2, 2, 1, 1, 2, 2]  # 4+4+4+4 = 16 with crisp reel snap!

    markups = {
        0: r'''\f^"grand stretch in Sirius"''',
        4: r'''\ff^"fierce craic"''',
        8: r'''\fff^"g'wan the row!"''',
    }

    for b in range(10):
        row = row_forms[b % len(row_forms)]
        rh: list[Event] = []
        for idx, d in enumerate(durs_332):
            if idx % 3 == 2:
                # Tritone / 12-tone Sirius collision note
                p = fold_to_range(row[(b + idx) % 12] + 12, 66, 90)
                art = "-^"
            else:
                p = reel_motif[(b * 3 + idx) % len(reel_motif)] + (2 if b >= 6 else 0)
                p = fold_to_range(p, 65, 92)
                art = "->" if idx in (0, 5) else ""
            m_txt = markups[b] if (b in markups and idx == 0) else ""
            rh.append((p, d, f"{art}{m_txt}"))

        # Bass-register bodhrán / slap chords weaving FORMULA_ROW
        b0 = fold_to_range(row[0] - 24, 26, 44)
        b1 = fold_to_range(row[1] - 24, 26, 44)
        lh_c0 = _clamp_chord([b0, b0 + 7], 26, 55, 2)
        lh_c1 = _clamp_chord([b1, b1 + 6, b1 + 11], 26, 55, 3)
        lh: list[Event] = [
            (lh_c0, 3, r"\f->" if b == 0 else "->"),
            (lh_c1, 3, "-."),
            (lh_c0, 2, "->"),
            (lh_c1, 3, "->"),
            (lh_c0, 3, "-."),
            ((b0, b0 + 6), 2, "-^"),
        ]
        rh_bars.append(rh)
        lh_bars.append(lh)

    return rh_bars, lh_bars


def build_moment_5() -> tuple[list[list[Event]], list[list[Event]]]:
    """Moment V (mm. 43-50): 'Chicken Fillet Roll Cluster Slabs' (Klavierstück X)."""
    rh_bars: list[list[Event]] = []
    lh_bars: list[list[Event]] = []

    hi_clusters = [
        (92, 93, 94, 95),
        (88, 89, 90, 91),
        (84, 85, 86, 87),
        (93, 94, 95, 96),
    ]
    lo_clusters = [
        (24, 25, 26, 27),
        (28, 29, 30, 31),
        (32, 33, 34, 35),
        (25, 26, 27, 28),
    ]

    for b in range(8):
        hc = hi_clusters[b % len(hi_clusters)]
        lc = lo_clusters[b % len(lo_clusters)]
        if b == 0:
            rh: list[Event] = [(hc, 4, r'\fff-^^"mighty clusters"'), (None, 4, ""), (hc, 4, "->"), (None, 4, "")]
            lh: list[Event] = [(None, 4, ""), (lc, 4, r"\fff-^"), (None, 4, ""), (lc, 4, "->")]
        elif b == 3:
            # Silent bar for Klavierstück X decay
            rh = [(None, 16, r'^"cooked"')]
            lh = [(None, 16, "")]
        elif b == 6:
            rh = [(hc, 2, r"\fff-^"), (None, 2, ""), (hc, 2, r"\fff-^"), (None, 2, ""), (None, 8, r'^"zero chill"')]
            lh = [(None, 2, ""), (lc, 2, r"\fff-^"), (None, 2, ""), (lc, 2, r"\fff-^"), (None, 8, "")]
        elif b == 7:
            rh = [(hc, 8, r"\ff-^"), (None, 8, "")]
            lh = [(lc, 8, r"\ff-^"), (None, 8, "")]
        else:
            rh = [(hc, 4, r"\fff-^"), (None, 4, ""), (hc, 2, r"\pp-."), (None, 6, "")]
            lh = [(None, 4, ""), (lc, 4, r"\fff-^"), (None, 4, ""), (lc, 4, r"\f->")]

        rh_bars.append(rh)
        lh_bars.append(lh)

    return rh_bars, lh_bars


def build_moment_6(
    row: list[int],
) -> tuple[list[list[Event]], list[list[Event]]]:
    """Moment VI (mm. 51-60): 'Tierkreis Sign-Off & Final 6-7 Glitch' (LICHT coda)."""
    rh_bars: list[list[Event]] = []
    lh_bars: list[list[Event]] = []

    # mm. 51-55: Haunting, spare Tierkreis / LICHT formula melody over open bass fifths
    for b in range(5):
        n0 = fold_to_range(row[(2 * b) % 12] + 12, 70, 86)
        n1 = fold_to_range(row[(2 * b + 1) % 12] + 12, 70, 86)
        b_root = fold_to_range(row[b % 12] - 24, 30, 44)
        attr0 = r'''\p--^"fair play, Karlheinz"''' if b == 0 else r"\pp--"
        rh_bars.append([(n0, 8, attr0), (n1, 8, "--")])
        lh_bars.append([((b_root, b_root + 7), 12, r"\pp" if b == 0 else ""), (None, 4, "")])

    # mm. 56-58: Final manic 6-7 repeated-chord glitch (6 hits then 7 hits)
    # m. 56: 6 eighth-note hits + r4; m. 57: 7 eighth-note hits + r8; m. 58: 2 sudden stops
    rh_bars.append([(CHORD_67, 2, r'''\fff->^"6-7!! wait—"''' if k == 0 else "-^") for k in range(6)] + [(None, 4, "")])
    lh_bars.append([(LH_RESONANCE_67, 12, r"\fff->"), (None, 4, "")])

    rh_bars.append([(CHORD_67, 2, r"\fff->" if k == 0 else "-^") for k in range(7)] + [(None, 2, "")])
    lh_bars.append([((24, 31), 8, r"\fff->"), ((24, 31), 6, "->"), (None, 2, "")])

    rh_bars.append([(CHORD_67, 4, r"\fff-^"), (None, 12, "")])
    lh_bars.append([(LH_RESONANCE_67, 4, r"\fff-^"), (None, 12, "")])

    # mm. 59-60: Extreme-register C7 (96) over subterranean C1 (24)
    rh_bars.append([(None, 8, ""), (96, 8, r'''\ppp^"sound out, g'luck"''')])
    lh_bars.append([(None, 8, ""), (24, 8, r"\ppp")])

    rh_bars.append([(96, 16, r"\ppp")])
    lh_bars.append([(24, 16, r"\ppp")])

    return rh_bars, lh_bars


def _flatten_pitches(pitches: int | tuple[int, ...] | list[int] | None) -> list[int]:
    if pitches is None:
        return []
    if isinstance(pitches, (tuple, list)):
        return [int(p) for p in pitches]
    return [int(pitches)]


def verify_invariants(
    rh_bars: list[list[Event]],
    lh_bars: list[list[Event]],
    score_ly_text: str,
) -> dict[str, int | float]:
    """Verify measure sums, piano ranges, 12-tone forms, 6-7 counts, dynamics, and span."""
    assert len(rh_bars) == 60, f"Expected 60 RH bars, got {len(rh_bars)}"
    assert len(lh_bars) == 60, f"Expected 60 LH bars, got {len(lh_bars)}"

    # Serial row & transformations verify all 12 pitch classes
    inv = invert_row(FORMULA_ROW, axis_midi=62)
    ret = retrograde_row(FORMULA_ROW)
    for label, r in (("P", FORMULA_ROW), ("I", inv), ("R", ret)):
        pcs = {p % 12 for p in r}
        assert pcs == set(range(12)), f"Row {label} missing pitch classes: {pcs}"

    total_notes = 0
    min_midi = 127
    max_midi = 0
    chord_67_count = 0

    for staff_name, bars in (("rh", rh_bars), ("lh", lh_bars)):
        low, high, max_chord = STAFF_BOUNDS[staff_name]
        for b_idx, bar in enumerate(bars):
            dur_sum = sum(ev[1] for ev in bar)
            assert dur_sum == 16, f"{staff_name} bar {b_idx + 1} sums to {dur_sum} (expected 16)"
            for pitches, dur_16, _ in bar:
                assert dur_16 in DURATION_LABELS, f"Invalid duration {dur_16}"
                if pitches == CHORD_67:
                    chord_67_count += 1
                pts = _flatten_pitches(pitches)
                if pts:
                    total_notes += len(pts)
                    assert len(pts) <= max_chord, f"{staff_name} bar {b_idx + 1} chord too big: {pts}"
                    assert max(pts) - min(pts) <= 12, f"{staff_name} bar {b_idx + 1} span > 12: {pts}"
                    for p in pts:
                        assert low <= p <= high, f"{staff_name} bar {b_idx + 1} pitch {p} outside [{low}, {high}]"
                        min_midi = min(min_midi, p)
                        max_midi = max(max_midi, p)

    assert chord_67_count >= 13, f"Expected >= 13 attacks of CHORD_67, got {chord_67_count}"
    assert (max_midi - min_midi) >= 60, f"Expected registral span >= 60 semitones, got {max_midi - min_midi}"
    for dyn in (r"\ppp", r"\pp", r"\f", r"\ff", r"\fff"):
        assert dyn in score_ly_text, f"Missing Stockhausen extreme dynamic {dyn}"
    assert '\\bar "||"' in score_ly_text

    # Duration:
    # I: 10@138, II: 10@66, III: 12@126, IV: 10@144, V: 8@112, VI: 10@84
    est_sec = (
        10 * 4 * (60.0 / 138.0)
        + 10 * 4 * (60.0 / 66.0)
        + 12 * 4 * (60.0 / 126.0)
        + 10 * 4 * (60.0 / 144.0)
        + 8 * 4 * (60.0 / 112.0)
        + 10 * 4 * (60.0 / 84.0)
    )
    return {
        "bars": 60,
        "total_notes": total_notes,
        "chord_67_count": chord_67_count,
        "min_midi": min_midi,
        "max_midi": max_midi,
        "est_duration_sec": round(est_sec, 2),
    }


def generate_score() -> Path:
    """Build score.ly for Klavierstück LXVII and verify all invariants."""
    tm = thue_morse(1024)
    sturm = sturmian_sequence(256)

    p_row = list(FORMULA_ROW)
    i_row = invert_row(p_row, axis_midi=62)
    r_row = retrograde_row(p_row)
    ri_row = retrograde_row(i_row)
    row_forms = [p_row, i_row, r_row, ri_row]

    m1_rh, m1_lh = build_moment_1(tm, row_forms)
    m2_rh, m2_lh = build_moment_2(row_forms, sturm)
    m3_rh, m3_lh = build_moment_3(row_forms, tm, sturm)
    m4_rh, m4_lh = build_moment_4(row_forms)
    m5_rh, m5_lh = build_moment_5()
    m6_rh, m6_lh = build_moment_6(p_row)

    rh_bars = m1_rh + m2_rh + m3_rh + m4_rh + m5_rh + m6_rh
    lh_bars = m1_lh + m2_lh + m3_lh + m4_lh + m5_lh + m6_lh

    tempo_changes = {
        1: r'\tempo "Six-Seven! (dead serious)" 4 = 138',
        11: r'\tempo "Locked in (silently depress)" 4 = 66',
        21: r'\tempo "Pure chaotic craic (serialised)" 4 = 126',
        33: r'\tempo "Trad session on Sirius" 4 = 144',
        43: r'\tempo "Absolute notions (clusters)" 4 = 112',
        51: r'\tempo "Cosmically sound (farewell)" 4 = 84',
    }

    rh_ly = _format_bars(rh_bars, tempo_changes=tempo_changes)
    lh_ly = _format_bars(lh_bars)

    header = render_header(
        title="Klavierstück LXVII (Six-Seven, Pure Craic)",
        subtitle="Total-Serialist Momentform for Solo Piano (after Karlheinz Stockhausen, if he grew up in Dublin on TikTok)",
        composer="Sebastian Adams",
        date="2026-12-04",
        model="gemini-2.5-pro",
        instrumentation="Solo Piano",
        copyright_text=UNLICENSE_COPYRIGHT,
        tagline=UNLICENSE_COPYRIGHT,
    )

    piano = render_piano_staff(
        right_music=rh_ly,
        left_music=lh_ly,
        name="Piano",
        short_name="Pno.",
        midi_instrument="acoustic grand",
    )
    score_ly = render_score(
        staves=[piano],
        header=header,
        version="2.24.4",
        include_midi=True,
    )
    write_lilypond(SCORE_PATH, score_ly)

    stats = verify_invariants(rh_bars, lh_bars, score_ly)
    print(
        f"All invariants verified: bars={stats['bars']}, "
        f"notes={stats['total_notes']}, "
        f"chord_67_attacks={stats['chord_67_count']}, "
        f"midi_range=[{stats['min_midi']}, {stats['max_midi']}], "
        f"est_duration_sec={stats['est_duration_sec']}"
    )
    return SCORE_PATH


if __name__ == "__main__":
    generate_score()
