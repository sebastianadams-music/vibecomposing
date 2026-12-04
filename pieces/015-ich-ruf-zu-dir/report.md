# AI Report — Ich ruf zu dir (Pointillistic Refractions)

## Source Fidelity (J. S. Bach, BWV 177.5 / BWV 639)
**Ich ruf zu dir (Pointillistic Refractions)** is an ethereal, Webernian *Klangfarbenmelodie* arrangement of J. S. Bach's four-part chorale *Ich ruf zu dir, Herr Jesu Christ* (**BWV 177.5**, expanded A–A–B bar form), transposed down a major second (`-2` semitones) into the **F minor** key of the famous *Orgelbüchlein* prelude (**BWV 639**) and stretched `2x` in tempo/duration (`quarter = 8 sixteenths`).

- **100% Chorale Pitch & Rhythm Preservation**: All **351** notes across Soprano (`88`), Alto (`87`), Tenor (`95`), and Bass (`81`) are loaded programmatically from `music21.corpus` (`bach/bwv177.5.mxl`) and sounded at their exact augmented onset (`CHORALE_START_16 = 56`, m. 4 beat 3 → F minor downbeat at m. 5) with matching pitch class, culminating in Bach's authentic F-major *Tierce de Picardie* cadence (`m. 38`) and postlude dissolution.

## Crash Ensemble Instrumentation & Extended-Technique Roster (9 Performers, 10 Staves)

| Instrument | Clef | Range (MIDI) | Extended Techniques Employed |
| :--- | :--- | :---: | :--- |
| **Flute** | Treble | 60–89 | `aeolian (50% air)`, `whistle tone` (`\flageolet`), `flz.` (`:32`), `bisbigliando`, `key click + pitch` |
| **Clarinet in Bb** | Treble | 53–84 | `subtone`, `air tone`, `soft slap tongue`, `bisbigliando`, `key click` |
| **Electric Guitar** | Treble | 60–88 | `e-bow`, `nat. harm.` (`\flageolet`), `vol. swell`, `sul pont. chime`, `behind bridge` |
| **Percussion (Vib. & Crotales)** | Treble | 53–89 | `bowed vib.`, `soft yarn (l.v.)`, `harm. node` (`\flageolet`), `bowed crotale` (`\flageolet`) |
| **Piano (RH / LH)** | Treble / Bass | 39–91 | `pizz. inside`, `palm muted`, `harm. (touch node)` (`\flageolet`), `una corda, bell-like`, `silently depress` |
| **Violin** | Treble | 55–89 | `sul tasto, flaut.`, `nat. harm.` (`\flageolet`), `col legno batt.`, `pizz.`, `sul pont. trem.` (`:32`) |
| **Viola** | Alto | 48–77 | `sul tasto, flaut.`, `nat. harm.` (`\flageolet`), `col legno tratto`, `pizz.`, `sul pont. trem.` (`:32`) |
| **Cello** | Bass | 39–69 | `sul tasto, flaut.`, `nat. harm.` (`\flageolet`), `col legno batt.`, `pizz.`, `sul pont. trem.` (`:32`) |
| **Double Bass** | Bass | 39–60 | `pizz. (l.v.)`, `harm.` (`\flageolet`), `sul tasto (senza vib.)`, `col legno tratto`, `arco flaut.` |

## Pointillistic *Klangfarbenmelodie* & Formal Architecture (`scripts/generate.py`)
- **Voice-Splitting Engine**: Uses `sturmian_sequence` and `thue_morse` from `vibe_lib.sequences` to rotate consecutive notes of each Bach SATB voice across its timbral pool without repeating the same instrument consecutively or overlapping notes on any staff.
- **Harmonic Halo Echoes**: Long Bach notes (`orig_dur >= 8`) trigger a delayed (`+2` or `+4` sixteenths) `+12` octave natural harmonic / whistle-tone / bowed / e-bow shadow in a second instrument (`\ppp`–`\pp`).
- **3-Part Formal Layout (44 Measures, 4/4)**:
  1. **Prelude (mm. 1–4 beat 2, ♩ = 64 *Lontano, sospeso*)**: Floating F-minor overtone mist (`F, C, Ab, G, Eb`) across all 9 instruments.
  2. **Chorale Refractions (m. 4 beat 3 – m. 38 beat 2)**: All 351 Bach SATB notes refracted pointillistically with a quiet dynamic arch (`\pp` → `\p` → `\mp` at mm. 20–26 → `\pp`).
  3. **Postlude (m. 38 beat 3 – m. 44, ♩ = 52 *Morendo, evanescente* at m. 39)**: F-major *Tierce de Picardie* (`F–A–C`) dissolves upward into crystalline harmonics, whistle tones, bowed crotales, and soft bass pizzicati, closing on `\bar "||"`.

## Verification
- `scripts/generate.py` verifies: `44` bars, strictly non-overlapping timelines within playable ranges across all 10 staves, `351/351` Bach chorale notes present at exact augmented onsets and pitch classes, balanced pointillistic distribution (`>= 15` notes and `<= 35%` per staff), `32` distinct extended-technique markings, and pure `{F, A, C}` *Tierce de Picardie* harmony in `m. 44`.
- Verified generator output: `44` bars, `551` total notated pitch events (`MIDI 39–89`), estimated score duration `170.19s`.
- Verified `build_piece.py` output: `170.19s` (`44` bars, `551` MIDI notes, `1` tempo change, `1930` SVG sync markers, `python-ly` MusicXML conversion with zero warnings, FluidSynth `MuseScore_General.sf3` MP3 render at `mean_volume: -28.2 dB` / `max_volume: -10.3 dB`).
