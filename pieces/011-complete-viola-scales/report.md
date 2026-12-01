# Compositional Report — *Complete Viola Scales* (Piece 011)

## Overview
*Complete Viola Scales* is a comprehensive **conservatory scale and shifting exercise** for solo viola containing all **24 major and melodic minor scales**, ordered in Circle-of-Fifths relative pairs (`C Major / A Melodic Minor` through `F Major / D Melodic Minor`). Generated deterministically by [scripts/generate.py](scripts/generate.py), the complete set spans **152 measures** of `4/4` at `♩ = 104` BPM (`920` pitched notes, `340` shifted upper A-string notes in 3rd position and above).

---

## 1. Key Layout & Circle-of-Fifths Structure
Each scale is presented with its standard key signature, diatonically exact pitch spelling (e.g. `E♯` in F♯ melodic minor, `B♯` in C♯ melodic minor, `F♯♯` in G♯ melodic minor, and `C♭` in G♭ major), and idiomatic alto-to-treble clef changes for upper-octave legibility:

| Pair | Scales (3 oct. = 7 bars, 2 oct. = 5 bars) | Measures |
| :--- | :--- | :--- |
| 1 | 1. C Major (3 oct.) / 2. A Melodic Minor (2 oct.) | mm. 1–12 |
| 2 | 3. G Major (3 oct.) / 4. E Melodic Minor (3 oct.) | mm. 13–26 |
| 3 | 5. D Major (3 oct.) / 6. B Melodic Minor (2 oct.) | mm. 27–38 |
| 4 | 7. A Major (2 oct.) / 8. F♯ Melodic Minor (3 oct.) | mm. 39–50 |
| 5 | 9. E Major (3 oct.) / 10. C♯ Melodic Minor (3 oct.) | mm. 51–64 |
| 6 | 11. B Major (2 oct.) / 12. G♯ Melodic Minor (2 oct.) | mm. 65–74 |
| 7 | 13. G♭ Major (3 oct.) / 14. E♭ Melodic Minor (3 oct.) | mm. 75–88 |
| 8 | 15. D♭ Major (3 oct.) / 16. B♭ Melodic Minor (2 oct.) | mm. 89–100 |
| 9 | 17. A♭ Major (2 oct.) / 18. F Melodic Minor (3 oct.) | mm. 101–112 |
| 10 | 19. E♭ Major (3 oct.) / 20. C Melodic Minor (3 oct.) | mm. 113–126 |
| 11 | 21. B♭ Major (2 oct.) / 22. G Melodic Minor (3 oct.) | mm. 127–138 |
| 12 | 23. F Major (3 oct.) / 24. D Melodic Minor (3 oct.) | mm. 139–152 |

---

## 2. Rhythmic Exercise Pattern, Bowings & Clefs
- **Metric cell**: Every octave ascending or descending fills one `4/4` bar consisting of a tenuto quarter-note tonic anchor on beat 1 (`\downbow`) followed by six slurred eighth notes on beats 2–4 (`\upbow`), resolving on a dotted-half low tonic and quarter rest (`\bar "||"`) in the final bar.
- **Dynamic arch**: Every scale opens `mf` with a crescendo `\<` to `f` at the top tonic, followed by a diminuendo `\>` back to `mf` on the final resolution.
- **Printable vs. Scrolling Layout**: Each scale concludes with `\bar "||" \break` (except the last) so the printable PDF frames one scale cleanly per system, while Pass 2 (`scroll_settings.ily`) overrides line breaks onto a continuous horizontal score strip.
- **Clef switching**: Scales begin in `\clef alto`, move to `\clef treble` for the uppermost octave(s), and return cleanly to `\clef alto` during the descent.

---

## 3. Physics-Verified Fingering Design
All fingerings (`-0` through `-4`) and string assignments (`IV` = C3, `III` = G3, `II` = D4, `I` = A4) are validated automatically by `verify_viola_fingerings`:
- **Ergonomic hand-frame & shift rules**: Stopped 4-finger groups never exceed a perfect fourth (`5` semitones); string crossings occur strictly on adjacent strings; ascending shifts land on finger `1`; descending shifts depart from finger `1`.
- **Melodic minor descending adjustments**: Standard 1st-position tetrachords are adjusted wherever lowered 6th/7th degrees would otherwise force an unidiomatic augmented-fourth stretch across a string crossing—most notably using open `D4 (0)` in **C** and **F♯** melodic minor descending, open `A4 (0)` in **C♯** and **G** melodic minor descending, and shifting up to `A♭4 (4)` on the D string in **F** melodic minor ascending.
- **Open vs. stopped fingerings**: Scales on open strings (`C`, `G`, and `F`/`F♯` at transitions) exploit open strings `0` cleanly when ascending/descending, while shifted/flat/sharp keys (`D♭`/`C♯`, `D`, `E♭`, `E`, `A♭`/`G♯`, `A`, `B♭`, `B`) employ uniform `1–2–3–4` transposable patterns.

---

## 4. Verification Summary
- **Generator invariants**: `scales = 24`, `total_bars = 152`, `total_notes = 920`, `shifted_notes = 340` — all 12 major and 12 minor pitch classes covered with 7 distinct diatonic letters per octave and zero physical stretch violations.
- **Build pipeline**: Compiled with LilyPond `2.24.4`, `python-ly` MusicXML conversion, FluidSynth MP3 synthesis, and SVG/PNG preview export via `scripts/build_piece.py`.
