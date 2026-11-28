"""Timeline partitioning, barline splitting, and LilyPond rhythmic serialization."""

from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction
from typing import Iterable

from vibe_lib.pitch import midi_to_ly

# Standard LilyPond durations expressed in quarter-note beats, descending
_LY_DURATION_TOKENS: list[tuple[Fraction, str]] = [
    (Fraction(4, 1), "1"),
    (Fraction(3, 1), "2."),
    (Fraction(2, 1), "2"),
    (Fraction(3, 2), "4."),
    (Fraction(1, 1), "4"),
    (Fraction(3, 4), "8."),
    (Fraction(1, 2), "8"),
    (Fraction(3, 8), "16."),
    (Fraction(1, 4), "16"),
    (Fraction(1, 8), "32"),
]


@dataclass
class NoteEvent:
    """A single musical note, chord, or silence on a beat timeline."""

    start_beat: Fraction
    duration_beats: Fraction
    midi: int | float | tuple[int | float, ...] | list[int | float] | None
    dynamic: str | None = None
    text: str | None = None
    articulation: str | None = None
    fermata: bool = False
    slur_start: bool = False
    slur_end: bool = False
    hairpin: str | None = None


def decompose_duration(beats: Fraction) -> list[str]:
    """Decompose an exact positive Fraction of beats into additive LilyPond durations."""
    remaining = Fraction(beats)
    if remaining <= 0:
        raise ValueError(f"Duration must be positive, got {beats}")
    tokens: list[str] = []
    for unit_beats, label in _LY_DURATION_TOKENS:
        while remaining >= unit_beats:
            tokens.append(label)
            remaining -= unit_beats
    if remaining != 0:
        raise ValueError(f"Duration {beats} cannot be cleanly represented in standard durations (leftover {remaining})")
    return tokens


def normalize_timeline(
    events: Iterable[NoteEvent],
    total_beats: Fraction,
) -> list[NoteEvent]:
    """Sort events and fill every gap in [0, total_beats) with explicit rest NoteEvents."""
    sorted_events = sorted(events, key=lambda e: e.start_beat)
    out: list[NoteEvent] = []
    cursor = Fraction(0)

    for ev in sorted_events:
        start = max(cursor, Fraction(ev.start_beat))
        end = min(total_beats, Fraction(ev.start_beat) + Fraction(ev.duration_beats))
        if end <= start:
            continue
        if start > cursor:
            out.append(NoteEvent(start_beat=cursor, duration_beats=start - cursor, midi=None))
        out.append(
            NoteEvent(
                start_beat=start,
                duration_beats=end - start,
                midi=ev.midi,
                dynamic=ev.dynamic,
                text=ev.text,
                articulation=ev.articulation,
                fermata=ev.fermata,
                slur_start=ev.slur_start,
                slur_end=ev.slur_end,
                hairpin=ev.hairpin,
            )
        )
        cursor = end

    if cursor < total_beats:
        out.append(NoteEvent(start_beat=cursor, duration_beats=total_beats - cursor, midi=None))
    return out


def _event_pitch_token(
    midi: int | float | tuple[int | float, ...] | list[int | float] | None,
    prefer_flats: bool,
) -> str:
    """Format a NoteEvent pitch or chord into a LilyPond token."""
    if midi is None:
        return "r"
    if isinstance(midi, (tuple, list)):
        notes = sorted(float(n) for n in midi)
        inner = " ".join(midi_to_ly(n, prefer_flats=prefer_flats) for n in notes)
        return f"<{inner}>"
    return midi_to_ly(float(midi), prefer_flats=prefer_flats)


def events_to_lilypond(
    events: Iterable[NoteEvent],
    total_bars: int,
    beats_per_bar: int = 4,
    prefer_flats: bool = False,
    tempo_mark: str | None = None,
    time_signature: str = "4/4",
    add_legato_slurs: bool = True,
    max_slur_notes: int = 4,
    final_barline: str | None = "||",
) -> str:
    """Convert a timeline of NoteEvents into bar-checked LilyPond notation."""
    bpb = Fraction(beats_per_bar)
    total_beats = bpb * total_bars
    timeline = normalize_timeline(events, total_beats)

    # Tag slur starts/ends across NoteEvents (grouped cleanly between rests)
    slur_start: set[int] = set()
    slur_end: set[int] = set()
    if add_legato_slurs:
        phrase: list[int] = []
        for idx, ev in enumerate(timeline):
            if ev.midi is not None:
                phrase.append(idx)
                if len(phrase) >= max_slur_notes:
                    slur_start.add(phrase[0])
                    slur_end.add(phrase[-1])
                    phrase = []
            else:
                if len(phrase) >= 2:
                    slur_start.add(phrase[0])
                    slur_end.add(phrase[-1])
                phrase = []
        if len(phrase) >= 2:
            slur_start.add(phrase[0])
            slur_end.add(phrase[-1])

    # Slice each NoteEvent across barlines into per-bar tokens
    bars: list[list[str]] = [[] for _ in range(total_bars)]
    bar_is_full_rest: list[bool] = [True] * total_bars

    for idx, ev in enumerate(timeline):
        pos = ev.start_beat
        ev_end = ev.start_beat + ev.duration_beats
        is_first_token_of_event = True

        # Precompute total tokens for this event so we know exact start/end tokens
        segments: list[tuple[int, str]] = []
        cur = pos
        while cur < ev_end:
            bar_idx = int(cur // bpb)
            bar_limit = bpb * (bar_idx + 1)
            seg_end = min(ev_end, bar_limit)
            for dur_tok in decompose_duration(seg_end - cur):
                segments.append((bar_idx, dur_tok))
            cur = seg_end

        pitch_tok = _event_pitch_token(ev.midi, prefer_flats=prefer_flats)
        total_segs = len(segments)

        for seg_idx, (bar_idx, dur_tok) in enumerate(segments):
            if ev.midi is not None:
                bar_is_full_rest[bar_idx] = False
            is_last_seg = seg_idx == total_segs - 1

            token = f"{pitch_tok}{dur_tok}"
            if is_first_token_of_event and ev.midi is not None:
                if idx in slur_start or ev.slur_start:
                    token += "("
                if ev.articulation:
                    token += ev.articulation
                if ev.dynamic:
                    token += f"\\{ev.dynamic}"
                if ev.hairpin in ("<", ">"):
                    token += f"\\{ev.hairpin}"
                if ev.text:
                    escaped = ev.text.replace('"', '\\"')
                    token += f'^"{escaped}"'
            if is_last_seg and ev.midi is not None:
                if idx in slur_end or ev.slur_end:
                    token += ")"
                if ev.hairpin == "!":
                    token += "\\!"
                if ev.fermata:
                    token += "\\fermata"
            if not is_last_seg and ev.midi is not None:
                token += "~"

            bars[bar_idx].append(token)
            is_first_token_of_event = False

    # Format bar by bar with whole-bar R1 optimization and barchecks
    lines: list[str] = [f"\\time {time_signature}"]
    if tempo_mark:
        lines[0] = f"{tempo_mark}\n\\time {time_signature}"

    for bar_idx in range(total_bars):
        if bar_is_full_rest[bar_idx] and beats_per_bar == 4:
            content = "R1"
        else:
            content = " ".join(bars[bar_idx])
        if bar_idx == total_bars - 1 and final_barline:
            content = f'{content} \\bar "{final_barline}"'
        lines.append(f"{content} | % m.{bar_idx + 1}")

    return "\n".join(lines)
