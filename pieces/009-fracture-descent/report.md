# AI Report — *Fracture Descent*

## Compositional Concept & Form
*Fracture Descent* is a two-minute algorithmic phasing study for **Piano Trio (Violin, Violoncello, and Piano)** (`Agitato, feroce`, `4 = 120` BPM, `4/4`, `60` bars = `120.0s`), pitting brittle ultra-high piano staccato cascades against aggressively bowed 24-EDO quarter-tone string glissandi and deep left-hand octave/ninth punctuations.

## Algorithmic Design (`scripts/generate.py`)
1. **Descending Key Centre & Bounded Pitch Spread**:
   - **`key_center_pc`**: Steps downward semitone-by-semitone every `5` bars (`80` semiquaver ticks) across all 12 chromatic pitch classes: `C# → C → B → Bb → A → Ab → G → F# → F → E → Eb → D`.
   - **`pitch_spread`**: Modulates continuously between a minimum of **`2.0` semitones (tone)** and a maximum of **`6.0` semitones (augmented fourth)**, opening to the full `6.0`-semitone tritone across the Bar 57–58 climax.
2. **Coprime Phasing & Key Convergences**:
   - Each of the four instrumental streams (`piano_rh`, `violin`, `cello`, `piano_lh`) runs on its own sequence of coprime semiquaver period cycles (`build_phased_starts`), drifting continuously out of phase across 4 macro-segments (`off_anchor_4part_syncs = 0`) while converging dead-on simultaneously at **`m. 20` (`tick 304`)**, **`m. 40` (`tick 624`)**, the **`m. 57` climax (`tick 896`)**, and the **`m. 60` final stinger (`tick 944`)**.
3. **Instrumental Material (`2,385` total events)**:
   - **Piano RH (`C6–Bb7`, `>= 84`)**: Repetitive staccato (`-.`) downward chromatic cascades spanning `int(round(pitch_spread))` (`2–6` semitones), accelerating into 32nd-note bursts at the climax.
   - **Violin & Violoncello (`669` quarter-tone notes)**: Harshly bowed `sul pont., molto marc.` 24-EDO microtonal `\glissando` sweeps spanning `[base, base + pitch_spread]` with dynamic hairpins.
   - **Piano LH (`72` low chords, `C1–B1` roots)**: Intense `->-.` `ff`/`fff` staccato chords always containing an octave (`12`), minor ninth (`13`), or major ninth (`14`), expanding to 3-note octave+ninth voicings at convergence points and the `mm. 57–60` climax before an abrupt cutoff into `\bar "||"`.
