"""Shared reusable Python helpers for Vibe Composing LilyPond scores."""

from vibe_lib.lily import (
    UNLICENSE_COPYRIGHT,
    render_drum_staff,
    render_header,
    render_piano_staff,
    render_score,
    render_staff,
    render_staff_group,
    write_lilypond,
)
from vibe_lib.pitch import (
    fold_to_range,
    harmonic_series_midi,
    invert_row,
    midi_to_ly,
    retrograde_row,
    transpose_motif_to_range,
)
from vibe_lib.rhythm import NoteEvent, decompose_duration, events_to_lilypond, normalize_timeline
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

__all__ = [
    "GOLDEN_RATIO_POINT",
    "NoteEvent",
    "PHI",
    "UNLICENSE_COPYRIGHT",
    "decompose_duration",
    "events_to_lilypond",
    "fibonacci_word",
    "fold_to_range",
    "golden_density_curve",
    "harmonic_series_midi",
    "invert_row",
    "midi_to_ly",
    "normalize_timeline",
    "palindromize",
    "render_drum_staff",
    "render_header",
    "render_piano_staff",
    "render_score",
    "render_staff",
    "render_staff_group",
    "retrograde_row",
    "sieve_primes",
    "sturmian_sequence",
    "thue_morse",
    "transpose_motif_to_range",
    "write_lilypond",
]
