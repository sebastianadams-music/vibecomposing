# Compositional Report — *Lied des Skibidi* (Piece 012)

## Overview
*Lied des Skibidi* is a **Schubert-style tragic art song** for **Medium Voice (`C♯4–F5`) and Piano**, setting original tragic lyrics drawn from *Skibidi Toilet* lore and vocal refrains across **72 measures** of `6/8` at `♩. = 52` BPM (*Andante con moto, malinconico*). Generated deterministically by [scripts/generate.py](scripts/generate.py), the score comprises **154 vocal notes** (`143` sung syllables with 11 melismatic/slurred notes) and uses `vibe_lib.lily` helpers to produce clean LilyPond `2.24.4` notation and MusicXML output.

---

## 1. Formal & Harmonic Architecture

| Section | Measures | Key / Harmonic Motion | Dramatic Role |
| :--- | :--- | :--- | :--- |
| **Piano Prelude** | mm. 1–4 | D minor (`i → v6 → VI → V7`) | *Gretchen*-style rolling `6/8` vortex over descending lament bass (`D – C – B♭ – A`) |
| **Stanza 1** | mm. 5–20 | D minor → F major → E♭ (`♭II`) → A7 → Dm | Verse 1 (*"Cold stands the porcelain..."*) and *sotto voce* Refrain 1 with Neapolitan `E♭` sighs |
| **Interlude 1** | mm. 21–24 | Dm → Gm → F7 → B♭ major | Chromatic-mediant pivot from D minor to `♭VI` (B♭ major) |
| **Stanza 2** | mm. 25–40 | B♭ major → G minor → E♭ → Ger⁺⁶ → A7 | Verse 2 (*Cameraman* & *Speaker*) darkening into *agitato* Refrain 2 (`ff` German⁺⁶ → A7) |
| **Stanza 3 (Dream)** | mm. 41–52 | D major (`I → vi → ii → V`) → B♭ → A7 | Schubertian major-mode *Frühlingstraum* vision (*"Once there were quiet streets..."*) shattered by a modal drop to `♭VI` |
| **Stanza 4 & Coda** | mm. 53–68 | D minor (`ff` → `ppp`) | *Appassionato* climax reaching **`F5`** (`fff`) over hammering chords, fading to a hollow *Der Leiermann* open-fifth drone (`<d, a,>2.`) |
| **Piano Postlude** | mm. 69–72 | D minor (`♭II → V7 → i`) | Final Neapolitan echo settling to `ppp` fermata |

---

## 2. Piano Accompaniment & Vocal Prosody
- **Schubertian Accompaniment Textures**: Three distinct pianistic idioms mirror the song's psychological arc:
  1. **Rolling `6/8` broken chords (`roll` / `roll3`)**: Unrelenting eighth-note motion evoking *Gretchen am Spinnrade* beneath the vocal narrative.
  2. **Arched `6/8` waves (`wave`)**: Shimmering D-major arpeggios over sustained dotted-half basses (`d2.`, `b,2.`, `g,4. e,4.`) during the Stanza 3 major-mode dream.
  3. **Hammering chordal eighths (`hammer`) & Open-fifth drone**: *Erlkönig*-style repeated chords in the climaxes (mm. 35, 39, 52–55) giving way to a bare `<d, a,>2.` hurdy-gurdy drone across mm. 61–71.
- **Vocal Range & Lyric Alignment**: The vocal line sits comfortably in medium-voice tessitura (`MIDI 61–77`, `C♯4–F5`), peaking on `F5` (`f''`) at m. 54 (*"dop,"*). In LilyPond, the vocal staff uses `\new Voice = "vocal"` paired with `\new Lyrics \lyricsto "vocal"` (rather than `\addlyrics`) so both LilyPond engraving and `python-ly` MusicXML conversion succeed without error.

---

## 3. Complete Sung Lyrics

> **Stanza 1**
> Cold stands the porcelain in winter rain,
> A lonely face arises out of the deep,
> *Brr, Skibidi dop, dop, dop, yes, yes,*
> *Skibidi dabudu, deep, deep, deep.*
>
> **Stanza 2**
> The Cameraman weeps behind his glass,
> The Speaker's broken song fades in the night,
> *Brr, Skibidi dop, dop, dop, yes, yes,*
> *Skibidi dabudu, deep, ah, deep!*
>
> **Stanza 3**
> Once there were quiet streets and summer light,
> No singing bowl, no war in empty halls;
> Yet through my dream the fatal echo calls—
>
> **Stanza 4**
> *Brr, Skibidi dop, dop, dop, YES, YES!*
> *Skibidi dabudu, deep, so deep...*
> The water turns, the porcelain remains,
> *Skibidi dop, dop... yes... ah, yes.*

---

## 4. Verification Summary
- **Generator invariants**: `bars = 72`, `vocal_notes = 154`, `syllables = 143`, `min_midi = 61 (C♯4)`, `max_midi = 77 (F5)`.
- **Build & audio verification**: Compiled with LilyPond `2.24.4` (`72` bars, `166.15s` / `2:46`, `834` MIDI notes, `1157` SVG sync markers), converted via `python-ly` MusicXML converter, synthesized to MP3 (`mean_volume: -25.3 dB`, `max_volume: -3.3 dB`), and visually verified via `preview.png` and `scripts/build_piece.py`.
