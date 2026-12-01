#!/usr/bin/env python3
"""Generator for Piece 012: Lied des Skibidi.

A Schubert-style tragic art song in D minor (72 bars of 6/8 at 4. = 52 BPM)
for Medium Voice and Piano, setting original tragic Skibidi Toilet lyrics
across four stanzas with rolling Gretchen-style accompaniment, Neapolitan
bII sighs, a D-major 'Fruhlingstraum' central dream, German augmented-sixth
approaches to a dramatic F5 climax, and a hollow 'Der Leiermann' open-fifth coda.

Uses separate `\\new Voice = "vocal"` + `\\new Lyrics \\lyricsto "vocal"` so
both LilyPond 2.24.4 typesetting and `python-ly` MusicXML export succeed cleanly.
"""

from __future__ import annotations

import re
import sys
from dataclasses import dataclass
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
    write_lilypond,
)

PIECE_DIR = Path(__file__).resolve().parent.parent
SCORE_PATH = PIECE_DIR / "score.ly"

TOTAL_BARS = 72

# Duration tokens in eighth-note units (6/8 measure == Fraction(6, 1))
DUR_EIGHTHS: dict[str, Fraction] = {
    "16": Fraction(1, 2),
    "8": Fraction(1, 1),
    "8.": Fraction(3, 2),
    "4": Fraction(2, 1),
    "4.": Fraction(3, 1),
    "2": Fraction(4, 1),
    "2.": Fraction(6, 1),
}

NOTE_BASE_PC = {"c": 0, "d": 2, "e": 4, "f": 5, "g": 7, "a": 9, "b": 11}
DYNS = ("\\ppp", "\\pp", "\\p", "\\mp", "\\mf", "\\f", "\\ff", "\\fff")
LY_PITCH_RE = re.compile(r"^([a-g])((?:is|es)*)([',]*)$")
LY_TOKEN_DUR_RE = re.compile(r"^(?:<[a-g',ises\s]+>|[a-gr](?:is|es)*[',]*)(16|8\.|8|4\.|4|2\.|2)")


@dataclass(frozen=True)
class VAtom:
    """Single rhythmic/melodic atom in a vocal measure."""

    pitch: str               # LilyPond pitch (e.g. "d'", "ees''", "r")
    dur: str                 # Key in DUR_EIGHTHS
    syll: str | None = None  # Lyric token (consumed iff non-rest & non-melisma-cont)
    dyn: str | None = None
    hp: str | None = None    # "<", ">", "!"
    slur_start: bool = False
    slur_end: bool = False
    tie: bool = False
    text: str | None = None  # Above-staff expressive marking


@dataclass(frozen=True)
class PianoBar:
    """One 6/8 measure of piano RH & LH tokens with optional key-sig change."""

    rh: str
    lh: str
    key_change: str | None = None


def ly_pitch_to_midi(token: str) -> int:
    """Parse a LilyPond pitch token to MIDI note number."""
    m = LY_PITCH_RE.match(token)
    if not m:
        raise ValueError(f"Invalid LilyPond pitch: {token}")
    letter, acc_str, oct_str = m.groups()
    pc = NOTE_BASE_PC[letter]
    pc += acc_str.count("is")
    pc -= acc_str.count("es")
    oct_num = 3 + oct_str.count("'") - oct_str.count(",")
    return 12 * (oct_num + 1) + pc


def _measure_duration(tokens_str: str) -> Fraction:
    """Verify total eighth-note duration of a bar of LilyPond tokens."""
    # Strip quoted strings and collapse chords <...> before token splitting
    no_quotes = re.sub(r'"[^"]*"', "", tokens_str)
    collapsed = re.sub(r"<[^>]+>", "<c>", no_quotes)
    total = Fraction(0)
    for raw in collapsed.split():
        if raw.startswith("\\") or raw.startswith("%") or raw.startswith("|") or raw == "~":
            continue
        m = LY_TOKEN_DUR_RE.match(raw)
        if not m:
            raise ValueError(f"Unrecognized rhythmic token '{raw}' in bar: {tokens_str}")
        total += DUR_EIGHTHS[m.group(1)]
    return total


def roll(p1: str, p2: str, p3: str, p4: str, p5: str, p6: str, mod1: str = "", mod_last: str = "") -> str:
    """Gretchen-style rolling 6/8 broken-chord figure."""
    return f"{p1}8({mod1} {p2}8 {p3}8 {p4}8 {p5}8 {p6}8{mod_last})"


def roll3(p1: str, p2: str, p3: str, mod1: str = "", mod_last: str = "") -> str:
    """Repeated three-eighth broken chord vortex (p1 p2 p3 p1 p2 p3)."""
    return roll(p1, p2, p3, p1, p2, p3, mod1=mod1, mod_last=mod_last)


def wave(p1: str, p2: str, p3: str, p4: str, mod1: str = "", mod_last: str = "") -> str:
    """Schubertian arched arpeggio (p1 p2 p3 p4 p3 p2)."""
    return roll(p1, p2, p3, p4, p3, p2, mod1=mod1, mod_last=mod_last)


