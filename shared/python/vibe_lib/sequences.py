"""Deterministic mathematical sequences, prime sieves, and golden-ratio curves."""

from __future__ import annotations

import math
from typing import Sequence, TypeVar

T = TypeVar("T")

PHI: float = (1.0 + math.sqrt(5.0)) / 2.0
GOLDEN_RATIO_POINT: float = 1.0 / PHI  # ~0.61803398875


def fibonacci_word(length: int) -> list[int]:
    """Generate the binary Fibonacci word (0/1) of exact length `length`."""
    if length <= 0:
        return []
    a, b = [0], [0, 1]
    while len(b) < length:
        a, b = b, b + a
    return b[:length]


def thue_morse(length: int) -> list[int]:
    """Generate the aperiodic Thue-Morse binary sequence of length `length`."""
    return [bin(i).count("1") & 1 for i in range(max(0, length))]


def sturmian_sequence(length: int, slope: float = GOLDEN_RATIO_POINT, offset: float = 0.0) -> list[int]:
    """Generate an aperiodic Sturmian sequence from an irrational Beatty difference."""
    out: list[int] = []
    for n in range(1, max(0, length) + 1):
        val = math.floor((n + 1) * slope + offset) - math.floor(n * slope + offset)
        out.append(int(val))
    return out


def palindromize(seq: Sequence[T], mirror_center: bool = True) -> list[T]:
    """Return an exact palindrome formed from `seq` (forwards == backwards)."""
    items = list(seq)
    if not items:
        return []
    if mirror_center:
        return items + list(reversed(items[:-1]))
    return items + list(reversed(items))


def sieve_primes(limit: int) -> list[int]:
    """Return all prime numbers <= `limit` in ascending order."""
    if limit < 2:
        return []
    is_prime = [True] * (limit + 1)
    is_prime[0] = is_prime[1] = False
    for p in range(2, int(math.isqrt(limit)) + 1):
        if is_prime[p]:
            for multiple in range(p * p, limit + 1, p):
                is_prime[multiple] = False
    return [n for n, flag in enumerate(is_prime) if flag]


def golden_density_curve(
    x: float,
    peak: float = GOLDEN_RATIO_POINT,
    rise_power: float = 1.6,
    fall_power: float = 3.8,
) -> float:
    """Unimodal density envelope in [0.0, 1.0] peaking at `peak` (~0.618) with steep tail-off."""
    clamped = max(0.0, min(1.0, float(x)))
    if clamped <= peak:
        ratio = clamped / peak if peak > 0 else 1.0
        return ratio**rise_power
    tail_span = 1.0 - peak
    ratio = (1.0 - clamped) / tail_span if tail_span > 0 else 0.0
    return max(0.0, ratio**fall_power)
