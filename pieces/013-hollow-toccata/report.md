# AI Report — 2026.13 (Hollow Toccata)

## Stylistic Grounding
**2026.13 (Hollow Toccata)** is a short solo pipe organ toccata modeled on the compositional practice and organ writing of Irish composer **Sebastian Adams**:

- **Organ Vocabulary (*Singing Hollow*, 2025)**: Directly synthesizes the six textural material categories specified for the organ in Adams's site-specific installation at St Audoen's Church, Dublin — **runs**, **cluster chords**, **very high squeaks**, **bell imitations**, **ostinato chords**, and **low rumbles** — alongside **mandated listening windows** (complete silences where the instrument stops entirely to expose the acoustic decay of the room).
- **Method-Ringing & Metallic Spectra**: Echoes the church bells of St Audoen's through an exact **Plain Hunt on 6 bells** change-ringing permutation engine projected onto an acoustic bell-spectrum pitch set (`D, E, G#, A, B, C#`).
- **Procedural Harmony & Endurance (*Circum*, *2021.1*, *Rhythm Study No. 3*)**: Uses outward-expanding stacked-interval wedges (`expanding_wedge`) rather than functional tonality, paired with aperiodic **Thue-Morse** and **Sturmian** rhythmic partitioning and catalogue-style numeric titling (*2026.13*).

## Algorithmic Architecture (`scripts/generate.py`)
- **`plain_hunt(n=6)`**: Generates the 12 unique rows of Plain Hunt on 6 bells by alternating `(0,1)(2,3)(4,5)` and `(1,2)(3,4)` swaps before returning to rounds.
- **`expanding_wedge(center_midi, count)`**: Expands pitches outward from a local axis via alternating interval leaps (`+1, -1, +5, -5, +6, -6, +2, -2, +7, -7`).
- **`vibe_lib.sequences` (`thue_morse`, `sturmian_sequence`)**: Drives manual hand-switching between Right Hand and Left Hand in interlocking semiquaver runs (Sections I & IV) and asymmetric `5+5+6` / `3+3+2` ostinato chord groupings (Section III).
- **`vibe_lib.pitch` & `vibe_lib.lily`**: Formats 3-staff organ notation (`Manuals` `PianoStaff` + `Pedal` `Staff`, `midiInstrument = "church organ"`) with strict per-staff range clamping (`C4–F6` RH, `C2–G4` LH, `C2–D4` Pedal) and chord spans capped at `<= 12` semitones.

## Formal Structure (56 Measures, 4/4)

| Section | Measures | Tempo | Registration | Primary Textural Materials |
| :--- | :---: | :--- | :--- | :--- |
| **I. Ignition & Bell-Hunting Runs** | 1–12 | ♩ = 116 (*Mechanisch, resonant*) | Gt. 8' 4' 2' + Mixt. / Ped. 16' Subbass, 8' Principal | Bell-imitation strikes, Thue-Morse Plain Hunt 16th runs, beating `C2–Db2` pedal rumbles, `pp` Swell 2' high squeaks (mm. 4, 8, 11) |
| **II. Listening Window I & Stacked-Interval Clusters** | 13–22 | ♩ = 88 (*Still, listening*) | Sw. Strings + Celeste / Sw. 2' Piccolo | m. 13 complete silence (`r1` listening window), `p`→`ff` terraced `expanding_wedge` cluster chords, sudden `pp` high squeaks (mm. 16, 19, 21), subterranean pedal rumbles |
| **III. Phasing Ostinato & Change-Ringing Engine** | 23–36 | ♩ = 116 (*Driving, relentless*) | Gt. + Sw. coupled (8' 4' 2') | Sturmian/Thue-Morse LH ostinato chords (`5+5+6` / `3+3+2`), full 12-row Plain Hunt RH runs & bell imitations, accelerating stacked-tritone/fourth pedal cantus |
| **IV. Full Organ Fracture & Endurance Climax** | 37–46 | ♩ = 128 (*Furioso, meccanico*) | Full Organ (Tutti, 16' 8' 4' 2' + Mixt. + Reeds) | `\fff` interlocking 16th runs vs. Plain Hunt cluster-chord slabs, grinding pedal rumble ostinato, 9-note full-organ cluster & beat-4 guillotine cutoff (m. 46) |
| **V. Listening Window II & Stripped-Down Hollow Coda** | 47–56 | ♩ = 68 (*Hollow, fragile*) | Sw. 8' Flute + 2' Piccolo (box closed) | m. 47 complete silence (`r1` listening window), sparse isolated high squeaks, distant bell dyads, quiet `C2` pedal drone with brief `Db2` beating flicker (m. 52), `\pp` *morendo* close |

## Verification
- `scripts/generate.py` enforces exact `16` sixteenth-note sums per bar across all three staves, unique 12-row Plain Hunt cycles, complete silence on mm. 13 and 47, playable organ ranges (`MIDI 36–89`), and `<= 12`-semitone manual/pedal chord spans.
- Verified generator output: `56` bars, `1164` notated pitch events (`MIDI 36–89`, `C2–F6`), estimated score duration `135.11s`.
- Verified `build_piece.py` output: `135.11s` (`56` bars, `1164` MIDI notes, `4` tempo changes, `1649` SVG sync markers, `python-ly` MusicXML conversion with zero warnings, FluidSynth `MuseScore_General.sf3` MP3 render at `mean_volume: -18.8 dB` / `max_volume: 0.0 dB`).