def hammer(chord1: str, chord2: str | None = None, mod1: str = "", mod4: str = "", mod6: str = "") -> str:
    """Erlkonig/Doppelganger hammering eighths in 6/8."""
    c2 = chord2 or chord1
    return f"{chord1}8{mod1} {chord1}8 {chord1}8 {c2}8{mod4} {c2}8 {c2}8{mod6}"


def v_bar(*atoms: VAtom) -> list[VAtom]:
    """Wrap vocal atoms and assert exact 6/8 bar duration."""
    tot = sum((DUR_EIGHTHS[a.dur] for a in atoms), Fraction(0))
    assert tot == Fraction(6, 1), f"Vocal bar sum {tot} != 6/8: {atoms}"
    return list(atoms)


def build_score_data() -> tuple[list[list[VAtom]], dict[int, str], list[PianoBar]]:
    """Construct all 72 bars of Medium Voice and Piano accompaniment."""
    vocal_bars: list[list[VAtom]] = []
    vocal_keys: dict[int, str] = {1: "d \\minor", 41: "d \\major", 53: "d \\minor"}
    piano_bars: list[PianoBar] = []

    # ── Prelude (mm. 1–4, D minor, dolente) ────────────────────────────────
    for _ in range(4):
        vocal_bars.append(v_bar(VAtom("r", "2.")))
    piano_bars.extend([
        PianoBar(roll("a", "d'", "f'", "e'", "f'", "d'", mod1="\\p^\"dolente\""), "d2."),
        PianoBar(roll3("a", "d'", "f'"), "c2."),
        PianoBar(roll("g", "d'", "g'", "d'", "bes", "d'"), "bes,2."),
        PianoBar(roll("a", "e'", "g'", "e'", "cis'", "e'"), "a,2."),
    ])

    # ── Stanza 1 (mm. 5–20, D minor -> F major -> Eb Neapolitan -> A7 -> Dm) ─
    vocal_bars.extend([
        # mm. 5-8: Cold stands the por-ce-lain in win-ter rain,
        v_bar(
            VAtom("a'", "4.", "Cold", dyn="p", text="semplice, dolente"),
            VAtom("f'", "4", "stands"),
            VAtom("d'", "8", "the"),
        ),
        v_bar(
            VAtom("g'", "4", "por-", hp="<"),
            VAtom("bes'", "8", "-ce-"),
            VAtom("a'", "4", "-lain"),
            VAtom("g'", "8", "in"),
        ),
        v_bar(
            VAtom("f'", "4.", "win-", dyn="mp"),
            VAtom("e'", "4.", "-ter", hp=">"),
        ),
        v_bar(
            VAtom("d'", "4.", "rain,", dyn="p"),
            VAtom("r", "4."),
        ),
        # mm. 9-12: A lone-ly face a-ri-ses out of the deep,
        v_bar(
            VAtom("c''", "4.", "A", dyn="mp"),
            VAtom("a'", "4", "lone-"),
            VAtom("f'", "8", "-ly"),
        ),
        v_bar(
            VAtom("g'", "4", "face", hp="<"),
            VAtom("a'", "8", "a-"),
            VAtom("bes'", "4", "-ri-"),
            VAtom("d''", "8", "-ses"),
        ),
        v_bar(
            VAtom("a'", "4.", "out", dyn="f", hp=">"),
            VAtom("f'", "4", "of"),
            VAtom("e'", "8", "the"),
        ),
        v_bar(
            VAtom("d'", "4.", "deep,", dyn="p"),
            VAtom("r", "4."),
        ),
        # mm. 13-16: Brr, Ski-bi-di dop, dop, dop, yes, yes,
        v_bar(
            VAtom("r", "4"),
            VAtom("d'", "8", "Brr,", dyn="pp", text="sotto voce"),
            VAtom("d'", "8", "Ski-"),
            VAtom("f'", "8", "-bi-"),
            VAtom("d'", "8", "-di"),
        ),
        v_bar(
            VAtom("ees'", "8", "dop,", hp="<"),
            VAtom("g'", "8", "dop,"),
            VAtom("bes'", "8", "dop,"),
            VAtom("bes'", "4", "yes,"),
            VAtom("g'", "8", None, slur_start=False),  # Wait -> assign syllable!
        ),
    ])
    # Wait: replace bar 14 above cleanly so every non-slur note has an explicit syllable!
    vocal_bars.pop()
    vocal_bars.extend([
        v_bar(
            VAtom("ees'", "4", "dop,", hp="<"),
            VAtom("g'", "8", "dop,"),
            VAtom("bes'", "4", "dop,"),
            VAtom("g'", "8", "yes,"),
        ),
        v_bar(
            VAtom("a'", "4.", "yes,", dyn="mf", hp=">", slur_start=True),
            VAtom("cis'", "4.", None, slur_end=True),
        ),
        v_bar(
            VAtom("r", "2.", dyn=None),  # Wait previous m.15 ended with ">" -> close it on m.15 beat 2 or make m.15 end "\!"
        ),
    ])
    # Fix mm. 15-16 hairpin closure so no rest occurs after unclosed ">"
    vocal_bars[-2] = v_bar(
        VAtom("a'", "4.", "yes,", dyn="mf", slur_start=True, hp=">"),
        VAtom("cis'", "4.", None, slur_end=True, hp="!"),
    )
    vocal_bars[-1] = v_bar(VAtom("r", "2."))

    # mm. 17-20: Ski-bi-di da-bu-du, deep, deep, deep.
    vocal_bars.extend([
        v_bar(
            VAtom("a'", "8", "Ski-", dyn="p"),
            VAtom("a'", "8", "-bi-"),
            VAtom("g'", "8", "-di"),
            VAtom("f'", "8", "da-"),
            VAtom("e'", "8", "-bu-"),
            VAtom("d'", "8", "-du,"),
        ),
        v_bar(
            VAtom("ees'", "4.", "deep,", hp="<"),
            VAtom("g'", "4.", None, hp="!"),
        ),
        v_bar(
            VAtom("f'", "4.", "deep,", dyn="mp", hp=">"),
            VAtom("cis'", "4.", None, hp="!"),
        ),
        v_bar(
            VAtom("d'", "4.", "deep.", dyn="pp"),
            VAtom("r", "4."),
        ),
    ])
    # Note: make mm. 18-19 melisma slurs explicit on those 4. sigh pairs
    vocal_bars[-3] = v_bar(
        VAtom("ees'", "4.", "deep,", slur_start=True, hp="<"),
        VAtom("g'", "4.", None, slur_end=True, hp="!"),
    )
    vocal_bars[-2] = v_bar(
        VAtom("f'", "4.", "deep,", dyn="mp", slur_start=True, hp=">"),
        VAtom("cis'", "4.", None, slur_end=True, hp="!"),
    )

    piano_bars.extend([
        # mm. 5-8
        PianoBar(roll3("a", "d'", "f'", mod1="\\pp"), "d4. a,4."),
        PianoBar(roll("g", "bes", "d'", "bes", "g", "d'", mod1="\\<"), "bes,4. g,4."),
        PianoBar(roll("a", "d'", "f'", "a", "cis'", "e'", mod1="\\mp", mod_last="\\>"), "a,4. a,4."),
        PianoBar(roll3("a", "d'", "f'", mod1="\\p"), "d4. a,4."),
        # mm. 9-12
        PianoBar(roll3("a", "c'", "f'", mod1="\\mp"), "f4. c4."),
        PianoBar(roll("bes", "d'", "g'", "c'", "e'", "g'", mod1="\\<"), "g,4. c4."),
        PianoBar(roll("a", "d'", "f'", "a", "cis'", "e'", mod1="\\f", mod_last="\\>"), "d4. a,4."),
        PianoBar(roll3("a", "d'", "f'", mod1="\\p"), "d4. a,4."),
        # mm. 13-16
        PianoBar(roll3("a", "d'", "f'", mod1="\\pp"), "d4. a,4."),
        PianoBar(roll("g", "bes", "ees'", "g'", "ees'", "bes", mod1="\\<"), "ees4. bes,4."),
        PianoBar(roll("bes", "e'", "g'", "a", "cis'", "e'", mod1="\\mf", mod_last="\\>"), "g4. a,4."),
        PianoBar(roll("d'", "f'", "a'", "bes'", "g'", "e'", mod1="\\p"), "d4. a,4."),
        # mm. 17-20
        PianoBar(roll("a", "d'", "f'", "a", "d'", "f'", mod1="\\p"), "d4. c4."),
        PianoBar(roll("g", "bes", "ees'", "g'", "ees'", "bes", mod1="\\<"), "ees4. bes,4."),
        PianoBar(roll("a", "d'", "f'", "a", "cis'", "e'", mod1="\\mp", mod_last="\\>"), "a,4. a,4."),
        PianoBar(roll3("a", "d'", "f'", mod1="\\pp"), "d4. a,4."),
    ])

    # ── Interlude 1 (mm. 21–24, Dm -> Gm -> F7 -> Bb) ──────────────────────
    for _ in range(4):
        vocal_bars.append(v_bar(VAtom("r", "2.")))
    piano_bars.extend([
        PianoBar(roll("a", "d'", "f'", "g'", "f'", "d'", mod1="\\p\\<"), "d4. a,4."),
        PianoBar(roll("g", "bes", "d'", "g'", "d'", "bes", mod_last="\\mp"), "g,4. d4."),
        PianoBar(roll("a", "c'", "f'", "c'", "ees'", "a", mod_last="\\>"), "f4. f,4."),
        PianoBar(roll("f", "bes", "d'", "f'", "d'", "bes", mod_last="\\mp"), "bes,4. f,4."),
    ])

    # ── Stanza 2 (mm. 25–40, Bb major -> Gm -> Eb -> Ger+6 -> A7) ──────────
    vocal_bars.extend([
        # mm. 25-28: The Ca-me-ra-man weeps be-hind his glass,
        v_bar(
            VAtom("f'", "4.", "The", dyn="mp"),
            VAtom("bes'", "4", "Ca-"),
            VAtom("c''", "8", "-me-"),
        ),
        v_bar(
            VAtom("d''", "4", "-ra-"),
            VAtom("c''", "8", "-man"),
            VAtom("bes'", "4", "weeps"),
            VAtom("g'", "8", "be-"),
        ),
        v_bar(
            VAtom("a'", "4", "-hind", slur_start=True, hp="<"),
            VAtom("bes'", "8", None, slur_end=True),
            VAtom("c''", "4.", "his", hp="!"),
        ),
        v_bar(
            VAtom("bes'", "4.", "glass,", dyn="f", hp=">"),
            VAtom("g'", "4.", None, hp="!"),  # Wait keep clean 1-note glass, or slur
        ),
    ])
    vocal_bars[-1] = v_bar(
        VAtom("bes'", "4.", "glass,", dyn="f"),
        VAtom("r", "4."),
    )
    vocal_bars.extend([
        # mm. 29-32: The Spea-ker's bro-ken song fades in the night,
        v_bar(
            VAtom("d''", "4.", "The", dyn="mf"),
            VAtom("bes'", "4", "Spea-"),
            VAtom("g'", "8", "-ker's"),
        ),
        v_bar(
            VAtom("ees''", "4", "bro-"),
            VAtom("c''", "8", "-ken"),
            VAtom("d''", "4", "song"),
            VAtom("a'", "8", "fades"),
        ),
        v_bar(
            VAtom("bes'", "4", "in", slur_start=True, hp=">"),
            VAtom("g'", "8", None, slur_end=True),
            VAtom("a'", "4.", "the", hp="!"),
        ),
        v_bar(
            VAtom("f'", "4.", "night,", dyn="p"),
            VAtom("r", "4."),
        ),
        # mm. 33-36: Brr, Ski-bi-di dop, dop, dop, yes, yes,
        v_bar(
            VAtom("r", "4"),
            VAtom("d''", "8", "Brr,", dyn="f", text="agitato"),
            VAtom("d''", "8", "Ski-"),
            VAtom("f''", "8", "-bi-"),
            VAtom("d''", "8", "-di"),
        ),
        v_bar(
            VAtom("ees''", "4", "dop,", hp="<"),
            VAtom("c''", "8", "dop,"),
            VAtom("bes'", "4", "dop,"),
            VAtom("g'", "8", "yes,"),
        ),
        v_bar(
            VAtom("d''", "4.", "yes,", dyn="ff", slur_start=True, hp=">"),
            VAtom("cis''", "4.", None, slur_end=True, hp="!"),
        ),
        v_bar(VAtom("r", "2.")),
        # mm. 37-40: Ski-bi-di da-bu-du, deep, ah, deep!
        v_bar(
            VAtom("a'", "8", "Ski-", dyn="f"),
            VAtom("a'", "8", "-bi-"),
            VAtom("g'", "8", "-di"),
            VAtom("f'", "8", "da-"),
            VAtom("e'", "8", "-bu-"),
            VAtom("d'", "8", "-du,"),
        ),
        v_bar(
            VAtom("ees'", "4.", "deep,", hp="<"),
            VAtom("bes'", "4.", "ah,", dyn="f"),
        ),
        v_bar(
            VAtom("a'", "4.", "deep!", dyn="ff", hp=">"),
            VAtom("e'", "4.", None, hp="!"),  # slur melisma
        ),
        v_bar(VAtom("r", "2.")),
    ])
    vocal_bars[-2] = v_bar(
        VAtom("a'", "4.", "deep!", dyn="ff", slur_start=True, hp=">"),
        VAtom("e'", "4.", None, slur_end=True, hp="!"),
    )

    piano_bars.extend([
        # mm. 25-28
        PianoBar(roll3("bes", "d'", "f'", mod1="\\mp"), "bes,4. f4."),
        PianoBar(roll("bes", "ees'", "g'", "d'", "bes", "f'"), "g,4. f,4."),
        PianoBar(roll("c'", "ees'", "g'", "c'", "f'", "a'", mod1="\\<"), "c4. f4."),
        PianoBar(roll("bes", "d'", "f'", "f'", "d'", "bes", mod1="\\f", mod_last="\\>"), "bes,4. d4."),
        # mm. 29-32
        PianoBar(roll3("g", "bes", "d'", mod1="\\mf"), "g,4. d4."),
        PianoBar(roll("c'", "ees'", "g'", "c'", "fis'", "a'"), "c4. d4."),
        PianoBar(roll("bes", "d'", "g'", "a", "cis'", "e'", mod_last="\\>"), "g,4. a,4."),
        PianoBar(roll3("a", "d'", "f'", mod1="\\p"), "d4. a,4."),
        # mm. 33-36
        PianoBar(roll3("a", "d'", "f'", mod1="\\f"), "d4. a,4."),
        PianoBar(roll("g", "bes", "ees'", "g'", "ees'", "bes", mod1="\\<"), "ees4. bes,4."),
        PianoBar(hammer("<bes d' gis'>", "<a cis' e' a'>", mod1="\\ff", mod4="\\>"), "<bes,, bes,>4. <a,, a,>4."),
        PianoBar(roll("a", "cis'", "e'", "g'", "e'", "cis'", mod1="\\p", mod_last="\\>"), "a,4. e4."),
        # mm. 37-40
        PianoBar(roll3("a", "d'", "f'", mod1="\\f"), "d4. c4."),
        PianoBar(roll("g", "bes", "ees'", "g'", "ees'", "bes", mod1="\\<"), "ees4. bes,4."),
        PianoBar(hammer("<gis bes d' e'>", "<a cis' e' a'>", mod1="\\ff", mod4="\\>"), "<e, e>4. <a,, a,>4."),
        PianoBar(roll("a", "cis'", "e'", "g'", "e'", "cis'", mod1="\\pp"), "a,2."),
    ])

    # ── Stanza 3 — D Major Dream (mm. 41–52, dolce, come un sogno) ─────────
    vocal_bars.extend([
        # mm. 41-44: Once there were qui-et streets and sum-mer light,
        v_bar(
            VAtom("fis'", "4.", "Once", dyn="pp", text="dolce, come un sogno"),
            VAtom("a'", "4", "there"),
            VAtom("d''", "8", "were"),
        ),
        v_bar(
            VAtom("d''", "4", "qui-"),
            VAtom("b'", "8", "-et"),
            VAtom("cis''", "4", "streets"),
            VAtom("a'", "8", "and"),
        ),
        v_bar(
            VAtom("b'", "4", "sum-", slur_start=True, hp="<"),
            VAtom("g'", "8", None, slur_end=True),
            VAtom("e'", "4.", "-mer", hp="!"),
        ),
        v_bar(
            VAtom("fis'", "4.", "light,", dyn="mp", hp=">"),
            VAtom("d'", "4.", None, hp="!"),  # wait put "light," as single note
        ),
    ])
    vocal_bars[-1] = v_bar(
        VAtom("fis'", "4.", "light,", dyn="mp"),
        VAtom("r", "4."),
    )
    vocal_bars.extend([
        # mm. 45-48: No sing-ing bowl, no war in emp-ty halls;
        v_bar(
            VAtom("a'", "4.", "No", dyn="pp"),
            VAtom("fis'", "4", "sing-"),
            VAtom("d'", "8", "-ing"),
        ),
        v_bar(
            VAtom("g'", "4", "bowl,", hp="<"),
            VAtom("b'", "8", "no"),
            VAtom("a'", "4", "war"),
            VAtom("g'", "8", "in"),
        ),
        v_bar(
            VAtom("fis'", "4", "emp-", dyn="mp", slur_start=True),
            VAtom("d'", "8", None, slur_end=True),
            VAtom("e'", "4.", "-ty", hp=">"),
        ),
        v_bar(
            VAtom("e'", "4.", "halls;", dyn="p"),
            VAtom("r", "4."),
        ),
        # mm. 49-52: Yet through my dream the fa-tal e-cho calls—
        v_bar(
            VAtom("fis'", "4.", "Yet", dyn="p"),
            VAtom("a'", "4", "through"),
            VAtom("d''", "8", "my"),
        ),
        v_bar(
            VAtom("f''", "4", "dream", hp="<"),
            VAtom("d''", "8", "the"),
            VAtom("bes'", "4", "fa-"),
            VAtom("f'", "8", "-tal"),
        ),
        v_bar(
            VAtom("g'", "4", "e-", slur_start=True),
            VAtom("bes'", "8", None, slur_end=True),
            VAtom("a'", "4.", "-cho", dyn="f"),
        ),
        v_bar(
            VAtom("a'", "4.", "calls—", dyn="ff"),
            VAtom("r", "4."),
        ),
    ])

    piano_bars.extend([
        # mm. 41-44
        PianoBar(wave("a", "d'", "fis'", "a'", mod1="\\pp^\"come un sogno\""), "d2.", key_change="d \\major"),
        PianoBar(wave("b", "d'", "fis'", "a'"), "b,2."),
        PianoBar(wave("g", "b", "e'", "g'", mod1="\\<"), "g,4. e,4."),
        PianoBar(wave("a", "d'", "fis'", "a'", mod1="\\mp", mod_last="\\>"), "a,4. d4."),
        # mm. 45-48
        PianoBar(wave("a", "d'", "fis'", "d'", mod1="\\pp"), "d2."),
        PianoBar(wave("g", "b", "e'", "a'", mod1="\\<"), "g,4. a,4."),
        PianoBar(wave("fis", "b", "d'", "gis'", mod1="\\mp", mod_last="\\>"), "b,4. e,4."),
        PianoBar(wave("a", "cis'", "e'", "a'", mod1="\\p"), "a,2."),
        # mm. 49-52
        PianoBar(wave("a", "d'", "fis'", "a'", mod1="\\p"), "d2."),
        PianoBar(wave("bes", "d'", "f'", "bes'", mod1="\\<"), "<bes,, bes,>2."),
        PianoBar(wave("g", "bes", "e'", "a'", mod_last="\\f"), "<g,, g,>4. <a,, a,>4."),
        PianoBar(hammer("<a cis' e' a'>", mod1="\\ff"), "<a,, a,>4. <a,, a,>4."),
    ])

    # ── Stanza 4 — Tragic Climax & Coda (mm. 53–68, D minor, ff -> ppp) ────
    vocal_bars.extend([
        # mm. 53-56: Brr, Ski-bi-di dop, dop, dop, YES, YES! (F5 = f'' apex!)
        v_bar(
            VAtom("r", "4"),
            VAtom("d''", "8", "Brr,", dyn="ff", text="appassionato"),
            VAtom("d''", "8", "Ski-"),
            VAtom("d''", "8", "-bi-"),
            VAtom("e''", "8", "-di"),
        ),
        v_bar(
            VAtom("f''", "4.", "dop,", dyn="fff", slur_start=False),  # F5 climax apex!
            VAtom("d''", "4", "dop,"),
            VAtom("ees''", "8", "dop,"),
        ),
        v_bar(
            VAtom("e''", "4.", "YES,", dyn="ff", hp=">"),
            VAtom("cis''", "4.", "YES!", dyn="f"),
        ),
        v_bar(VAtom("r", "2.")),
        # mm. 57-60: Ski-bi-di da-bu-du, deep, so deep...
        v_bar(
            VAtom("a'", "8", "Ski-", dyn="f"),
            VAtom("a'", "8", "-bi-"),
            VAtom("g'", "8", "-di"),
            VAtom("f'", "8", "da-"),
            VAtom("e'", "8", "-bu-"),
            VAtom("d'", "8", "-du,"),
        ),
        v_bar(
            VAtom("ees'", "4.", "deep,", dyn="mp"),
            VAtom("r", "4."),
        ),
        v_bar(
            VAtom("r", "4."),
            VAtom("e'", "4.", "so", dyn="p"),
        ),
        v_bar(
            VAtom("d'", "4.", "deep...", dyn="pp"),
            VAtom("r", "4."),
        ),
        # mm. 61-64: The wa-ter turns, the por-ce-lain re-mains,
        v_bar(
            VAtom("a'", "4.", "The", dyn="pp", text="morendo"),
            VAtom("f'", "4", "wa-"),
            VAtom("d'", "8", "-ter"),
        ),
        v_bar(
            VAtom("e'", "4.", "turns,"),
            VAtom("r", "8"),
            VAtom("a'", "8", "the"),
            VAtom("f'", "8", "por-"),
        ),
        v_bar(
            VAtom("e'", "4", "-ce-", hp=">"),
            VAtom("g'", "8", "-lain"),
            VAtom("f'", "4", "re-", slur_start=True),
            VAtom("e'", "8", None, slur_end=True, hp="!"),
        ),
        v_bar(
            VAtom("d'", "4.", "-mains,", dyn="ppp"),
            VAtom("r", "4."),
        ),
        # mm. 65-68: Ski-bi-di dop, dop... yes... ah, yes.
        v_bar(
            VAtom("r", "4"),
            VAtom("d'", "8", "Ski-", dyn="ppp"),
            VAtom("d'", "8", "-bi-"),
            VAtom("f'", "8", "-di"),
            VAtom("d'", "8", "dop,"),
        ),
        v_bar(
            VAtom("ees'", "4.", "dop..."),
            VAtom("r", "4."),
        ),
        v_bar(
            VAtom("e'", "4.", "yes..."),
            VAtom("cis'", "4.", "ah,"),
        ),
        v_bar(
            VAtom("d'", "4.", "yes."),
            VAtom("r", "4."),
        ),
    ])

    piano_bars.extend([
        # mm. 53-56
        PianoBar(hammer("<a d' f' a'>", mod1="\\ff"), "<d, d>4. <a,, a,>4.", key_change="d \\minor"),
        PianoBar(hammer("<a d' f' a'>", "<g bes ees' g'>", mod1="\\fff"), "<f, f>4. <ees, ees>4."),
        PianoBar(hammer("<g bes e' g'>", "<a cis' e' a'>", mod1="\\ff", mod4="\\>"), "<e, e>4. <a,, a,>4."),
        PianoBar(roll("f'", "d'", "a", "f'", "d'", "a", mod1="\\p", mod_last="\\>"), "d4. a,4."),
        # mm. 57-60
        PianoBar(roll("a", "d'", "f'", "a", "d'", "f'", mod1="\\f"), "d4. c4."),
        PianoBar(roll("g", "bes", "ees'", "g'", "ees'", "bes", mod1="\\mp", mod_last="\\>"), "ees4. bes,4."),
        PianoBar(roll("a", "cis'", "e'", "g'", "e'", "cis'", mod1="\\p"), "a,4. a,4."),
        PianoBar(roll3("a", "d'", "f'", mod1="\\pp"), "d4. a,4."),
        # mm. 61-64 (Der Leiermann open-fifth drone)
        PianoBar(roll("a", "d'", "f'", "e'", "f'", "d'", mod1="\\pp^\"quasi leiermann\""), "<d, a,>2."),
        PianoBar(roll3("a", "d'", "f'"), "<d, a,>2."),
        PianoBar(roll("g", "bes", "e'", "a", "cis'", "e'", mod_last="\\>"), "<d, a,>2."),
        PianoBar(roll3("a", "d'", "f'", mod1="\\ppp"), "<d, a,>2."),
        # mm. 65-68
        PianoBar(roll3("a", "d'", "f'"), "<d, a,>2."),
        PianoBar(roll("g", "bes", "ees'", "g'", "ees'", "bes"), "<d, a,>2."),
        PianoBar(roll("g", "bes", "e'", "a", "cis'", "e'"), "<d, a,>2."),
        PianoBar(roll3("a", "d'", "f'"), "<d, a,>2."),
    ])

    # ── Piano Postlude (mm. 69–72, pp -> ppp, fermata into \bar "||") ──────
    for _ in range(4):
        vocal_bars.append(v_bar(VAtom("r", "2.")))
    piano_bars.extend([
        PianoBar("<g bes ees'>4.\\pp <g a cis' e'>4.", "<d, a,>2."),
        PianoBar("<f a d'>2.\\ppp", "<d, a,>2."),
        PianoBar("<g bes d'>4. <f a d'>4.", "<d, a,>2."),
        PianoBar("<d' f' a'>2.\\fermata", "<d, d>2.\\fermata"),
    ])

    assert len(vocal_bars) == TOTAL_BARS
    assert len(piano_bars) == TOTAL_BARS
    return vocal_bars, vocal_keys, piano_bars


