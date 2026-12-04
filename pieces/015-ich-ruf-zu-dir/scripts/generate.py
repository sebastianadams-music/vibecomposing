#!/usr/bin/env python3
"""Deterministic score generator for Piece 015: Ich ruf zu dir (Pointillistic Refractions).

Ethereal pointillistic arrangement of J. S. Bach's four-part chorale BWV 177.5
("Ich ruf zu dir, Herr Jesu Christ", transposed down to BWV 639's F minor with
its Tierce de Picardie F-major close) for the 9-performer Crash Ensemble:
Flute, Clarinet in Bb, Electric Guitar, Percussion (Vibraphone & Crotales),
Piano, Violin, Viola, Cello, and Double Bass.

Every Bach SATB note event is preserved at 2x temporal augmentation (quarter = 8
sixteenths) and refracted across instruments via Sturmian / Thue-Morse
Klangfarbenmelodie rotation, enriched with delayed +12 octave harmonic halos,
an F-minor overtone Prelude (mm. 1-4), and a Tierce de Picardie Postlude (mm. 39-44).
"""

from __future__ import annotations

import re
import sys
from dataclasses import dataclass
from pathlib import Path

import music21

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
    render_staff_group,
    write_lilypond,
)
from vibe_lib.pitch import fold_to_range, midi_to_ly  # noqa: E402
from vibe_lib.sequences import sturmian_sequence, thue_morse  # noqa: E402

PIECE_DIR = Path(__file__).resolve().parent.parent
SCORE_PATH = PIECE_DIR / "score.ly"

TOTAL_BARS = 44
TOTAL_16THS = TOTAL_BARS * 16  # 704
CHORALE_START_16 = 56          # Bar 4, beat 3 -> anacrusis lands onto Bar 5 downbeat (64)

ATOMIC_DURS: list[int] = [16, 12, 8, 6, 4, 3, 2, 1]
DUR_LABELS: dict[int, str] = {
    1: "16",
    2: "8",
    3: "8.",
    4: "4",
    6: "4.",
    8: "2",
    12: "2.",
    16: "1",
}


@dataclass(frozen=True)
class TechSpec:
    """An idiomatic extended-technique specification for a single instrument."""

    label: str
    harmonic: bool = False
    tremolo: bool = False
    staccato: bool = False
    halo_ok: bool = True


@dataclass(frozen=True)
class StaffEvent:
    """A single pointillistic note event on a staff's 16th-note timeline."""

    start_16: int
    dur_16: int
    midi: int
    tech: TechSpec
    dynamic: str


# Playable concert-pitch MIDI ranges for the 10 Crash Ensemble staves (9 performers)
STAFF_SPECS: dict[str, dict[str, object]] = {
    "flute": {
        "name": "Flute",
        "short": "Fl.",
        "clef": "treble",
        "midi_inst": "flute",
        "low": 60,
        "high": 89,
    },
    "clarinet": {
        "name": "Clarinet in Bb",
        "short": "Cl.",
        "clef": "treble",
        "midi_inst": "clarinet",
        "low": 53,
        "high": 84,
    },
    "eguitar": {
        "name": "Electric Guitar",
        "short": "E. Gtr.",
        "clef": "treble",
        "midi_inst": "electric guitar (clean)",
        "low": 60,
        "high": 88,
    },
    "percussion": {
        "name": "Percussion",
        "short": "Perc.",
        "clef": "treble",
        "midi_inst": "vibraphone",
        "low": 53,
        "high": 89,
    },
    "piano_rh": {
        "name": "Piano RH",
        "short": "Pno.",
        "clef": "treble",
        "midi_inst": "acoustic grand",
        "low": 60,
        "high": 91,
    },
    "piano_lh": {
        "name": "Piano LH",
        "short": "Pno.",
        "clef": "bass",
        "midi_inst": "acoustic grand",
        "low": 39,
        "high": 67,
    },
    "violin": {
        "name": "Violin",
        "short": "Vln.",
        "clef": "treble",
        "midi_inst": "violin",
        "low": 55,
        "high": 89,
    },
    "viola": {
        "name": "Viola",
        "short": "Vla.",
        "clef": "alto",
        "midi_inst": "viola",
        "low": 48,
        "high": 77,
    },
    "cello": {
        "name": "Cello",
        "short": "Vc.",
        "clef": "bass",
        "midi_inst": "cello",
        "low": 39,
        "high": 69,
    },
    "contrabass": {
        "name": "Double Bass",
        "short": "Cb.",
        "clef": "bass",
        "midi_inst": "contrabass",
        "low": 39,
        "high": 60,
    },
}

