"""Reusable LilyPond generation helpers for acoustic vibe-composed pieces."""

from __future__ import annotations

from pathlib import Path
from typing import Iterable

UNLICENSE_COPYRIGHT = (
    "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
)


def _escape_ly_string(value: str) -> str:
    """Escape backslashes and double quotes for a LilyPond string literal."""
    return value.replace("\\", "\\\\").replace('"', '\\"')


def render_header(
    title: str,
    subtitle: str = "",
    composer: str = "Sebastian Adams",
    date: str = "",
    model: str = "",
    instrumentation: str = "",
    copyright_text: str = UNLICENSE_COPYRIGHT,
    tagline: str = UNLICENSE_COPYRIGHT,
) -> str:
    """Build a LilyPond \\header block with composer/date/model and Unlicense metadata."""
    lines = ["\\header {"]
    lines.append(f'  title = "{_escape_ly_string(title)}"')
    if subtitle:
        lines.append(f'  subtitle = "{_escape_ly_string(subtitle)}"')
    if instrumentation:
        lines.append(f'  instrument = "{_escape_ly_string(instrumentation)}"')

    composer_parts = [composer] if composer else []
    meta_suffix = ", ".join(part for part in (date, model) if part)
    if composer_parts and meta_suffix:
        composer_line = f"{composer_parts[0]} ({meta_suffix})"
    elif composer_parts:
        composer_line = composer_parts[0]
    else:
        composer_line = meta_suffix
    if composer_line:
        lines.append(f'  composer = "{_escape_ly_string(composer_line)}"')

    if copyright_text:
        lines.append(f'  copyright = "{_escape_ly_string(copyright_text)}"')
    if tagline is not None:
        lines.append(f'  tagline = "{_escape_ly_string(tagline)}"')
    lines.append("}")
    return "\n".join(lines)


def render_staff(
    music: str,
    name: str,
    short_name: str | None = None,
    midi_instrument: str | None = None,
    clef: str | None = None,
    instrument_transposition: str | None = None,
) -> str:
    """Render a single LilyPond \\new Staff block with optional MIDI and clef settings."""
    with_clauses = [f'instrumentName = "{_escape_ly_string(name)}"']
    if short_name:
        with_clauses.append(f'shortInstrumentName = "{_escape_ly_string(short_name)}"')
    if midi_instrument:
        with_clauses.append(f'midiInstrument = "{_escape_ly_string(midi_instrument)}"')

    body_lines: list[str] = []
    if clef:
        body_lines.append(f"  \\clef {clef}")
    if instrument_transposition:
        body_lines.append(f"  \\transposition {instrument_transposition}")
    for line in music.strip().splitlines():
        body_lines.append(f"  {line}" if line.strip() else "")

    with_block = "\n    ".join(with_clauses)
    body_block = "\n".join(body_lines)
    return (
        f"\\new Staff \\with {{\n"
        f"    {with_block}\n"
        f"  }} {{\n"
        f"{body_block}\n"
        f"  }}"
    )


def render_drum_staff(
    music: str,
    name: str,
    short_name: str | None = None,
) -> str:
    """Render a LilyPond \\new DrumStaff block wrapped in \\drummode."""
    with_clauses = [f'instrumentName = "{_escape_ly_string(name)}"']
    if short_name:
        with_clauses.append(f'shortInstrumentName = "{_escape_ly_string(short_name)}"')
    with_block = "\n    ".join(with_clauses)
    body_lines = [f"    {line}" if line.strip() else "" for line in music.strip().splitlines()]
    body_block = "\n".join(body_lines)
    return (
        f"\\new DrumStaff \\with {{\n"
        f"    {with_block}\n"
        f"  }} {{\n"
        f"  \\drummode {{\n"
        f"{body_block}\n"
        f"  }}\n"
        f"  }}"
    )


def render_staff_group(
    staves: Iterable[str],
    group_type: str = "StaffGroup",
) -> str:
    """Wrap multiple staves inside a LilyPond StaffGroup / ChoirStaff / GrandStaff."""
    inner = "\n    ".join(s.strip() for s in staves)
    return f"\\new {group_type} <<\n    {inner}\n  >>"


def render_piano_staff(
    right_music: str,
    left_music: str,
    name: str = "Piano",
    short_name: str = "Pno.",
    midi_instrument: str = "acoustic grand",
) -> str:
    """Render a two-staff LilyPond PianoStaff with treble RH and bass LH."""
    rh_lines = "\n".join(f"      {line}" if line.strip() else "" for line in right_music.strip().splitlines())
    lh_lines = "\n".join(f"      {line}" if line.strip() else "" for line in left_music.strip().splitlines())
    return (
        f"\\new PianoStaff \\with {{\n"
        f'    instrumentName = "{_escape_ly_string(name)}"\n'
        f'    shortInstrumentName = "{_escape_ly_string(short_name)}"\n'
        f'    midiInstrument = "{_escape_ly_string(midi_instrument)}"\n'
        f"  }} <<\n"
        f"    \\new Staff {{\n"
        f"      \\clef treble\n"
        f"{rh_lines}\n"
        f"    }}\n"
        f"    \\new Staff {{\n"
        f"      \\clef bass\n"
        f"{lh_lines}\n"
        f"    }}\n"
        f"  >>"
    )


def render_score(
    staves: Iterable[str],
    header: str = "",
    version: str = "2.24.4",
    include_midi: bool = True,
    extra_layout: str = "",
    extra_paper: str = "",
    global_defs: str = "",
    extra_midi: str = "",
) -> str:
    """Assemble a complete LilyPond score with both \\layout and \\midi blocks."""
    parts: list[str] = [f'\\version "{version}"', ""]
    if header:
        parts.append(header.strip())
        parts.append("")
    if global_defs.strip():
        parts.append(global_defs.strip())
        parts.append("")
    if extra_paper.strip():
        parts.append(extra_paper.strip())
        parts.append("")

    staff_block = "\n  ".join(s.strip() for s in staves)
    layout_block = "\\layout {\n"
    if extra_layout.strip():
        layout_block += f"    {extra_layout.strip()}\n  "
    layout_block += "}"

    score_sections = [
        "\\score {",
        "  <<",
        f"  {staff_block}",
        "  >>",
        f"  {layout_block}",
    ]
    if include_midi:
        if extra_midi.strip():
            score_sections.append(f"  \\midi {{\n    {extra_midi.strip()}\n  }}")
        else:
            score_sections.append("  \\midi { }")
    score_sections.append("}")

    parts.append("\n".join(score_sections))
    parts.append("")
    return "\n".join(parts)


def write_lilypond(path: str | Path, content: str) -> Path:
    """Write LilyPond source text to disk with UTF-8 encoding."""
    target = Path(path)
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(content.rstrip() + "\n", encoding="utf-8")
    return target