def _format_vocal_and_lyrics(
    vocal_bars: list[list[VAtom]],
    vocal_keys: dict[int, str],
) -> tuple[str, str]:
    """Serialize vocal staff body and matched lyric stream simultaneously."""
    staff_lines: list[str] = [
        '\\tempo "Andante con moto, malinconico" 4. = 52',
        "\\time 6/8",
    ]
    lyrics_tokens: list[str] = []

    for bar_idx, atoms in enumerate(vocal_bars, start=1):
        if bar_idx in vocal_keys:
            staff_lines.append(f"\\key {vocal_keys[bar_idx]}")
        parts: list[str] = []
        for a in atoms:
            tok = f"{a.pitch}{a.dur}"
            if a.slur_start:
                tok += "("
            if a.slur_end:
                tok += ")"
            if a.dyn:
                tok += f"\\{a.dyn}"
            if a.hp == "<":
                tok += "\\<"
            elif a.hp == ">":
                tok += "\\>"
            elif a.hp == "!":
                tok += "\\!"
            if a.text:
                escaped = a.text.replace('"', '\\"')
                tok += f'^"{escaped}"'
            if a.tie:
                tok += "~"
            parts.append(tok)

            if a.syll is not None:
                # Strip leading hyphen markers (LilyPond `--` supplies hyphens)
                syll_clean = a.syll.lstrip("-")
                if syll_clean.endswith("-"):
                    lyrics_tokens.append(f"{syll_clean[:-1]} --")
                else:
                    lyrics_tokens.append(syll_clean)

        end_bar = ' \\bar "||"' if bar_idx == len(vocal_bars) else ""
        staff_lines.append(f"{' '.join(parts)}{end_bar} | % m.{bar_idx}")

    lyrics_body = "\n  ".join(
        " ".join(lyrics_tokens[i : i + 10]) for i in range(0, len(lyrics_tokens), 10)
    )
    return "\n".join(staff_lines), lyrics_body