STAFF_ORDER: list[str] = [
    "flute",
    "clarinet",
    "eguitar",
    "percussion",
    "piano_rh",
    "piano_lh",
    "violin",
    "viola",
    "cello",
    "contrabass",
]

TECH_PALETTES: dict[str, list[TechSpec]] = {
    "flute": [
        TechSpec("aeolian (50% air)", halo_ok=True),
        TechSpec("whistle tone", harmonic=True, halo_ok=True),
        TechSpec("flz.", tremolo=True, halo_ok=False),
        TechSpec("bisbigliando", halo_ok=True),
        TechSpec("key click + pitch", staccato=True, halo_ok=False),
    ],
    "clarinet": [
        TechSpec("subtone", halo_ok=True),
        TechSpec("air tone", halo_ok=True),
        TechSpec("soft slap tongue", staccato=True, halo_ok=False),
        TechSpec("bisbigliando", halo_ok=True),
        TechSpec("key click", staccato=True, halo_ok=False),
    ],
    "eguitar": [
        TechSpec("e-bow", halo_ok=True),
        TechSpec("nat. harm.", harmonic=True, halo_ok=True),
        TechSpec("vol. swell", halo_ok=True),
        TechSpec("sul pont. chime", staccato=True, halo_ok=False),
        TechSpec("behind bridge", staccato=True, halo_ok=False),
    ],
    "percussion": [
        TechSpec("bowed vib.", halo_ok=True),
        TechSpec("soft yarn (l.v.)", halo_ok=True),
        TechSpec("harm. node", harmonic=True, halo_ok=True),
        TechSpec("bowed crotale", harmonic=True, halo_ok=True),
    ],
    "piano_rh": [
        TechSpec("pizz. inside", staccato=True, halo_ok=False),
        TechSpec("palm muted", staccato=True, halo_ok=False),
        TechSpec("harm. (touch node)", harmonic=True, halo_ok=True),
        TechSpec("una corda, bell-like", halo_ok=True),
        TechSpec("silently depress", halo_ok=True),
    ],
    "piano_lh": [
        TechSpec("pizz. inside", staccato=True, halo_ok=False),
        TechSpec("palm muted", staccato=True, halo_ok=False),
        TechSpec("harm. (touch node)", harmonic=True, halo_ok=True),
        TechSpec("una corda, bell-like", halo_ok=True),
        TechSpec("silently depress", halo_ok=True),
    ],
    "violin": [
        TechSpec("sul tasto, flaut.", halo_ok=True),
        TechSpec("nat. harm.", harmonic=True, halo_ok=True),
        TechSpec("col legno batt.", staccato=True, halo_ok=False),
        TechSpec("pizz.", staccato=True, halo_ok=False),
        TechSpec("sul pont. trem.", tremolo=True, halo_ok=True),
    ],
    "viola": [
        TechSpec("sul tasto, flaut.", halo_ok=True),
        TechSpec("nat. harm.", harmonic=True, halo_ok=True),
        TechSpec("col legno tratto", halo_ok=True),
        TechSpec("pizz.", staccato=True, halo_ok=False),
        TechSpec("sul pont. trem.", tremolo=True, halo_ok=True),
    ],
    "cello": [
        TechSpec("sul tasto, flaut.", halo_ok=True),
        TechSpec("nat. harm.", harmonic=True, halo_ok=True),
        TechSpec("col legno batt.", staccato=True, halo_ok=False),
        TechSpec("pizz.", staccato=True, halo_ok=False),
        TechSpec("sul pont. trem.", tremolo=True, halo_ok=True),
    ],
    "contrabass": [
        TechSpec("pizz. (l.v.)", staccato=True, halo_ok=False),
        TechSpec("harm.", harmonic=True, halo_ok=True),
        TechSpec("sul tasto (senza vib.)", halo_ok=True),
        TechSpec("col legno tratto", halo_ok=True),
        TechSpec("arco flaut.", halo_ok=True),
    ],
}

