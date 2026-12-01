#!/usr/bin/env python3
"""Extract AI thinking summaries from Antigravity transcript JSONL logs into thinking.md."""

from __future__ import annotations

import argparse
import json
import re
from pathlib import Path
from typing import Iterable


def _normalize_thinking(text: str) -> str:
    """Normalize line endings and collapse excessive blank lines."""
    normalized = text.replace("\r\n", "\n").replace("\r", "\n").strip()
    normalized = re.sub(r"\n{3,}", "\n\n", normalized)
    return normalized


def _role_from_model(model: str | None) -> str:
    """Map internal model identifier to a clean public role label."""
    if not model:
        return ""
    low = model.lower()
    if "neon" in low:
        return "Planning"
    if "hydrogen" in low:
        return "Execution"
    return ""


def _format_timestamp(created_at: str | None) -> str:
    """Format an ISO-8601 UTC timestamp like 2026-12-01T16:12:34Z cleanly."""
    if not created_at:
        return ""
    clean = created_at.strip()
    if clean.endswith("Z"):
        return clean[:-1].replace("T", " ") + " UTC"
    return clean.replace("T", " ")


def _parse_slice_spec(spec: str) -> tuple[Path, int, int]:
    """Parse '<transcript_path>:<start_step>:<end_step>' (0-indexed inclusive)."""
    parts = spec.rsplit(":", 2)
    if len(parts) != 3:
        raise ValueError(f"Invalid --slice '{spec}'; expected <path>:<start>:<end>")
    path_str, start_str, end_str = parts
    start, end = int(start_str), int(end_str)
    if start < 0 or end < start:
        raise ValueError(f"Invalid step range {start}:{end} in '{spec}'")
    return Path(path_str).expanduser().resolve(), start, end


def _parse_excludes(exclude_specs: Iterable[str] | None) -> tuple[set[int], set[tuple[Path, int]]]:
    """Parse --exclude specs of form '<step>' or '<transcript_path>:<step>'."""
    global_steps: set[int] = set()
    scoped_steps: set[tuple[Path, int]] = set()
    for spec in exclude_specs or ():
        if ":" in spec:
            path_str, step_str = spec.rsplit(":", 1)
            scoped_steps.add((Path(path_str).expanduser().resolve(), int(step_str)))
        else:
            global_steps.add(int(spec))
    return global_steps, scoped_steps


def extract_thinking_markdown(
    title: str,
    slices: Iterable[str],
    excludes: Iterable[str] | None = None,
) -> tuple[str, int]:
    """Extract non-empty thinking blocks across transcript slices as Markdown."""
    global_excludes, scoped_excludes = _parse_excludes(excludes)
    collected: list[dict[str, str]] = []

    for slice_spec in slices:
        transcript_path, start_idx, end_idx = _parse_slice_spec(slice_spec)
        with transcript_path.open("r", encoding="utf-8") as fh:
            for idx, line in enumerate(fh):
                if idx < start_idx:
                    continue
                if idx > end_idx:
                    break
                if idx in global_excludes or (transcript_path, idx) in scoped_excludes:
                    continue
                stripped = line.strip()
                if not stripped:
                    continue
                entry = json.loads(stripped)
                thinking = _normalize_thinking(entry.get("thinking") or "")
                if not thinking:
                    continue
                collected.append(
                    {
                        "role": _role_from_model(entry.get("model")),
                        "timestamp": _format_timestamp(entry.get("created_at")),
                        "thinking": thinking,
                    }
                )

    count = len(collected)
    noun = "step" if count == 1 else "steps"
    lines: list[str] = [
        f"# AI Thinking Steps — {title}",
        "",
        f"*Recorded model reasoning summaries from the session that composed and built this piece ({count} {noun}).*",
        "",
    ]

    for num, item in enumerate(collected, start=1):
        role_suffix = f" — {item['role']}" if item["role"] else ""
        ts_suffix = f" (`{item['timestamp']}`)" if item["timestamp"] else ""
        lines.append(f"## Step {num}{role_suffix}{ts_suffix}")
        lines.append("")
        lines.append(item["thinking"])
        lines.append("")
        if num < count:
            lines.append("---")
            lines.append("")

    return "\n".join(lines).rstrip() + "\n", count


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Extract recorded AI thinking blocks into a piece thinking.md file."
    )
    parser.add_argument("--title", required=True, help="Piece title for the Markdown heading.")
    parser.add_argument("--out", required=True, type=Path, help="Output thinking.md path.")
    parser.add_argument(
        "--slice",
        dest="slices",
        action="append",
        required=True,
        help="Transcript slice as <transcript_path>:<start_step>:<end_step> (inclusive).",
    )
    parser.add_argument(
        "--exclude",
        dest="excludes",
        action="append",
        default=[],
        help="Optional step to exclude as <step> or <transcript_path>:<step>.",
    )
    args = parser.parse_args()

    markdown, count = extract_thinking_markdown(
        title=args.title,
        slices=args.slices,
        excludes=args.excludes,
    )
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(markdown, encoding="utf-8")
    print(f"Wrote {args.out} ({count} thinking steps)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
