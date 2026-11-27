"""MIDI timing analysis, AI token cost calculation, and human composer estimation."""

from __future__ import annotations

import argparse
import json
from pathlib import Path
from typing import Any

import mido

REPO_ROOT = Path(__file__).resolve().parent.parent
DEFAULT_PRICING_PATH = REPO_ROOT / "config" / "pricing.json"
DEFAULT_RATES_PATH = REPO_ROOT / "config" / "composer_rates.json"
DEFAULT_ENV_PATH = REPO_ROOT / "config" / "environmental_impact.json"


def load_json(path: Path) -> dict[str, Any]:
    return json.loads(path.read_text(encoding="utf-8"))


def calculate_ai_cost(tokens: dict[str, Any], pricing_per_1m: dict[str, Any]) -> float:
    """Compute API cost in Euro from token counts and EUR/1M pricing rates."""
    input_toks = float(tokens.get("input") or 0)
    cached_toks = float(tokens.get("cached_input") or 0)
    output_toks = float(tokens.get("output") or 0)
    thinking_toks = float(tokens.get("thinking") or 0)

    input_rate = float(pricing_per_1m.get("input") or 0.0)
    cached_rate = float(pricing_per_1m.get("cached_input") or input_rate)
    output_rate = float(pricing_per_1m.get("output") or 0.0)
    thinking_rate = float(pricing_per_1m.get("thinking") or output_rate)

    cost = (
        (input_toks * input_rate)
        + (cached_toks * cached_rate)
        + (output_toks * output_rate)
        + (thinking_toks * thinking_rate)
    ) / 1_000_000.0
    return round(cost, 6)


def estimate_environmental_impact(
    tokens: dict[str, Any],
    env_config: dict[str, Any] | None = None,
) -> dict[str, Any]:
    """Estimate inference energy (Wh), carbon (g CO2e), and water (mL) from token counts."""
    cfg = env_config or load_json(DEFAULT_ENV_PATH)
    wh_rates = cfg.get("wh_per_1k_tokens", {})

    energy_wh = (
        (float(tokens.get("input") or 0) / 1000.0) * float(wh_rates.get("input", 0.15))
        + (float(tokens.get("cached_input") or 0) / 1000.0) * float(wh_rates.get("cached_input", 0.04))
        + (float(tokens.get("output") or 0) / 1000.0) * float(wh_rates.get("output", 1.20))
        + (float(tokens.get("thinking") or 0) / 1000.0) * float(wh_rates.get("thinking", 1.20))
    )
    co2_grams = (energy_wh / 1000.0) * float(cfg.get("co2_grams_per_kwh", 380.0))
    water_ml = energy_wh * float(cfg.get("water_ml_per_wh", 2.5))

    return {
        "energy_wh": round(energy_wh, 2),
        "co2_grams": round(co2_grams, 2),
        "water_ml": round(water_ml, 1),
        "methodology_summary": cfg.get("methodology_notes", ""),
    }


def resolve_model_pricing(
    model_id: str,
    pricing_config: dict[str, Any] | None = None,
) -> dict[str, Any]:
    """Look up a model's EUR/1M pricing snapshot from config/pricing.json."""
    cfg = pricing_config or load_json(DEFAULT_PRICING_PATH)
    models = cfg.get("models", {})
    key = (model_id or "").strip().lower()
    if key in models:
        entry = models[key]
        return {
            "input": entry.get("input", 0.0),
            "cached_input": entry.get("cached_input", 0.0),
            "output": entry.get("output", 0.0),
            "source_date": cfg.get("last_updated", ""),
            "matched_model": key,
        }
    # Partial match fallback
    for candidate_key, entry in models.items():
        if candidate_key in key or key in candidate_key:
            return {
                "input": entry.get("input", 0.0),
                "cached_input": entry.get("cached_input", 0.0),
                "output": entry.get("output", 0.0),
                "source_date": cfg.get("last_updated", ""),
                "matched_model": candidate_key,
            }
    return {
        "input": 0.0,
        "cached_input": 0.0,
        "output": 0.0,
        "source_date": cfg.get("last_updated", ""),
        "matched_model": "unknown",
    }