VOICE_POOLS: dict[str, list[str]] = {
    "Soprano": ["flute", "violin", "eguitar", "percussion", "piano_rh"],
    "Alto": ["clarinet", "viola", "eguitar", "percussion", "piano_rh"],
    "Tenor": ["clarinet", "viola", "cello", "piano_lh", "percussion"],
    "Bass": ["contrabass", "cello", "piano_lh"],
}


def load_bach_chorale() -> list[tuple[str, int, int, int]]:
    """Load BWV 177.5 from music21, expand repeats, transpose -2 (F minor), augment 2x.

    Returns list of (voice_name, start_16, dur_16, midi_pitch).
    """
    score = music21.corpus.parse("bach/bwv177.5.mxl").expandRepeats().transpose(-2)
    out: list[tuple[str, int, int, int]] = []
    for part in score.parts:
        vname = part.partName or "Voice"
        for n in part.flatten().notes:
            start_16 = CHORALE_START_16 + round(float(n.offset) * 8)
            dur_16 = max(2, round(float(n.quarterLength) * 8))
            midi = int(n.pitch.midi)
            out.append((vname, start_16, dur_16, midi))
    return sorted(out, key=lambda x: (x[1], -x[3], x[0]))


def _is_free(occupied: dict[str, list[bool]], staff: str, start: int, dur: int) -> bool:
    if start < 0 or start + dur > TOTAL_16THS:
        return False
    arr = occupied[staff]
    return not any(arr[t] for t in range(start, start + dur))


def _mark_occupied(occupied: dict[str, list[bool]], staff: str, start: int, dur: int) -> None:
    arr = occupied[staff]
    for t in range(start, start + dur):
        arr[t] = True


def _pick_tech(staff: str, idx_seed: int, midi: int, dur: int, *, halo: bool = False) -> TechSpec:
    """Choose an idiomatic extended technique compatible with pitch, duration, and role."""
    palette = TECH_PALETTES[staff]
    candidates = [t for t in palette if (not halo or t.halo_ok)]
    if staff == "percussion":
        if midi < 77:
            candidates = [t for t in candidates if t.label != "bowed crotale"]
        elif midi >= 79 and not halo:
            # Prefer bowed crotale / harm. node on high percussion sparkles
            crot = [t for t in candidates if t.label in ("bowed crotale", "harm. node")]
            if crot:
                candidates = crot
    # Tremolo (:32) is only emitted on single-bar durations in {2, 4, 6, 8}
    if dur not in (2, 4, 6, 8):
        candidates = [t for t in candidates if not t.tremolo]
    if not candidates:
        candidates = [palette[0]]
    return candidates[idx_seed % len(candidates)]


def _dynamic_for_time(t_16: int, voice: str, *, halo: bool = False) -> str:
    """Gentle ethereal dynamic arch across the arrangement."""
    if halo:
        return r"\ppp" if (t_16 < 280 or t_16 >= 440) else r"\pp"
    if t_16 < CHORALE_START_16 or t_16 >= 600:
        return r"\ppp" if t_16 >= 640 else r"\pp"
    # Central Abgesang climax around mm. 20-26 (304..415)
    if 304 <= t_16 < 416:
        return r"\mp" if voice == "Soprano" else r"\p"
    if 160 <= t_16 < 480:
        return r"\p" if voice in ("Soprano", "Bass") else r"\pp"
    return r"\pp"


