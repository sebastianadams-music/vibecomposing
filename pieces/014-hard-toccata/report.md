# AI Report — Hard Toccata

## Stylistic Grounding
**Hard Toccata** is a short solo pipe organ toccata modeled on the compositional style of Irish composer **Gerald Barry** (*Organ Concerto* 2018, *Hard D*, *The Intelligence Park*, *Piano Quartet No. 1*, *Triorchic Blues*):

- **Brutal Triple-Octave Unisons**: Strips away harmonic padding in favour of stark, full-registration unisons (`Manuals RH + LH + Pedal` locked onto identical pitch classes and rhythms) propelled at full pelt.
- **Mangled Bach Chorale Passing Chords**: Deploys stiff, non-legato Baroque 4-part chorale progressions in C major and A minor, systematically sabotaged by wrong-note bass clashes (`F#2`, `C#2`, `Bb2` beneath bright tonic triads) and a mechanical "stuck-record" loop.
- **Strict Rhythmic & Octave Canon**: Runs an unrelenting 3-voice octave canon (`RH`, `LH` +2 beats, `Pedal` +4 beats) with jagged leaps, tritones, and Baroque-derived triadic shards.
- **Abrupt Formal Cuts & Register Chasms**: Replaces gentle transitions with guillotine cutoffs, a complete 1-bar **"Power cut"** silence (m. 43), and an extreme registral chasm (mm. 44–47) pitting shrieking high manuals against a roaring subterranean pedal while the left hand sits completely tacit.
- **Deadpan, Diamond-Hard Finale**: Collides chorale blocks directly into unison steamrollers at `♩ = 164` `\fff`, ending with three spaced tonic `C` unison strikes and an abrupt double barline.

## Algorithmic & Structural Mechanisms (`scripts/generate.py`)
- **Asymmetric Unison Generator (`build_block_a`)**: Drives a 5-eighth-note diatonic-plus-tritone cell (`[C, B, G, C, F#]`) across `4/4` barlines so metric accents shift continuously before erupting into 16th-note runs and a beat-3 cutoff.
- **Sabotaged Chorale & Stuck-Record Loop (`build_block_b`)**: Harmonizes C major / A minor passing-chord phrases over mismatched pedal basses, then jams a 2-beat passing-chord pair 8 consecutive times across mm. 21–24.
- **Timeline-Sliced 3-Voice Canon (`build_canon_subject`, `build_block_c`, `_slice_stream_to_bars`)**: Generates a 14-bar (`224` sixteenth-note) canonic subject whose `dur=4` events sit on beat boundaries so +4/+8 sixteenth shifts stay aligned, mapped into playable `RH`, `LH`, and `Pedal` octaves.
- **Playable Organ Engraving (`vibe_lib.lily`, `vibe_lib.pitch`)**: Renders a 3-staff score (`Manuals` `PianoStaff` + `Pedal` `Staff`, `midiInstrument = "church organ"`) enforcing playable ranges (`C4–F6` RH, `C2–G4` LH, `C2–D4` Pedal) and chord spans `<= 12` semitones.

## Formal Architecture (70 Measures, 4/4)

| Block | Measures | Tempo | Registration | Musical Content |
| :--- | :---: | :--- | :--- | :--- |
| **A. Triple-Octave Unison Steamroller** | 1–14 | ♩ = 152 (*Fierce, mechanical (full pelt)*) | Full Organ (8' 4' 2' + Mixt. + Reeds) / Ped. 16' 8' 4' + Reeds | 5-eighth asymmetric cell across barlines in exact 3-octave unison (`mm. 1–10`), 16th-note sprint (`mm. 11–13`), 4 tonic strikes + `r2` guillotine silence (`m. 14`) |
| **B. Mangled Bach Chorale Passing-Chord Machine** | 15–26 | ♩ = 112 (*Stiff, deadpan*) | Gt. Principals 8' 4' 2' (non legato) | Stiff C-major/A-minor Baroque chorale with wrong-bass cadences (`F#2`, `Bb2`, `C#2`), 8x stuck-record 2-beat loop (`mm. 21–24`), beat-4 cutoff (`m. 26`) |
| **C. Strict 3-Voice Octave Canon** | 27–42 | ♩ = 152 (*Fierce, relentless*) | Gt. + Pos. + Sw. (bright, fierce) | 14-bar jagged subject in strict canon (RH at beat 1, LH +2 beats, Pedal +4 beats), closing in hammering cadential unisons (`mm. 41–42`) |
| **D. Power Cut & Extreme-Register Chasm** | 43–52 | ♩ = 152 (*Manic, brittle*) | Pos. 4' + 2' + Cymbel (shrill) | Complete 1-bar `"Power cut"` silence (`m. 43`), shrill RH ostinato over roaring Pedal with LH tacit (`mm. 44–47`), off-beat LH tritone stabs colliding (`mm. 48–52`) |
| **E. Chorale-Unison Collision & Full-Pelt Finale** | 53–70 | ♩ = 164 (*Full pelt, brutal*) | Tutti — Full Organ (all couplers) | Alternating 2-bar `\fff` chorale & unison blocks (`mm. 53–60`), ascending unison sprint (`mm. 61–67`), alternating `C-E-G-C` / `C-F#-A-C` hammers (`mm. 68–69`), 3 spaced tonic strikes (`m. 70`) |

## Verification
- `scripts/generate.py` verifies: `70` measures, exact `16` sixteenth-note sums per bar, playable organ ranges (`MIDI 36–89`) and `<= 12`-semitone spans, exact pitch-class and rhythmic equality across `RH/LH/Pedal` in Block A (`mm. 1–13`), strict 3-voice canon alignment in Block C (`mm. 27–40`), total silence on `m. 43`, and `LH` tacit chasm on `mm. 44–47`.
- Verified generator output: `70` bars, `1702` notated pitch events (`MIDI 36–89`, `C2–F6`), estimated score duration `115.21s`.
- Verified `build_piece.py` output: `115.21s` (`70` bars, `1702` MIDI notes, `3` tempo changes, `2024` SVG sync markers, `python-ly` MusicXML conversion with zero warnings, FluidSynth `MuseScore_General.sf3` MP3 render at `mean_volume: -18.0 dB` / `max_volume: -0.6 dB`).
