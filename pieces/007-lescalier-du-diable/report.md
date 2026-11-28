# AI Report — *L'Escalier du Diable (Orchestral)*

## Architectural Overview
*L'Escalier du Diable (Orchestral)* translates György Ligeti's Étude No. 13 state-machine specification into a **22-staff full orchestral score** (`96` bars across **4 macro-cycles**), driven by an immutable eighth-note clock (`1/8 = 260` BPM) punctuated by `6.0`-second *laissez vibrer* Bell Reset interruptions (`4/4` at `4 = 40` BPM).

## Orchestral Allocation (22 Staves / 15 MIDI Channels)
To prevent General MIDI channel wraparound across 22 staves, LilyPond's `\midi` block uses `midiChannelMapping = #'instrument` across 14 distinct melodic GM instruments plus a `\DrumStaff` Tam-tam channel:
- **Group A (Transient Motor — Short Decay)**: Piccolo, Flutes 1–2, Oboes 1–2, Clarinets in Bb 1–2 (`\transposition bes`), Xylophone, Marimba, Harp, and Strings (Pizzicato / `\snappizzicato`).
- **Group B (Shepard Continuum — Sustained, *senza vibrato*)**: Bassoons 1–2, Contrabassoon, Horns in F 1–2 & 3–4 (`\transposition f`), Violins I, Violins II, Violas, Violoncellos, and Contrabasses.
- **Group C (Resonant Bells — Long Decay)**: Trombones 1–3, Tuba, Timpani, Tubular Bells, and Tam-tam (`\DrumStaff`).

## Deterministic State Machine (`scripts/generate.py`)
1. **Pitch Streams & Ascent**:
   - **Stream 1** (`{C#, D#, F#, G#, A#}`) is assigned exclusively to Group A Woodwinds and Mallet Percussion throughout Stages 1 and 2.
   - **Stream 2** (`{C, D, E, F, G, A, B}`) governs Harp and Strings (Pizz.) in Stage 1 and Compression Steps 1–3 of Cycles 1–2, mutating into full 12-tone chromatic clusters in Compression Steps 4–7 and across Cycles 3–4 (`444` diatonic / `149` chromatic Stream 2 events verified).
   - Every new additive cell shifts the active cluster center upward by `+1` (`2`-pulse cell) or `+2` (`3`-pulse cell) semitones.
2. **Stage 1 — The Additive Loop (`16 / 12 / 8 / 6` bars per cycle)**:
   - Alternates `[2+2+3]` (`7/8`) and `[2+2+2+3]` (`9/8`) bars with `sfz` accents on every sub-group downbeat, always doubled by Xylophone and Bartók pizzicato (`\snappizzicato`), while non-accented pulses hocket every 2 eighth notes between Stream 1 (Woodwinds/Marimba) and Stream 2 (Strings Pizz./Harp).
   - Group B runs overlapping ascending Shepard voices with automated Ceiling (`mf → pppp al niente` over the top 15%) and Floor (`pppp → mf` from the bottom 15%) resets.
3. **Stage 2 — Exponential Compression (`14 / 12 / 10 / 10` bars per cycle)**:
   - Strips 2-pulse groups sequentially from `9/8 → 7/8 → 5/8 → 4/8 → 3/8 → 2/8 → 1/8` (`12` accented pulses grouped into `3` bars of `4/8`), scaling dynamics linearly from `mp` to `ffff`.
   - **Registral Expansion Rule**: During Steps 4–7, all Group A and Group B pitches are driven outward into `<= C3` (`48`) and `>= C6` (`84`), leaving the entire middle band `C#3–B5` (`49..83`, strictly enclosing `C3–C5`) completely empty.
4. **Stage 3 (Cycles 1–3 Bell Reset) & Cycle 4 Terminate Override**:
   - Cycles 1–3 cut Groups A & B to silence (`R1\fermata`) while Group C strikes the 7-note polychord `{C#, F#, G#} ∪ {C, E, G, B}` at `ff` *laissez vibrer*, decaying to `mp` across a `6.0`-second dilated `4/4` bar.
   - Cycle 4 overrides Stage 3 with `TERMINATE`: all 22 staves slam `16` accented eighth-note pulses at `fffff` on extremes `C1` (`24`) and `C8` (`108`), ending on a dry `secco` cutoff and a silent bar with `\bar "||"`.