def _can_fit_pitch(staff: str, midi: int, allow_octave_shift: bool = False) -> int | None:
    low = int(STAFF_SPECS[staff]["low"])
    high = int(STAFF_SPECS[staff]["high"])
    if low <= midi <= high:
        return midi
    if allow_octave_shift:
        if low <= midi + 12 <= high:
            return midi + 12
        if low <= midi - 12 <= high:
            return midi - 12
    return None


def _pointillistic_dur(start_16: int, orig_dur_16: int, st_bit: int) -> int:
    """Trim Bach note duration into separated pointillistic atoms staying within barlines."""
    if orig_dur_16 <= 2:
        d = 2
    elif orig_dur_16 <= 4:
        d = 2 if st_bit == 0 else 3
    elif orig_dur_16 <= 8:
        d = 4 if st_bit == 0 else 6
    else:
        d = 6 if st_bit == 0 else 8
    # Keep atomic durations inside the current bar so tremolos/attacks stay crisp
    bar_rem = 16 - (start_16 % 16)
    if d > bar_rem:
        d = bar_rem
    if d not in ATOMIC_DURS:
        for cand in ATOMIC_DURS:
            if cand <= d:
                d = cand
                break
    return max(1, d)


def build_score_events(
    bach_notes: list[tuple[str, int, int, int]],
) -> dict[str, list[StaffEvent]]:
    """Populate Prelude, Pointillistic Bach Refractions, and Postlude across all 10 staves."""
    events: dict[str, list[StaffEvent]] = {s: [] for s in STAFF_ORDER}
    occupied: dict[str, list[bool]] = {s: [False] * TOTAL_16THS for s in STAFF_ORDER}

    sturm = sturmian_sequence(1024)
    tm = thue_morse(1024)

    # 1. Prelude (mm. 1-4 beat 2 -> 0..55): floating F-minor overtone mist
    prelude_points: list[tuple[str, int, int, int, str]] = [
        ("contrabass", 0, 8, 41, r"\ppp"),     # F2 harm./sul tasto
        ("percussion", 4, 6, 72, r"\pp"),      # C5 bowed vib
        ("violin", 8, 6, 80, r"\ppp"),         # Ab5 harmonic
        ("clarinet", 14, 4, 65, r"\pp"),       # F4 subtone
        ("eguitar", 16, 8, 79, r"\pp"),        # G5 e-bow
        ("piano_lh", 22, 4, 48, r"\pp"),       # C3 pizz inside
        ("flute", 24, 6, 84, r"\ppp"),         # C6 whistle tone
        ("viola", 30, 6, 63, r"\pp"),          # Eb4 sul tasto
        ("cello", 32, 6, 53, r"\pp"),          # F3 nat harm
        ("piano_rh", 38, 4, 75, r"\pp"),       # Eb5 harm touch node
        ("percussion", 42, 6, 80, r"\pp"),     # Ab5 bowed crotale
        ("flute", 46, 4, 77, r"\pp"),          # F5 aeolian
        ("eguitar", 48, 6, 72, r"\pp"),        # C5 nat harm
        ("viola", 50, 4, 68, r"\ppp"),         # Ab4 nat harm
    ]
    for idx, (staff, t_16, d_16, midi, dyn) in enumerate(prelude_points):
        if _is_free(occupied, staff, t_16, d_16):
            tech = _pick_tech(staff, idx + 1, midi, d_16, halo=True)
            events[staff].append(StaffEvent(t_16, d_16, midi, tech, dyn))
            _mark_occupied(occupied, staff, t_16, d_16)

    # 2. Chorale Refractions (all 351 Bach SATB events)
    last_staff_for_voice: dict[str, str] = {}
    for idx, (voice, t_16, orig_dur, midi) in enumerate(bach_notes):
        pool = VOICE_POOLS.get(voice, STAFF_ORDER)
        rot = (idx + sturm[idx % len(sturm)] + tm[idx % len(tm)] * 2) % len(pool)
        rotated = pool[rot:] + pool[:rot]
        # Avoid repeating the exact same instrument twice in a row for the same Bach voice
        prev = last_staff_for_voice.get(voice)
        if prev in rotated and len(rotated) > 1:
            rotated = [s for s in rotated if s != prev] + [prev]

        dur_16 = _pointillistic_dur(t_16, orig_dur, sturm[(idx + 7) % len(sturm)])
        chosen_staff: str | None = None
        chosen_midi: int | None = None

        # Pass A: exact octave in voice pool
        for cand in rotated:
            fit = _can_fit_pitch(cand, midi, allow_octave_shift=False)
            if fit is not None and _is_free(occupied, cand, t_16, dur_16):
                chosen_staff, chosen_midi = cand, fit
                break

        # Pass B: shorter duration (2 sixteenths) or octave-shifted harmonic in voice pool
        if chosen_staff is None:
            dur_16 = min(dur_16, 2)
            for cand in rotated:
                fit = _can_fit_pitch(cand, midi, allow_octave_shift=True)
                if fit is not None and _is_free(occupied, cand, t_16, dur_16):
                    chosen_staff, chosen_midi = cand, fit
                    break

        # Pass C: ensemble-wide fallback
        if chosen_staff is None:
            for cand in STAFF_ORDER:
                fit = _can_fit_pitch(cand, midi, allow_octave_shift=True)
                if fit is not None and _is_free(occupied, cand, t_16, dur_16):
                    chosen_staff, chosen_midi = cand, fit
                    break

        if chosen_staff is None or chosen_midi is None:
            raise RuntimeError(f"Could not place Bach note {idx}: {voice} t={t_16} midi={midi}")

        last_staff_for_voice[voice] = chosen_staff
        dyn = _dynamic_for_time(t_16, voice, halo=False)
        tech = _pick_tech(chosen_staff, idx + tm[idx % len(tm)], chosen_midi, dur_16, halo=False)
        events[chosen_staff].append(StaffEvent(t_16, dur_16, chosen_midi, tech, dyn))
        _mark_occupied(occupied, chosen_staff, t_16, dur_16)

        # Ethereal Harmonic Halo Echo on longer Bach notes (quarter notes & half notes)
        if orig_dur >= 8 and t_16 + 2 < 600:
            delay = 2 if sturm[(idx + 3) % len(sturm)] == 0 else 4
            halo_t = t_16 + delay
            halo_dur = min(4, 16 - (halo_t % 16))
            if halo_dur >= 2 and halo_t + halo_dur <= 600:
                halo_pool = [s for s in pool if s != chosen_staff] + ["percussion", "eguitar", "flute", "violin"]
                for h_staff in halo_pool:
                    if h_staff == chosen_staff:
                        continue
                    h_fit = _can_fit_pitch(h_staff, midi + 12, allow_octave_shift=False)
                    if h_fit is None:
                        h_fit = _can_fit_pitch(h_staff, midi, allow_octave_shift=False)
                    if h_fit is not None and _is_free(occupied, h_staff, halo_t, halo_dur):
                        h_tech = _pick_tech(h_staff, idx + 3, h_fit, halo_dur, halo=True)
                        h_dyn = _dynamic_for_time(halo_t, voice, halo=True)
                        events[h_staff].append(StaffEvent(halo_t, halo_dur, h_fit, h_tech, h_dyn))
                        _mark_occupied(occupied, h_staff, halo_t, halo_dur)
                        break

    # 3. Postlude (m. 38 beat 3 - m. 44 -> 600..703): Tierce de Picardie F major dissolution {F, A, C}
    postlude_points: list[tuple[str, int, int, int, str]] = [
        ("cello", 602, 6, 48, r"\pp"),         # C3
        ("viola", 608, 6, 57, r"\pp"),         # A3
        ("eguitar", 612, 8, 77, r"\pp"),       # F5 e-bow
        ("clarinet", 618, 6, 65, r"\pp"),      # F4 subtone
        ("percussion", 624, 8, 81, r"\pp"),    # A5 bowed crotale
        ("piano_lh", 630, 4, 41, r"\pp"),      # F2 una corda
        ("violin", 634, 6, 84, r"\ppp"),       # C6 nat harm
        ("flute", 640, 8, 89, r"\ppp"),        # F6 whistle tone
        ("contrabass", 646, 4, 41, r"\pp"),    # F2 pizz l.v.
        ("piano_rh", 652, 6, 77, r"\ppp"),     # F5 harm touch node
        ("eguitar", 658, 6, 84, r"\ppp"),      # C6 nat harm
        ("percussion", 666, 8, 89, r"\ppp"),   # F6 bowed crotale
        ("viola", 674, 6, 69, r"\ppp"),        # A4 nat harm
        ("flute", 682, 6, 84, r"\ppp"),        # C6 whistle tone
        # Final bar m. 44 (688..703): pure F-major Tierce de Picardie harmonics {5, 9, 0}
        ("contrabass", 688, 4, 41, r"\ppp"),   # F2 pizz l.v.
        ("piano_rh", 690, 8, 77, r"\ppp"),     # F5 harm
        ("violin", 692, 8, 81, r"\ppp"),       # A5 nat harm
        ("percussion", 694, 8, 84, r"\ppp"),   # C6 harm node
        ("flute", 696, 8, 89, r"\ppp"),        # F6 whistle tone
    ]
    for idx, (staff, t_16, d_16, midi, dyn) in enumerate(postlude_points):
        if _is_free(occupied, staff, t_16, d_16):
            tech = _pick_tech(staff, idx, midi, d_16, halo=True)
            events[staff].append(StaffEvent(t_16, d_16, midi, tech, dyn))
            _mark_occupied(occupied, staff, t_16, d_16)

    for s in STAFF_ORDER:
        events[s].sort(key=lambda e: e.start_16)
    return events


