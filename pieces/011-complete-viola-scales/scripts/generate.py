#!/usr/bin/env python3
"""Generator for Piece 011: Complete Viola Scales.

All 24 major and melodic minor scales ordered in Circle-of-Fifths relative
pairs, laid out as a rhythmic/bowing conservatory exercise in 4/4 (4 = 104 BPM)
with diatonically exact LilyPond spellings, key signatures, idiomatic alto/treble
clef changes, slurs, bowings, dynamics, string markings, and physics-verified
viola fingerings.
"""

from __future__ import annotations

import sys
from dataclasses import dataclass
from pathlib import Path

# Allow running standalone via `PYTHONPATH=shared/python` or directly via uv
REPO_ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(REPO_ROOT / "shared" / "python"))

from vibe_lib.lily import (  # noqa: E402
    UNLICENSE_COPYRIGHT,
    render_header,
    render_score,
    render_staff,
    write_lilypond,
)

PIECE_DIR = Path(__file__).resolve().parent.parent
SCORE_PATH = PIECE_DIR / "score.ly"

# Viola open strings: C3=48 (IV), G3=55 (III), D4=62 (II), A4=69 (I)
OPEN_STRINGS = (48, 55, 62, 69)
STRING_NUMERALS = ("IV", "III", "II", "I")

LETTERS = ("c", "d", "e", "f", "g", "a", "b")
NATURAL_PC = (0, 2, 4, 5, 7, 9, 11)
ACC_SUFFIX = {-2: "eses", -1: "es", 0: "", 1: "is", 2: "isis"}

MAJOR_OFFSETS = (0, 2, 4, 5, 7, 9, 11)
MELODIC_MINOR_ASC_OFFSETS = (0, 2, 3, 5, 7, 9, 11)
MELODIC_MINOR_DESC_OFFSETS = (0, 2, 3, 5, 7, 8, 10)


@dataclass(frozen=True)
class ScaleSpec:
    number: int
    name: str
    mode: str           # "major" or "minor"
    ly_key: str         # LilyPond pitch of key signature
    tonic_letter: int   # 0=C .. 6=B
    tonic_midi: int     # 48..59
    octaves: int        # 2 or 3


# 24 scales in Circle-of-Fifths relative Major / Melodic Minor pairs
SCALES: tuple[ScaleSpec, ...] = (
    ScaleSpec(1, "C Major", "major", "c", 0, 48, 3),
    ScaleSpec(2, "A Melodic Minor", "minor", "a", 5, 57, 2),
    ScaleSpec(3, "G Major", "major", "g", 4, 55, 3),
    ScaleSpec(4, "E Melodic Minor", "minor", "e", 2, 52, 3),
    ScaleSpec(5, "D Major", "major", "d", 1, 50, 3),
    ScaleSpec(6, "B Melodic Minor", "minor", "b", 6, 59, 2),
    ScaleSpec(7, "A Major", "major", "a", 5, 57, 2),
    ScaleSpec(8, "F# Melodic Minor", "minor", "fis", 3, 54, 3),
    ScaleSpec(9, "E Major", "major", "e", 2, 52, 3),
    ScaleSpec(10, "C# Melodic Minor", "minor", "cis", 0, 49, 3),
    ScaleSpec(11, "B Major", "major", "b", 6, 59, 2),
    ScaleSpec(12, "G# Melodic Minor", "minor", "gis", 4, 56, 2),
    ScaleSpec(13, "Gb Major", "major", "ges", 4, 54, 3),
    ScaleSpec(14, "Eb Melodic Minor", "minor", "es", 2, 51, 3),
    ScaleSpec(15, "Db Major", "major", "des", 1, 49, 3),
    ScaleSpec(16, "Bb Melodic Minor", "minor", "bes", 6, 58, 2),
    ScaleSpec(17, "Ab Major", "major", "as", 5, 56, 2),
    ScaleSpec(18, "F Melodic Minor", "minor", "f", 3, 53, 3),
    ScaleSpec(19, "Eb Major", "major", "es", 2, 51, 3),
    ScaleSpec(20, "C Melodic Minor", "minor", "c", 0, 48, 3),
    ScaleSpec(21, "Bb Major", "major", "bes", 6, 58, 2),
    ScaleSpec(22, "G Melodic Minor", "minor", "g", 4, 55, 3),
    ScaleSpec(23, "F Major", "major", "f", 3, 53, 3),
    ScaleSpec(24, "D Melodic Minor", "minor", "d", 1, 50, 3),
)