def _format_piano_staves(piano_bars: list[PianoBar]) -> tuple[str, str]:
    """Serialize piano right-hand and left-hand LilyPond music strings."""
    rh_lines: list[str] = ["\\time 6/8", "\\key d \\minor"]
    lh_lines: list[str] = ["\\time 6/8", "\\key d \\minor"]

    for bar_idx, pbar in enumerate(piano_bars, start=1):
        if pbar.key_change:
            rh_lines.append(f"\\key {pbar.key_change}")
            lh_lines.append(f"\\key {pbar.key_change}")
        end_bar = ' \\bar "||"' if bar_idx == len(piano_bars) else ""
        rh_lines.append(f"{pbar.rh}{end_bar} | % m.{bar_idx}")
        lh_lines.append(f"{pbar.lh}{end_bar} | % m.{bar_idx}")

    return "\n".join(rh_lines), "\n".join(lh_lines)


def _check_tokens_hairpins_and_slurs(bar_strs: list[str], label: str) -> None:
    """Verify every bar sums to 6/8, slurs balance, and no hairpin remains open at rests/end."""
    slur_depth = 0
    hp_open = False
    for idx, line in enumerate(bar_strs, start=1):
        dur = _measure_duration(line)
        assert dur == Fraction(6, 1), f"{label} m.{idx}: duration {dur} != 6/8 in '{line}'"
        for raw in line.split():
            if raw.startswith("%") or raw.startswith("|") or raw == "~":
                continue
            # Count slurs outside quoted text
            clean = re.sub(r'"[^"]*"', "", raw)
            slur_depth += clean.count("(") - clean.count(")")
            assert slur_depth >= 0, f"{label} m.{idx}: unmatched ')' in {raw}"
            if clean.startswith("r"):
                assert not hp_open, f"{label} m.{idx}: rest encountered while hairpin open"
            if "\\<" in clean or "\\>" in clean:
                hp_open = True
            elif "\\!" in clean or any(d in clean for d in DYNS):
                hp_open = False
    assert slur_depth == 0, f"{label}: unterminated slur (depth={slur_depth})"
    assert not hp_open, f"{label}: unterminated hairpin at end of score"