def _decompose_16ths(length: int) -> list[int]:
    rem = length
    chunks: list[int] = []
    while rem > 0:
        for u in ATOMIC_DURS:
            if u <= rem:
                chunks.append(u)
                rem -= u
                break
    return chunks


def staff_events_to_ly(
    staff: str,
    staff_events: list[StaffEvent],
    *,
    is_top_staff: bool = False,
) -> str:
    """Serialize a staff's non-overlapping StaffEvents into 44 bar-checked LilyPond measures."""
    clef = str(STAFF_SPECS[staff]["clef"])
    lines: list[str] = ["\\time 4/4", "\\key f \\minor"]
    tempo_bars = {
        1: r'\tempo "Lontano, sospeso" 4 = 64',
        39: r'\tempo "Morendo, evanescente" 4 = 52',
    }

    # Build a flat list of (start, dur, StaffEvent | None) covering [0, TOTAL_16THS)
    spans: list[tuple[int, int, StaffEvent | None]] = []
    cursor = 0
    for ev in staff_events:
        if ev.start_16 > cursor:
            spans.append((cursor, ev.start_16 - cursor, None))
        spans.append((ev.start_16, ev.dur_16, ev))
        cursor = ev.start_16 + ev.dur_16
    if cursor < TOTAL_16THS:
        spans.append((cursor, TOTAL_16THS - cursor, None))

    # Split spans across bar boundaries
    bars_tokens: list[list[str]] = [[] for _ in range(TOTAL_BARS)]
    last_tech: str | None = None
    last_dyn: str | None = None

    for start, dur, ev in spans:
        rem = dur
        pos = start
        first_piece = True
        total_note_chunks = 0
        # Pre-count chunks if note spans barlines so we know when to add ~ ties
        if ev is not None:
            tmp_p, tmp_r = start, dur
            while tmp_r > 0:
                b_rem = 16 - (tmp_p % 16)
                take = min(tmp_r, b_rem)
                total_note_chunks += len(_decompose_16ths(take))
                tmp_p += take
                tmp_r -= take

        chunk_idx = 0
        while rem > 0:
            bar_idx = pos // 16
            b_rem = 16 - (pos % 16)
            take = min(rem, b_rem)
            for c_dur in _decompose_16ths(take):
                d_str = DUR_LABELS[c_dur]
                if ev is None:
                    bars_tokens[bar_idx].append(f"r{d_str}")
                else:
                    pitch_tok = midi_to_ly(ev.midi, prefer_flats=True)
                    suffix = ""
                    if ev.tech.tremolo and total_note_chunks == 1 and c_dur in (2, 4, 6, 8):
                        suffix += ":32"
                    if first_piece:
                        if ev.dynamic != last_dyn:
                            suffix += ev.dynamic
                            last_dyn = ev.dynamic
                        if ev.tech.harmonic:
                            suffix += r"\flageolet"
                        if ev.tech.staccato:
                            suffix += "-."
                        if ev.tech.label != last_tech:
                            suffix += f'^"{ev.tech.label}"'
                            last_tech = ev.tech.label
                        first_piece = False
                    if chunk_idx < total_note_chunks - 1:
                        suffix += "~"
                    bars_tokens[bar_idx].append(f"{pitch_tok}{d_str}{suffix}")
                    chunk_idx += 1
            pos += take
            rem -= take

    for b_idx, toks in enumerate(bars_tokens):
        bar_num = b_idx + 1
        if is_top_staff and bar_num in tempo_bars:
            lines.append(tempo_bars[bar_num])
        bar_str = " ".join(toks)
        if bar_num == TOTAL_BARS:
            lines.append(f'{bar_str} | \\bar "||"')
        else:
            lines.append(f"{bar_str} |")

    # Note: render_staff adds \clef when clef is passed, while render_piano_staff sets treble/bass itself
    _ = clef
    return "\n".join(lines)


