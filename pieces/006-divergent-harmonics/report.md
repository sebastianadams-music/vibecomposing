# AI Report — *Divergent Harmonics*

## Compositional Concept & Anti-Coalescence Revision
*Divergent Harmonics* is a three-minute algorithmic study for **Flute, Oboe, Clarinet in Bb, and Bassoon** (`Allegro`, `4 = 120` BPM, `4/4`, `90` bars = `180.0s`), refining the trajectory-driven architecture of Piece 005 (*Harmonic Drift*) so instruments can momentarily align and immediately break apart rather than locking into permanent rhythmic/textural coalescence.

## Algorithmic Rules Implemented (`scripts/generate.py`)
1. **Decelerating Diminished-12th Tonal Trajectory (`build_tonal_trajectory`)**:
   - Shared `1,440`-position logarithmic chirp sine wave decelerating from `18.0` to `3.0` cycles/piece (average half-piece period lengthening from `54.38` to `114.14` semiquavers), quantized to the nearest semitone across **`C4` (`60`) to `Gb5` (`78`)** (`18` semitones = one diminished 12th).
2. **Staggered Motif Sources & Harmonics**:
   - All four voices cycle strictly through `(a) → (b) → (c) → (d)`, staggered from bar 1 by both motif source and starting harmonic (`3rd..9th` cycle):
     - **Flute**: offset `0`, starts on **(a)** Ascending harmonic run (harmonic `3rd`)
     - **Oboe**: offset `1`, starts on **(b)** Descending quarter-tone chromatic staccato hits (first harmonic cycle begins at `5th`)
     - **Clarinet in Bb**: offset `2`, starts on **(c)** Short legato lamenting sighs (first harmonic cycle begins at `7th`)
     - **Bassoon**: offset `3`, starts on **(d)** Staccato octave jumps into descending harmonic run (harmonic `9th`)
3. **Per-Instrument Moduli (`m` and `r`) Preventing Permanent Lock-In**:
   - **Phrase length** at motif start `pos`: `(pos % m) + 3` with `m = 7, 8, 9, 11` (Flute `3–9`, Oboe `3–10`, Clarinet `3–11`, Bassoon `3–13` notes).
   - **Post-motif rest** at `end_pos`: `(end_pos % r) - 1` semiquavers with `r = 4, 5, 6, 7` (`<= 0` ignored).
   - **Anti-coalescence audit (`verify_invariants`)**: Across all `6` instrument pairs, there are `38` fleeting coincidences of `(start_pos, motif_type)` with `max_consecutive_locked = 2` (a single brief 2-motif alignment between Clarinet in Bb and Bassoon at `pos = 949, 961` that immediately peels apart at `pos = 971` vs `972`), confirming **zero permanent lock-in** (compared with `160` consecutive locked motifs in Piece 005).
4. **Rhythm, Microtonality, Transposition & Dynamics**:
   - Out of `4,229` total notes, `79.85%` (`3,377`) are semiquavers and `915` use 24-EDO quarter-tone inflections (`ih`/`eh`).
   - Motifs transpose as whole units (`transpose_motif_to_range`) into each instrument's playable range; Clarinet in Bb is written `+2` semitones above concert pitch with `\transposition bes`.
   - Deterministic arch dynamics (`pp`–`ff`) appear only on motif beginnings (`index 0`), paired with intra-motif crescendi (`\< ... \!`) on `(a)` and diminuendi (`\> ... \!`) on `(c)` and `(d)`.
