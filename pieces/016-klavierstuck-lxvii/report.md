# AI Report — Klavierstück LXVII (Six-Seven, Pure Craic)

## Concept & Compositional Synthesis
**Klavierstück LXVII (Six-Seven, Pure Craic)** imagines Karlheinz Stockhausen composing for solo piano as an Irish Gen Alpha kid growing up in Dublin on TikTok—colliding genuine Darmstadt total serialism (*Klavierstücke V, VII, IX, X*, *Gruppen*, *Tierkreis*, *LICHT* super-formula) with Irish trad-session lilt and Gen Alpha brainrot obsessions (*"6-7"*, *"mewing"*, *"aura +1000"*, *"chicken fillet roll"*).

## Serialist & Algorithmic Mechanics (`scripts/generate.py`)
- **12-Tone Formula Row (`FORMULA_ROW`)**: `[60, 66, 61, 71, 64, 65, 70, 62, 69, 63, 68, 67]`, opening with Stockhausen's signature tritone (`C–F#`) and major-seventh/minor-ninth leaps. Transformed via `invert_row` and `retrograde_row` (`vibe_lib.pitch`) into `P`, `I`, `R`, and `RI`.
- **Serialized Parameters & Sequence Splitting**: Cycles through 6 extreme dynamics (`\ppp, \pp, \mp, \f, \ff, \fff`) and 5 articulations (`-.`, `->`, `--`, `-^`, none), while `thue_morse` and `sturmian_sequence` (`vibe_lib.sequences`) govern hand-splitting and rhythmic density.
- **Playable Piano Bounds**: Enforces `rh` (`MIDI 55–98`, `G3–D7`) and `lh` (`MIDI 24–67`, `C1–G4`), max 4 notes per chord, and max chord span `<= 12` semitones.

## *Momentform* Architecture (60 Measures, 4/4)

| Moment | Measures | Tempo | Stockhausen Reference & Irish Gen Alpha Framing |
| :--- | :---: | :--- | :--- |
| **I. "6-7" (*Klavierstück IX* Brainrot Ostinato)** | 1–10 | ♩ = 138 (*Six-Seven! (dead serious)*) | Obsessive repeated 4-note dissonant chord `<C4 C#4 F#4 B4>` hammered in alternating **6** and **7** eighth-note bursts (`\fff` / `\pp`), detonating into 5-octave 16th-note constellations (mm. 7–10) |
| **II. "Mewing & Sympathetic Resonance" (*Klavierstück V/VII* Halo)** | 11–20 | ♩ = 66 (*Locked in (silently depress)*) | Quiet sustained LH bass chords (`damper down — locked in`) under high, delicate serial points (`MIDI 76–98`) pierced by sudden `\f->` pings (`aura +1000`) |
| **III. "Skibidi Gruppen" (Hyper-Pointillism)** | 21–32 | ♩ = 126 (*Pure chaotic craic (serialised)*) | Total-serialist rotation of `P`, `I`, `R`, `RI` across extreme registers, per-event serialized dynamics (`\fff` beside `\ppp`), and jagged Darmstadt leaps |
| **IV. "Céilí on Sirius" (Cosmic Irish Jig/Reel)** | 33–42 | ♩ = 144 (*Trad session on Sirius*) | D-mixolydian / A-dorian ornamental reel rhythms crashing directly into `FORMULA_ROW` tritones and bass slap chords (`grand stretch in Sirius`, `fierce craic`, `g'wan the row!`) |
| **V. "Chicken Fillet Roll Cluster Slabs" (*Klavierstück X*)** | 43–50 | ♩ = 112 (*Absolute notions (clusters)*) | Brutal 4-note chromatic cluster slabs hurling between `C1` (`24–35`) and `C7` (`84–96`), broken by stark silent decay windows (`cooked`, `zero chill`) |
| **VI. "Tierkreis Sign-Off & Final 6-7 Glitch" (*LICHT* Coda)** | 51–60 | ♩ = 84 (*Cosmically sound (farewell)*) | Spare *Tierkreis* formula melody (`fair play, Karlheinz`), abruptly hijacked by a final **6-7** glitch (`mm. 56–58`) before dissolving onto `C7` over `C1` (`\ppp`, `sound out, g'luck`) |

## Verification
- `scripts/generate.py` verifies: `60` bars summing to `16` sixteenths each, all 12 pitch classes present in `P`, `I`, and `R`, playable bounds (`MIDI 24–98`), `>= 13` attacks of the signature `6-7` chord, extreme dynamic spread (`\ppp` to `\fff`), and `>= 60`-semitone total registral span.
- Verified generator output: `60` bars, `828` notated pitch events (`53` attacks of `CHORD_67`, `MIDI 24–96` / `C1–C7`, 72-semitone span), estimated score duration `138.99s`.
- Verified `build_piece.py` output: `138.99s` (`60` bars, `828` MIDI notes, `5` tempo changes, `1254` SVG sync markers, `python-ly` MusicXML conversion with zero warnings, FluidSynth `MuseScore_General.sf3` MP3 render at `mean_volume: -23.6 dB` / `max_volume: 0.0 dB`, `4`-page engraved PDF).