def verify_invariants(
    bach_notes: list[tuple[str, int, int, int]],
    events: dict[str, list[StaffEvent]],
    score_ly_text: str,
) -> dict[str, int | float]:
    """Verify bar totals, ranges, 100% Bach fidelity, pointillistic balance, and ending."""
    # 1. Non-overlapping & playable bounds per staff
    total_notes = 0
    min_midi = 127
    max_midi = 0
    per_staff_counts: dict[str, int] = {}

    for staff in STAFF_ORDER:
        low = int(STAFF_SPECS[staff]["low"])
        high = int(STAFF_SPECS[staff]["high"])
        evs = events[staff]
        per_staff_counts[staff] = len(evs)
        total_notes += len(evs)
        prev_end = 0
        for ev in evs:
            assert ev.start_16 >= prev_end, f"{staff} overlap at {ev.start_16} < {prev_end}"
            assert ev.dur_16 > 0 and ev.start_16 + ev.dur_16 <= TOTAL_16THS
            assert low <= ev.midi <= high, f"{staff} midi {ev.midi} out of [{low}, {high}]"
            min_midi = min(min_midi, ev.midi)
            max_midi = max(max_midi, ev.midi)
            prev_end = ev.start_16 + ev.dur_16

    # 2. Every staff plays >= 15 notes and <= 35% of total notes
    for staff, cnt in per_staff_counts.items():
        assert cnt >= 15, f"{staff} too sparse: {cnt} notes (< 15)"
        assert cnt <= 0.35 * total_notes, f"{staff} dominates texture: {cnt}/{total_notes}"

    # 3. 100% Bach chorale fidelity (all 351 notes present at exact onset & pitch class)
    onsets: dict[int, set[int]] = {}
    for staff in STAFF_ORDER:
        for ev in events[staff]:
            onsets.setdefault(ev.start_16, set()).add(ev.midi % 12)
    for idx, (voice, t_16, _, midi) in enumerate(bach_notes):
        pcs = onsets.get(t_16, set())
        assert (midi % 12) in pcs, f"Missing Bach note {idx} ({voice} t={t_16} midi={midi})"

    # 4. At least 8 distinct extended-technique labels in score.ly
    found_techs = set(re.findall(r'\^"([^"]+)"', score_ly_text))
    assert len(found_techs) >= 8, f"Expected >= 8 extended techniques, got {len(found_techs)}: {found_techs}"

    # 5. Final bar (m. 44 -> 688..703) contains only F-major Tierce de Picardie {5, 9, 0}
    m44_notes = [
        ev for staff in STAFF_ORDER for ev in events[staff] if ev.start_16 >= 688
    ]
    assert len(m44_notes) > 0, "Final bar m. 44 is empty"
    for ev in m44_notes:
        assert (ev.midi % 12) in {5, 9, 0}, f"Non-Tierce de Picardie pc in m. 44: {ev}"
    assert '\\bar "||"' in score_ly_text

    # Duration: mm. 1-38 @ 64 bpm (38*4 beats) + mm. 39-44 @ 52 bpm (6*4 beats)
    est_sec = 38 * 4 * (60.0 / 64.0) + 6 * 4 * (60.0 / 52.0)
    return {
        "bars": TOTAL_BARS,
        "total_notes": total_notes,
        "bach_notes": len(bach_notes),
        "tech_count": len(found_techs),
        "min_midi": min_midi,
        "max_midi": max_midi,
        "est_duration_sec": round(est_sec, 2),
    }