def verify_invariants(
    vocal_bars: list[list[VAtom]],
    piano_bars: list[PianoBar],
    lyrics_body: str,
) -> dict[str, int]:
    """Assert 72-bar alignment, vocal range C4-F5, lyric parity, and balanced notation."""
    assert len(vocal_bars) == TOTAL_BARS
    assert len(piano_bars) == TOTAL_BARS

    pitched_notes = 0
    syllable_count = 0
    vocal_midis: list[int] = []
    slur_depth = 0
    prev_tie = False
    hp_open = False

    for bar_idx, atoms in enumerate(vocal_bars, start=1):
        bar_sum = Fraction(0)
        for a in atoms:
            bar_sum += DUR_EIGHTHS[a.dur]
            if a.pitch == "r":
                assert a.syll is None, f"m.{bar_idx}: rest cannot carry syllable '{a.syll}'"
                assert not prev_tie, f"m.{bar_idx}: tie cannot target a rest"
                assert not hp_open, f"m.{bar_idx}: rest while hairpin open"
                continue

            midi = ly_pitch_to_midi(a.pitch)
            vocal_midis.append(midi)
            assert 60 <= midi <= 77, f"m.{bar_idx}: pitch {a.pitch} (MIDI {midi}) outside C4-F5"
            pitched_notes += 1

            was_melisma = prev_tie or (slur_depth > 0)
            if was_melisma:
                assert a.syll is None, f"m.{bar_idx}: tie/melisma note should not consume syllable '{a.syll}'"
            else:
                assert a.syll is not None and a.syll.strip(), f"m.{bar_idx}: non-melisma note missing syllable"
                syllable_count += 1

            if a.slur_start:
                slur_depth += 1
            if a.slur_end:
                slur_depth -= 1
                assert slur_depth >= 0, f"m.{bar_idx}: unmatched slur end"
            prev_tie = a.tie

            if a.hp in ("<", ">"):
                hp_open = True
            elif a.hp == "!" or a.dyn is not None:
                hp_open = False

        assert bar_sum == Fraction(6, 1), f"Vocal m.{bar_idx}: sum {bar_sum} != 6/8"

    assert slur_depth == 0, "Vocal: unterminated slur"
    assert not hp_open, "Vocal: unterminated hairpin"
    assert 77 in vocal_midis, "Vocal climax apex F5 (77) missing"

    # Verify piano bar durations and notation balance
    _check_tokens_hairpins_and_slurs([p.rh for p in piano_bars], "Piano RH")
    _check_tokens_hairpins_and_slurs([p.lh for p in piano_bars], "Piano LH")

    # Verify lyric tokens match syllable count and authentic Skibidi source words appear
    emitted_tokens = lyrics_body.replace(" --", "").split()
    assert len(emitted_tokens) == syllable_count, f"Lyric mismatch: {len(emitted_tokens)} != {syllable_count}"
    joined = " ".join(emitted_tokens)
    for required in ("Ski", "bi", "di", "dop,", "yes,", "por", "ce", "lain"):
        assert required in joined, f"Expected lyric syllable '{required}' missing"

    stats = {
        "bars": TOTAL_BARS,
        "vocal_notes": pitched_notes,
        "syllables": syllable_count,
        "min_midi": min(vocal_midis),
        "max_midi": max(vocal_midis),
    }
    print(f"All invariants verified: {stats}")
    return stats


