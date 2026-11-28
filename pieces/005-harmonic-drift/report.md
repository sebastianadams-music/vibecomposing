# AI Report — *Harmonic Drift*

## Compositional Concept & Form
*Harmonic Drift* is an algorithmic three-minute chamber study for **Flute, Oboe, Clarinet in Bb, and Bassoon** (`Allegro`, `4 = 120` BPM, `4/4`, `90` bars = `180.0s`), driven by a single decelerating sinusoidal pitch trajectory mapped across a 1,440-semiquaver temporal grid (`0..1439`).

## Algorithmic Rules Implemented (`scripts/generate.py`)
1. **Decelerating Diminished-12th Tonal Trajectory (`build_tonal_trajectory`)**:
   - Constructed a 1,440-point logarithmic chirp sine wave decelerating from `18.0` cycles/piece at the opening down to `3.0` cycles/piece at the close (average half-piece period lengthening from `54.4` to `114.1` semiquavers).
   - Quantized to the nearest semitone at every rhythmic position, spanning exactly **18 semitones (one diminished 12th)** from `C4` (MIDI `60`) to `Gb5` (MIDI `78`) centered on `A4` (`69`).
2. **Seeding Offsets & Phrase / Rest Rules**:
   - Each instrument begins staggered by one semiquaver (`Flute = 0`, `Oboe = 1`, `Clarinet in Bb = 2`, `Bassoon = 3` semiquavers), seeding independent rhythmic trajectories from the shared pitch curve.
   - At each motif start index `pos`, phrase length is `n_notes = (pos % 9) + 3` (`3–11` notes), anchored to `trajectory[pos]`.
   - At each motif end index `end_pos`, the trailing rest is `(end_pos % 5) - 1` semiquavers (`1–3` semiquavers when positive; `<= 0` is ignored so the instrument launches immediately into the next motif).
3. **Strict Motif-Source Cycling `(a) → (b) → (c) → (d)`**:
   - **(a) Ascending Harmonic Series Run**: Starting on harmonic `h` cycling consecutively `3rd → 9th` above the trajectory pitch (`harmonic_series_midi(..., quarter_tone=True)`), played as slurred semiquavers with an intra-motif crescendo (`\< ... \!`).
   - **(b) Descending Microtonal Chromatic Staccato Hits**: Quarter-tone chromatic descent (`-0.5` semitone steps) articulated staccato (`-.`) using deterministic combinations of semiquavers (`16`), paired dotted semiquavers (`16.`), and quavers (`8`).
   - **(c) Short Legato Lamenting Sighs**: Slurred descending/inflected sighs ending on a leaning quaver with an intra-motif diminuendo (`\> ... \!`).
   - **(d) Octave Jumps → Descending Harmonic Series Run**: Alternating octave leaps on the trajectory pitch class (`t_lo` / `t_hi` staccato) feeding into a slurred descending harmonic run beginning on consecutive harmonics `3rd → 9th` with an intra-motif diminuendo.
4. **Octave Range Transposition, Quarter-Tones & Bb Clarinet Transposition**:
   - Each motif is shifted as a whole by integer octaves (`transpose_motif_to_range`) into the instrument's idiomatic playable range (`Flute`: `C4–A6`, `Oboe`: `Bb3–E6`, `Clarinet in Bb`: concert `D3–D6` engraved `+2` semitones with `\transposition bes`, `Bassoon`: `Bb1–Bb4`).
   - Out of `4,419` total notes, `81.81%` (`3,615`) are semiquavers and `846` use 24-EDO quarter-tone inflections (`cih`, `dih`, `eih`, `fih`, `gih`, `aih`, `bih`, `cisih`, `deh`, etc.), verified in both MIDI pitch-bend output and MusicXML `<alter>` tags.
5. **Motif-Initial Dynamics**:
   - Deterministic arch-shaped dynamics (`pp`–`ff`) are emitted **only** on the first note (`index 0`) of a motif whenever the level shifts or resets after an intra-motif hairpin.

## Shared Library Extensions (`vibe_lib`)
- Extended [shared/python/vibe_lib/pitch.py](file:///Users/sebastianadams/Documents/vibecomposing/shared/python/vibe_lib/pitch.py) with 24-EDO quarter-tone formatting in `midi_to_ly`, plus reusable `harmonic_series_midi` and `transpose_motif_to_range` helpers.
- Extended [shared/python/vibe_lib/rhythm.py](file:///Users/sebastianadams/Documents/vibecomposing/shared/python/vibe_lib/rhythm.py) with `"32"` (`1/8` beat) duration decomposition for cross-bar dotted semiquavers, float pitch support, and explicit `slur_start`, `slur_end`, and `hairpin` attributes on `NoteEvent`.