def generate_score() -> Path:
    """Build score.ly for Piece 015 and verify all invariants."""
    bach_notes = load_bach_chorale()
    events = build_score_events(bach_notes)

    staff_ly = {
        staff: staff_events_to_ly(staff, events[staff], is_top_staff=(staff == "flute"))
        for staff in STAFF_ORDER
    }

    staves: list[str] = []
    for staff in ("flute", "clarinet", "eguitar", "percussion"):
        spec = STAFF_SPECS[staff]
        staves.append(
            render_staff(
                music=staff_ly[staff],
                name=str(spec["name"]),
                short_name=str(spec["short"]),
                midi_instrument=str(spec["midi_inst"]),
                clef=str(spec["clef"]),
            )
        )
    staves.append(
        render_piano_staff(
            right_music=staff_ly["piano_rh"],
            left_music=staff_ly["piano_lh"],
            name="Piano",
            short_name="Pno.",
            midi_instrument="acoustic grand",
        )
    )
    for staff in ("violin", "viola", "cello", "contrabass"):
        spec = STAFF_SPECS[staff]
        staves.append(
            render_staff(
                music=staff_ly[staff],
                name=str(spec["name"]),
                short_name=str(spec["short"]),
                midi_instrument=str(spec["midi_inst"]),
                clef=str(spec["clef"]),
            )
        )

    ensemble_group = render_staff_group(staves, group_type="StaffGroup")
    header = render_header(
        title="Ich ruf zu dir (Pointillistic Refractions)",
        subtitle="Ethereal Pointillistic Arrangement after J. S. Bach (BWV 177.5 / 639) for Crash Ensemble",
        composer="Sebastian Adams",
        date="2026-12-04",
        model="gemini-2.5-pro",
        instrumentation="Flute, Clarinet in Bb, Electric Guitar, Percussion, Piano, Strings",
        copyright_text=UNLICENSE_COPYRIGHT,
        tagline=UNLICENSE_COPYRIGHT,
    )
    score_ly = render_score(
        staves=[ensemble_group],
        header=header,
        version="2.24.4",
        include_midi=True,
    )
    write_lilypond(SCORE_PATH, score_ly)

    stats = verify_invariants(bach_notes, events, score_ly)
    print(
        f"All invariants verified: bars={stats['bars']}, "
        f"notes={stats['total_notes']}, "
        f"bach_notes={stats['bach_notes']}/{stats['bach_notes']}, "
        f"techniques={stats['tech_count']}, "
        f"midi_range=[{stats['min_midi']}, {stats['max_midi']}], "
        f"est_duration_sec={stats['est_duration_sec']}"
    )
    return SCORE_PATH


if __name__ == "__main__":
    generate_score()