def analyze_midi(midi_path: str | Path) -> dict[str, Any]:
    """Parse a MIDI file to extract duration, tempo map (moment -> time_sec), and complexity cues."""
    mid = mido.MidiFile(str(midi_path))
    ticks_per_beat = mid.ticks_per_beat or 384
    ticks_per_whole = ticks_per_beat * 4.0

    # Collect absolute-tick events across all tracks
    tempo_events: list[tuple[int, int]] = []  # (abs_tick, tempo_us_per_beat)
    note_count = 0
    meter_changes = 0
    active_tracks = 0
    max_tick = 0

    for track in mid.tracks:
        abs_tick = 0
        track_has_notes = False
        for msg in track:
            abs_tick += msg.time
            if msg.type == "set_tempo":
                tempo_events.append((abs_tick, msg.tempo))
            elif msg.type == "time_signature":
                meter_changes += 1
            elif msg.type == "note_on" and msg.velocity > 0:
                note_count += 1
                track_has_notes = True
        if track_has_notes:
            active_tracks += 1
        if abs_tick > max_tick:
            max_tick = abs_tick

    # Sort tempo events cleanly, deduplicating same-tick overrides (keep last)
    tempo_events.sort(key=lambda pair: pair[0])
    merged_tempos: list[tuple[int, int]] = []
    for tick, tempo_us in tempo_events:
        if merged_tempos and merged_tempos[-1][0] == tick:
            merged_tempos[-1] = (tick, tempo_us)
        else:
            merged_tempos.append((tick, tempo_us))

    if not merged_tempos or merged_tempos[0][0] > 0:
        merged_tempos.insert(0, (0, 500_000))  # Default 120 BPM

    tempo_map: list[dict[str, float]] = []
    current_time = 0.0
    prev_tick = 0
    prev_tempo = merged_tempos[0][1]

    for idx, (tick, tempo_us) in enumerate(merged_tempos):
        if idx > 0:
            delta_ticks = tick - prev_tick
            current_time += (delta_ticks / ticks_per_beat) * (prev_tempo / 1_000_000.0)
        bpm = round(60_000_000.0 / tempo_us, 4)
        tempo_map.append(
            {
                "moment": round(tick / ticks_per_whole, 6),
                "time_sec": round(current_time, 6),
                "bpm": bpm,
            }
        )
        prev_tick = tick
        prev_tempo = tempo_us

    # Compute total duration from mido + verify tail
    duration_sec = round(float(mid.length), 6)
    tail_time = current_time + ((max_tick - prev_tick) / ticks_per_beat) * (prev_tempo / 1_000_000.0)
    if tail_time > duration_sec:
        duration_sec = round(tail_time, 6)

    total_moments = round(max_tick / ticks_per_whole, 6)
    num_parts = max(1, active_tracks)

    # Heuristic complexity multiplier based on rhythmic density + structural changes
    notes_per_sec = note_count / max(duration_sec, 1.0)
    density_factor = (notes_per_sec - 2.5) * 0.05
    structure_factor = max(0, len(merged_tempos) - 1) * 0.03 + max(0, meter_changes - 1) * 0.03
    raw_complexity = 1.0 + density_factor + structure_factor
    complexity_multiplier = round(max(0.75, min(1.40, raw_complexity)), 2)

    return {
        "duration_sec": duration_sec,
        "total_moments": total_moments,
        "ticks_per_beat": ticks_per_beat,
        "tempo_map": tempo_map,
        "num_parts": num_parts,
        "note_count": note_count,
        "tempo_changes": max(0, len(merged_tempos) - 1),
        "meter_changes": max(0, meter_changes - 1),
        "complexity_multiplier": complexity_multiplier,
    }


def select_ensemble_category(num_parts: int, rates_config: dict[str, Any]) -> tuple[str, dict[str, Any]]:
    """Select the composer commissioning tier matching the number of parts."""
    categories = rates_config["categories"]
    ordered = sorted(categories.items(), key=lambda item: item[1]["max_parts"])
    for key, spec in ordered:
        if num_parts <= spec["max_parts"]:
            return key, spec
    return ordered[-1]


def estimate_human_composer(
    duration_sec: float,
    num_parts: int,
    complexity_multiplier: float = 1.0,
    rates_config: dict[str, Any] | None = None,
) -> dict[str, Any]:
    """Estimate human composer writing hours and commissioning fee range in Euro."""
    cfg = rates_config or load_json(DEFAULT_RATES_PATH)
    bounds = cfg.get("complexity_bounds", {"min": 0.75, "max": 1.40})
    clamped_complexity = max(float(bounds["min"]), min(float(bounds["max"]), float(complexity_multiplier)))

    duration_min = max(0.0, duration_sec / 60.0)
    billable_min = max(1.0, duration_min)  # Minimum 1-minute commissioning floor for very short studies
    category_key, spec = select_ensemble_category(max(1, int(num_parts)), cfg)
    base_hours = float(spec["base_setup_hours"])

    hours = {}
    pay_eur = {}
    for band in ("low", "mid", "high"):
        h_rate = float(spec["hours_per_min"][band])
        e_rate = float(spec["eur_per_min"][band])
        est_hours = (base_hours + duration_min * h_rate) * clamped_complexity
        est_eur = billable_min * e_rate * clamped_complexity
        hours[band] = round(est_hours, 1)
        pay_eur[band] = round(est_eur, 2)

    return {
        "ensemble_category": category_key,
        "ensemble_label": spec["label"],
        "duration_min": round(duration_min, 2),
        "num_parts": int(num_parts),
        "complexity_multiplier": round(clamped_complexity, 2),
        "hours_low": hours["low"],
        "hours_mid": hours["mid"],
        "hours_high": hours["high"],
        "pay_eur_low": pay_eur["low"],
        "pay_eur_mid": pay_eur["mid"],
        "pay_eur_high": pay_eur["high"],
        "methodology_summary": cfg.get("methodology_notes", ""),
    }


def main() -> int:
    parser = argparse.ArgumentParser(description="Analyze MIDI and compute AI/human metrics.")
    parser.add_argument("midi", type=Path, help="Path to score.midi")
    args = parser.parse_args()
    midi_info = analyze_midi(args.midi)
    human = estimate_human_composer(
        duration_sec=midi_info["duration_sec"],
        num_parts=midi_info["num_parts"],
        complexity_multiplier=midi_info["complexity_multiplier"],
    )
    print(json.dumps({"midi": midi_info, "human_estimate": human}, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