@dataclass(frozen=True)
class ScaleNote:
    midi: int
    letter_idx: int
    ly_pitch: str
    string_idx: int
    finger: int


def spell_midi_diatonic(letter_idx: int, target_midi: int) -> str:
    """Spell target_midi strictly using diatonic letter_idx and LilyPond octaves."""
    nat_pc = NATURAL_PC[letter_idx]
    base_oct = (target_midi // 12) - 1
    for oct_num in (base_oct - 1, base_oct, base_oct + 1):
        base_midi = 12 * (oct_num + 1) + nat_pc
        diff = target_midi - base_midi
        if -2 <= diff <= 2:
            rel_oct = oct_num - 3  # c' (octave 4) -> 1 apostrophe
            oct_mark = "'" * rel_oct if rel_oct > 0 else ("," * (-rel_oct) if rel_oct < 0 else "")
            return f"{LETTERS[letter_idx]}{ACC_SUFFIX[diff]}{oct_mark}"
    raise ValueError(f"Cannot spell MIDI {target_midi} as letter {LETTERS[letter_idx]}")


def build_scale_pitches(spec: ScaleSpec) -> list[tuple[int, int, str]]:
    """Return full ascending+descending list of (midi, letter_idx, ly_pitch)."""
    asc_offsets = MAJOR_OFFSETS if spec.mode == "major" else MELODIC_MINOR_ASC_OFFSETS
    desc_offsets = MAJOR_OFFSETS if spec.mode == "major" else MELODIC_MINOR_DESC_OFFSETS

    notes: list[tuple[int, int, str]] = []
    # Ascending: 0 .. 7*octaves (includes peak)
    for step in range(spec.octaves * 7 + 1):
        oct_i, deg = divmod(step, 7)
        midi = spec.tonic_midi + 12 * oct_i + asc_offsets[deg]
        letter_idx = (spec.tonic_letter + step) % 7
        notes.append((midi, letter_idx, spell_midi_diatonic(letter_idx, midi)))

    # Descending: 7*octaves - 1 .. 0
    for step in range(spec.octaves * 7 - 1, -1, -1):
        oct_i, deg = divmod(step, 7)
        midi = spec.tonic_midi + 12 * oct_i + desc_offsets[deg]
        letter_idx = (spec.tonic_letter + step) % 7
        notes.append((midi, letter_idx, spell_midi_diatonic(letter_idx, midi)))

    return notes


def _expand_runs(runs: tuple[tuple[int, tuple[int, ...]], ...]) -> list[tuple[int, int]]:
    out: list[tuple[int, int]] = []
    for s_idx, fingers in runs:
        for f in fingers:
            out.append((s_idx, f))
    return out


def finger_scale(spec: ScaleSpec) -> list[tuple[int, int]]:
    """Assign (string_idx, finger) across the full ascending+descending scale."""
    t = spec.tonic_midi
    is_minor = spec.mode == "minor"

    if t == 48:  # C Major / C Melodic Minor (3 oct)
        asc = _expand_runs((
            (0, (0, 1, 2, 3)),
            (1, (0, 1, 2, 3)),
            (2, (0, 1, 2, 3)),
            (3, (0, 1, 2)),
            (3, (1, 2, 3)),
            (3, (1, 2, 3, 4)),
        ))
        if not is_minor:
            desc = _expand_runs((
                (3, (4, 3, 2, 1)),
                (3, (3, 2, 1)),
                (3, (2, 1)),
                (2, (4, 3, 2, 1)),
                (1, (4, 3, 2, 1)),
                (0, (4, 3, 2, 1, 0)),
            ))
        else:
            # Open D4(0) avoids Ab3..D4 augmented-fourth stretch on G string
            desc = _expand_runs((
                (3, (4, 3, 2, 1)),
                (3, (3, 2, 1)),
                (3, (2, 1)),
                (2, (4, 3, 2, 1, 0)),
                (1, (3, 2, 1)),
                (0, (4, 3, 2, 1, 0)),
            ))

    elif t in (49, 50, 51, 52):  # Db/C#, D, Eb, E (3 oct)
        asc = _expand_runs((
            (0, (1, 2, 3, 4)),
            (1, (1, 2, 3, 4)),
            (2, (1, 2, 3, 4)),
            (3, (1, 2, 3)),
            (3, (1, 2, 3)),
            (3, (1, 2, 3, 4)),
        ))
        if t == 49 and is_minor:
            # A4=69 is open A(0) in C# Melodic Minor descending
            desc = _expand_runs((
                (3, (4, 3, 2, 1)),
                (3, (3, 2, 1)),
                (3, (2, 1, 0)),
                (2, (4, 3, 2, 1)),
                (1, (4, 3, 2, 1)),
                (0, (4, 3, 2, 1)),
            ))
        else:
            desc = _expand_runs((
                (3, (4, 3, 2, 1)),
                (3, (3, 2, 1)),
                (3, (3, 2, 1)),
                (2, (4, 3, 2, 1)),
                (1, (4, 3, 2, 1)),
                (0, (4, 3, 2, 1)),
            ))

    elif t == 53:  # F Major / F Melodic Minor (3 oct)
        if not is_minor:
            asc = _expand_runs((
                (0, (3,)),
                (1, (0, 1, 2, 3)),
                (2, (0, 1, 2, 3)),
                (3, (0, 1, 2)),
                (3, (1, 2, 3)),
                (3, (1, 2, 3)),
                (3, (1, 2, 3, 4)),
            ))
            desc = _expand_runs((
                (3, (4, 3, 2, 1)),
                (3, (3, 2, 1)),
                (3, (3, 2, 1)),
                (3, (2, 1)),
                (2, (4, 3, 2, 1)),
                (1, (4, 3, 2, 1)),
                (0, (4, 3)),
            ))
        else:
            # Ab4(4) on D string before A:(1,2) in ascending; mirror with Eb4/Ab3 descending
            asc = _expand_runs((
                (0, (3,)),
                (1, (0, 1, 2, 3)),
                (2, (0, 1, 2, 3, 4)),
                (3, (1, 2)),
                (3, (1, 2, 3)),
                (3, (1, 2, 3)),
                (3, (1, 2, 3, 4)),
            ))
            desc = _expand_runs((
                (3, (4, 3, 2, 1)),
                (3, (3, 2, 1)),
                (3, (3, 2, 1)),
                (3, (2, 1)),
                (2, (4, 3, 2, 1)),
                (1, (4, 3, 2, 1)),
                (0, (4, 3)),
            ))

    elif t == 54:  # Gb Major / F# Melodic Minor (3 oct)
        if not is_minor:
            asc = _expand_runs((
                (0, (3,)),
                (1, (1, 2, 3, 4)),
                (2, (1, 2, 3, 4)),
                (3, (1, 2, 3)),
                (3, (1, 2, 3)),
                (3, (1, 2, 3)),
                (3, (1, 2, 3, 4)),
            ))
            desc = _expand_runs((
                (3, (4, 3, 2, 1)),
                (3, (3, 2, 1)),
                (3, (3, 2, 1)),
                (3, (3, 2, 1)),
                (2, (4, 3, 2, 1)),
                (1, (4, 3, 2, 1)),
                (0, (3,)),
            ))
        else:
            asc = _expand_runs((
                (0, (3,)),
                (1, (1, 2, 3, 4)),
                (2, (1, 2, 3, 4)),
                (3, (0, 1, 2)),
                (3, (1, 2, 3)),
                (3, (1, 2, 3)),
                (3, (1, 2, 3, 4)),
            ))
            # Open A4(0) and open D4(0) avoid G#4..D4 6-semitone stretch on D string
            desc = _expand_runs((
                (3, (4, 3, 2, 1)),
                (3, (3, 2, 1)),
                (3, (3, 2, 1)),
                (3, (2, 1, 0)),
                (2, (3, 2, 1, 0)),
                (1, (4, 3, 2, 1)),
                (0, (3,)),
            ))

    elif t == 55:  # G Major / G Melodic Minor (3 oct)
        asc = _expand_runs((
            (1, (0, 1, 2, 3)),
            (2, (0, 1, 2, 3)),
            (3, (0, 1, 2, 3)),
            (3, (1, 2, 3)),
            (3, (1, 2, 3)),
            (3, (1, 2, 3, 4)),
        ))
        if not is_minor:
            desc = _expand_runs((
                (3, (4, 3, 2, 1)),
                (3, (3, 2, 1)),
                (3, (3, 2, 1)),
                (3, (3, 2, 1)),
                (2, (4, 3, 2, 1)),
                (1, (4, 3, 2, 1, 0)),
            ))
        else:
            # Open A4(0) avoids A4..Eb4 tritone stretch on D string
            desc = _expand_runs((
                (3, (4, 3, 2, 1)),
                (3, (3, 2, 1)),
                (3, (3, 2, 1)),
                (3, (3, 2, 1, 0)),
                (2, (3, 2, 1)),
                (1, (4, 3, 2, 1, 0)),
            ))

    else:  # Ab/G#, A, Bb, B (56..59, 2 oct)
        asc = _expand_runs((
            (1, (1, 2, 3, 4)),
            (2, (1, 2, 3, 4)),
            (3, (1, 2, 3)),
            (3, (1, 2, 3, 4)),
        ))
        desc = _expand_runs((
            (3, (4, 3, 2, 1)),
            (3, (3, 2, 1)),
            (2, (4, 3, 2, 1)),
            (1, (4, 3, 2, 1)),
        ))

    expected_half = spec.octaves * 7 + 1
    assert len(asc) == expected_half, f"{spec.name}: asc len {len(asc)} != {expected_half}"
    assert len(desc) == expected_half, f"{spec.name}: desc len {len(desc)} != {expected_half}"
    assert asc[-1] == desc[0], f"{spec.name}: peak fingering mismatch asc={asc[-1]} desc={desc[0]}"
    return asc + desc[1:]


def build_all_scales() -> list[tuple[ScaleSpec, list[ScaleNote]]]:
    """Build complete pitch + fingering data for all 24 scales."""
    built: list[tuple[ScaleSpec, list[ScaleNote]]] = []
    for spec in SCALES:
        pitches = build_scale_pitches(spec)
        fingerings = finger_scale(spec)
        assert len(pitches) == len(fingerings)
        scale_notes = [
            ScaleNote(
                midi=m,
                letter_idx=li,
                ly_pitch=ly_p,
                string_idx=s_idx,
                finger=f,
            )
            for (m, li, ly_p), (s_idx, f) in zip(pitches, fingerings)
        ]
        built.append((spec, scale_notes))
    return built


def verify_viola_fingerings(built: list[tuple[ScaleSpec, list[ScaleNote]]]) -> dict[str, int]:
    """Assert playability, ergonomic hand-frame stretches, crossings, shifts, and completeness."""
    major_pcs = {spec.tonic_midi % 12 for spec, _ in built if spec.mode == "major"}
    minor_pcs = {spec.tonic_midi % 12 for spec, _ in built if spec.mode == "minor"}
    assert major_pcs == set(range(12)), f"Missing major pitch classes: {set(range(12)) - major_pcs}"
    assert minor_pcs == set(range(12)), f"Missing minor pitch classes: {set(range(12)) - minor_pcs}"
    assert len(built) == 24

    total_bars = 0
    total_notes = 0
    shifted_notes = 0

    for spec, notes in built:
        total_bars += 2 * spec.octaves + 1
        total_notes += len(notes)

        # Diatonic spelling completeness: every 7 consecutive steps in asc and desc covers all 7 letters
        half = spec.octaves * 7
        for o in range(spec.octaves):
            asc_letters = {n.letter_idx for n in notes[o * 7 : (o + 1) * 7]}
            desc_letters = {n.letter_idx for n in notes[half + o * 7 : half + (o + 1) * 7]}
            assert asc_letters == set(range(7)), f"{spec.name} asc oct {o} letters={asc_letters}"
            assert desc_letters == set(range(7)), f"{spec.name} desc oct {o} letters={desc_letters}"

        # Individual note checks
        for i, n in enumerate(notes):
            assert 48 <= n.midi <= 91, f"{spec.name}[{i}] MIDI {n.midi} out of viola range"
            assert n.string_idx in (0, 1, 2, 3)
            assert n.finger in (0, 1, 2, 3, 4)
            open_p = OPEN_STRINGS[n.string_idx]
            assert n.midi >= open_p, f"{spec.name}[{i}] pitch {n.midi} below open string {open_p}"
            if n.finger == 0:
                assert n.midi == open_p, f"{spec.name}[{i}] finger 0 must be open string {open_p}, got {n.midi}"
            else:
                assert n.midi - open_p >= n.finger, (
                    f"{spec.name}[{i}] impossible finger {n.finger} for {n.midi} on str {n.string_idx}"
                )
                if n.string_idx < 3:
                    assert n.midi - open_p <= 10, (
                        f"{spec.name}[{i}] too high on lower str {n.string_idx}: {n.midi}"
                    )
                if n.string_idx == 3 and n.midi >= 74:
                    shifted_notes += 1

        # Segment into non-shifting stopped runs and validate adjacent transitions
        stopped_run: list[ScaleNote] = []

        def _flush_run() -> None:
            if len(stopped_run) >= 2:
                span = max(x.midi for x in stopped_run) - min(x.midi for x in stopped_run)
                assert span <= 5, f"{spec.name}: hand-frame stretch {span} > 5 in {stopped_run}"
            stopped_run.clear()

        for i, cur in enumerate(notes):
            if i > 0:
                prev = notes[i - 1]
                s_diff = abs(cur.string_idx - prev.string_idx)
                assert s_diff <= 1, f"{spec.name}[{i}]: non-adjacent string jump {prev.string_idx}->{cur.string_idx}"
                is_asc_leg = i <= half
                if cur.string_idx == prev.string_idx and cur.finger != 0 and prev.finger != 0:
                    f_delta = cur.finger - prev.finger
                    p_delta = cur.midi - prev.midi
                    if is_asc_leg:
                        if f_delta == 1:
                            assert 1 <= p_delta <= 2, f"{spec.name}[{i}]: bad asc finger step {prev}->{cur}"
                        else:
                            # Ascending shift must land on finger 1 from finger >= 2
                            assert cur.finger == 1 and prev.finger >= 2, (
                                f"{spec.name}[{i}]: invalid asc shift {prev}->{cur}"
                            )
                            _flush_run()
                    else:
                        if f_delta == -1:
                            assert -2 <= p_delta <= -1, f"{spec.name}[{i}]: bad desc finger step {prev}->{cur}"
                        else:
                            # Descending shift must leave from finger 1 to finger >= 2
                            assert prev.finger == 1 and cur.finger >= 2, (
                                f"{spec.name}[{i}]: invalid desc shift {prev}->{cur}"
                            )
                            _flush_run()
                else:
                    _flush_run()
            if cur.finger != 0:
                stopped_run.append(cur)
            else:
                _flush_run()
        _flush_run()

    assert total_bars == 152, f"Expected 152 bars, got {total_bars}"
    assert total_notes == 920, f"Expected 920 notes, got {total_notes}"
    stats = {
        "scales": len(built),
        "total_bars": total_bars,
        "total_notes": total_notes,
        "shifted_notes": shifted_notes,
    }
    print(f"All invariants verified: {stats}")
    return stats


def _format_note(
    note: ScaleNote,
    dur: str,
    suffix: str = "",
) -> str:
    return f"{note.ly_pitch}{dur}-{note.finger}{suffix}"


def render_scale_bars(spec: ScaleSpec, notes: list[ScaleNote], is_first_scale: bool, is_last_scale: bool) -> list[str]:
    """Render LilyPond measure lines for one complete scale exercise."""
    lines: list[str] = []
    if is_first_scale:
        lines.append('\\tempo "Moderato, cantabile e studiato" 4 = 104')
        lines.append("\\time 4/4")
    lines.append(f"\\key {spec.ly_key} \\{spec.mode}")

    half = spec.octaves * 7  # peak index (21 for 3 oct, 14 for 2 oct)
    first_a_shift_idx = next(
        (i for i, n in enumerate(notes) if n.string_idx == 3 and n.midi >= 74),
        None,
    )

    num_octave_bars = 2 * spec.octaves  # 6 for 3-oct, 4 for 2-oct
    treble_bar = 2 if spec.octaves == 3 else 1
    alto_return_bar = 4 if spec.octaves == 3 else 3
    global_bar_offset = sum(2 * s.octaves + 1 for s in SCALES[: spec.number - 1])

    for b in range(num_octave_bars):
        bar_num = global_bar_offset + b + 1
        start = b * 7
        chunk = notes[start : start + 7]

        prefix = ""
        if b == treble_bar:
            prefix = "\\clef treble "
        elif b == alto_return_bar:
            prefix = "\\clef alto "

        tokens: list[str] = []
        for k, n in enumerate(chunk):
            g_idx = start + k
            dur = "4" if k == 0 else "8"
            suf = ""
            if k == 0:
                suf += "--"
            if k == 1:
                suf += "("
            if k == 6:
                suf += ")"

            # Dynamics and hairpins
            if b == 0 and k == 0:
                suf += "\\mf"
            elif b == 0 and k == 1:
                suf += "\\<"
            elif g_idx == half:
                suf += "\\f"
            elif b == spec.octaves and k == 1:
                suf += "\\>"

            # Bowings on beat 1 (down-bow) and beat 2 (up-bow)
            if k == 0:
                suf += "\\downbow"
            elif k == 1:
                suf += "\\upbow"

            # String markings below staff
            if b == 0 and k == 0:
                suf += f'_"{STRING_NUMERALS[n.string_idx]}"'
            elif g_idx == first_a_shift_idx:
                suf += '_"I"'

            # Exercise heading above Bar 1 beat 1
            if b == 0 and k == 0:
                label = f"{spec.number}. {spec.name} ({spec.octaves} oct.)"
                suf += f'^\\markup \\bold "{label}"'

            tokens.append(_format_note(n, dur, suf))

        lines.append(f"{prefix}{' '.join(tokens)} | % m.{bar_num}")

    # Final tonic bar
    final_bar_num = global_bar_offset + num_octave_bars + 1
    final_note = notes[-1]
    end_barline = '\\bar "||"'
    line_break = "" if is_last_scale else " \\break"
    final_tok = _format_note(final_note, "2.", "\\mf\\downbow")
    lines.append(f"{final_tok} r4 {end_barline}{line_break} | % m.{final_bar_num}")
    return lines


def render_piece() -> str:
    """Render full LilyPond score for Piece 011."""
    built = build_all_scales()
    verify_viola_fingerings(built)

    music_lines: list[str] = []
    for idx, (spec, notes) in enumerate(built):
        if idx > 0:
            music_lines.append("")
        music_lines.extend(
            render_scale_bars(
                spec,
                notes,
                is_first_scale=(idx == 0),
                is_last_scale=(idx == len(built) - 1),
            )
        )

    staff = render_staff(
        music="\n".join(music_lines),
        name="Viola",
        short_name="Vla.",
        midi_instrument="viola",
        clef="alto",
    )

    header = render_header(
        title="Complete Viola Scales",
        subtitle="All 24 Major and Melodic Minor Scales with Fingerings",
        composer="Sebastian Adams",
        date="2026-12-01",
        model="gemini-2.5-pro",
        instrumentation="Viola",
        copyright_text=UNLICENSE_COPYRIGHT,
        tagline=UNLICENSE_COPYRIGHT,
    )

    # Extra spacing so exercise headers above staves and string markings below have clear breathing room
    extra_layout = (
        "\\context {\n"
        "      \\Staff\n"
        "      \\override VerticalAxisGroup.staff-staff-spacing.minimum-distance = #14\n"
        "    }"
    )

    return render_score(
        staves=[staff],
        header=header,
        version="2.24.4",
        include_midi=True,
        extra_layout=extra_layout,
    )


def main() -> None:
    ly_text = render_piece()
    write_lilypond(SCORE_PATH, ly_text)
    print(f"Wrote {SCORE_PATH}")


if __name__ == "__main__":
    main()