def render_piece() -> str:
    """Render full LilyPond 2.24.4 score for Piece 012."""
    vocal_bars, vocal_keys, piano_bars = build_score_data()
    vocal_music, lyrics_body = _format_vocal_and_lyrics(vocal_bars, vocal_keys)
    piano_rh, piano_lh = _format_piano_staves(piano_bars)

    verify_invariants(vocal_bars, piano_bars, lyrics_body)

    vocal_lines = "\n".join(f"      {line}" for line in vocal_music.splitlines())
    voice_block = (
        '\\new Staff \\with {\n'
        '    instrumentName = "Voice"\n'
        '    shortInstrumentName = "V."\n'
        '    midiInstrument = "voice oohs"\n'
        '  } {\n'
        '    \\new Voice = "vocal" {\n'
        '      \\clef treble\n'
        f"{vocal_lines}\n"
        '    }\n'
        '  }\n'
        '  \\new Lyrics \\lyricsto "vocal" {\n'
        f"    {lyrics_body}\n"
        '  }'
    )

    piano_staff = render_piano_staff(
        piano_rh,
        piano_lh,
        name="Piano",
        short_name="Pno.",
        midi_instrument="acoustic grand",
    )

    header = render_header(
        title="Lied des Skibidi",
        subtitle="Tragic Art Song in the Manner of Schubert for Medium Voice and Piano",
        composer="Sebastian Adams",
        date="2026-12-01",
        model="gemini-2.5-pro",
        instrumentation="Medium Voice and Piano",
        copyright_text=UNLICENSE_COPYRIGHT,
        tagline=UNLICENSE_COPYRIGHT,
    )

    return render_score(
        staves=[voice_block, piano_staff],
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
