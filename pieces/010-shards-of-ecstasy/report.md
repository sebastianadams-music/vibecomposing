# Compositional Report — *Shards of Ecstasy* (Piece 010)

## Overview
*Shards of Ecstasy* is a two-minute algorithmic work for piano trio (**Violin, Violoncello, Piano**) lasting **60 bars of 4/4 at ♩ = 120 BPM** (`120.0 s`, `960` semiquaver ticks). It pits jagged, rhythmically out-of-phase glissando textures against increasingly frequent bursts of ecstatic, Messiaen-inspired chordal writing, driving toward a full-ensemble climax across `mm. 55–60`.

All pitch, rhythm, dynamics, articulation, and structural invariants are computed deterministically by [scripts/generate.py](scripts/generate.py) (`verify_invariants`), producing **2,146** pitched note/chord events (**433** microtonal 24-EDO quarter-tone pitches, **163** low octave/ninth Piano LH stabs, and **123** Messiaenic interjection chords).

---

## 1. Alternating Formal Architecture (`"G"` / `"M"` Block Schedule)
Across 22 alternating blocks, the phasing glissando blocks (`"G"`) progressively contract from **10 bars down to 1 bar**, while the short, ecstatic Messiaen chord interjections (`"M"`, always 1–2 bars) erupt with accelerating frequency:

| Pair | Glissando Block (`"G"`) | Ecstatic Chord Block (`"M"`) | Measures | Key Events |
| :--- | :--- | :--- | :--- | :--- |
| 1 | 10 bars (`G1`) | 1 bar (`M1`) | mm. 1–11 | Initial coprime phasing drift |
| 2 | 8 bars (`G2`) | 1 bar (`M2`) | mm. 12–20 | Internal G-align (`m. 16`), **Convergence #1 (`m. 20`)** |
| 3 | 7 bars (`G3`) | 1 bar (`M3`) | mm. 21–28 | Sustained phase drift |
| 4 | 5 bars (`G4`) | 1 bar (`M4`) | mm. 29–34 | Internal G-align (`m. 32`) |
| 5 | 4 bars (`G5`) | 2 bars (`M5`) | mm. 35–40 | **Convergence #2 (`m. 39`)** |
| 6 | 3 bars (`G6`) | 1 bar (`M6`) | mm. 41–44 | Tightening alternation |
| 7 | 3 bars (`G7`) | 1 bar (`M7`) | mm. 45–48 | Tightening alternation |
| 8 | 2 bars (`G8`) | 1 bar (`M8`) | mm. 49–51 | High-register shift (`ff` → `fff`) |
| 9 | 2 bars (`G9`) | 1 bar (`M9`) | mm. 52–54 | Accelerating cycle |
| 10 | 2 bars (`G10`) | 2 bars (`M10`) | mm. 55–58 | **Climax Convergence #3 (`m. 57`)**, max `6.0` st spread |
| 11 | 1 bar (`G11`) | 1 bar (`M11`) | mm. 59–60 | **Final Convergence (`m. 60`)** → abrupt cutoff |

---

## 2. Phasing Glissando Material (`"G"` Blocks)
- **Coprime Algorithmic Phasing**: Each instrumental strand steps through independent coprime semiquaver period cycles (`piano_rh`: `(7, 5, 6, 5)`, `violin`: `(11, 8, 9, 7)`, `cello`: `(13, 10, 11, 8)`, `piano_lh`: `(17, 14, 13, 11)`), pulling the parts continually in and out of phase while snapping onto **6 full-ensemble convergences** (internal glissando alignments at ticks `240` (`m. 16`) and `496` (`m. 32`), plus structural block downbeats at ticks `304` (`m. 20`), `608` (`m. 39`), `896` (`m. 57`), and `944` (`m. 60`)).
- **Piano RH**: High-register (`≥ C6`, MIDI `84–107`) chromatic downward cascades with uniform staccato articulation (`-.`).
- **Violin & Violoncello**: Harshly bowed (`molto sul pont., feroce`, `crushed bow`) 24-EDO quarter-tone `\glissando` contours in `E4–A5` and `D2–G3`, articulated with accents (`->`) and balanced hairpins (`<` / `>` / `\!`). Every glissando avoids repeated adjacent pitches and rests mid-glissando.

---

## 3. Messiaenic Ecstatic Material (`"M"` Blocks)
All 11 `"M"` blocks draw sequentially from a **persistent non-repeating `17 × 11` isorhythmic series** (`gcd(17, 11) = 1`, cycle length = **187**):
- **Color (17 chords)**: Chord voicings constructed from Olivier Messiaen's symmetrical **Mode 2 (Octatonic)** `{0, 1, 3, 4, 6, 7, 9, 10}` and **Mode 3 (9-note)** `{0, 2, 3, 4, 6, 7, 8, 10, 11}`, transposed dynamically to the shifting tonal center.
- **Talea (11 durations)**: Jagged fast semiquaver cell `(1, 2, 1, 2, 3, 1, 1, 2, 1, 3, 2)` tightening to `(1, 2)` cells during the final climax (`tick ≥ 800`).
- Because only **123** ecstatic chords occur across the piece (`123 < 187`), no Color–Talea combination repeats anywhere in the score.

---

## 4. Piano Left Hand & Shifting Tonality / Ambitus
- **Piano LH Octave/Ninth Punctuation**: Across both `"G"` and `"M"` blocks, the Piano LH interjects low intense `ff`/`fff` staccato chords (`root ≤ B1`, MIDI `24–35`) whose interval content **always contains an octave (`12`) or minor/major ninth (`13`/`14`)**.
- **Descending Key Center**: `key_center_pc(tick)` descends chromatically semitone by semitone every 5 bars (`C# → C → B → B♭ → A → A♭ → G → F# → F → E → E♭ → D`), cycling all 12 pitch classes over the 60 measures.
- **Controlled Pitch Spread**: `pitch_spread(tick)` continuously modulates gesture ambitus strictly within **`[2.0, 6.0]` semitones** (minimum a major second, maximum an augmented fourth), expanding to full **`6.0` semitones (tritone)** across the climactic closing blocks (`mm. 55–60`).

---

## 5. Verification & Build Summary
- **Generator invariants**: `total_events = 2146`, `quarter_tone_notes = 433`, `lh_chords = 163`, `convergences = 6`, zero overlaps/gaps, zero unterminated hairpins.
- **Engraving & Conversion**: Built with LilyPond `2.24.4`, `python-ly` MusicXML conversion, FluidSynth + FFmpeg MP3 synthesis, and SVG scroll/PNG preview export via `scripts/build_piece.py`.
