# Prompt — L'Escalier du Diable (Orchestral)

```text
## Below is a prompt I generated using Gemini Hydrogen after asking it to make an orchestral equivalent of Ligeti's l'escalier du diable for orchestra. Please make a piece using it and referring to the system prompt  vibecomposing/MASTER_PROMPT.md

# TASK: ORCHESTRAL ADAPTATION OF LIGETI'S "L'ESCALIER DU DIABLE"
Generate a deterministic orchestral score/MIDI/notation plan based strictly on the state machine and ruleset below. Do not deviate from the rhythmic, pitch, or orchestration constraints.

## 1. GLOBAL PARAMETERS
- **Base Pulse (Clock):** Constant eighth note (`1/8`) = 260 BPM. Tempo is immutable throughout the piece.
- **Time Signatures:** Derive bar lengths strictly from the active additive cell sum (e.g., `[2+2+3]` = `7/8`; `[2+2+2+3]` = `9/8`; `[2+3]` = `5/8`; `[1]` = `1/8` or grouped into `4/8` with accents on every eighth note).
- **Ensemble Allocation:**
  - **Group A (Transient Motor - Short Decay):** Piccolo, 2 Flutes, 2 Oboes, 2 Clarinets in Bb, Xylophone, Marimba, Harp, Strings (Pizzicato).
  - **Group B (Shepard Continuum - Sustained):** 2 Bassoons, Contrabassoon, 4 Horns in F, Strings (Arco, *senza vibrato*).
  - **Group C (Resonant Bells - Long Decay):** 3 Trombones, Tuba, Timpani, Tubular Bells, Tam-tam.

## 2. PITCH & HARMONIC RULES
- **Stream 1 (Pentatonic Grid):** `{C#, D#, F#, G#, A#}` (Black-key collection). Assigned exclusively to Woodwinds and Mallet Percussion.
- **Stream 2 (Diatonic/Chromatic Grid):** `{C, D, E, F, G, A, B}` (White-key collection), mutating into full 12-tone chromatic clusters during Phase 3 & 4 of each cycle. Assigned exclusively to Strings and Harp.
- **Ascent Rule:** Every new additive cell shifts the active pitch cluster upward by `+1` or `+2` semitones.

## 3. EXECUTION ALGORITHM (4 MACRO-CYCLES)

Execute **Cycles 1 through 4** sequentially. Each cycle follows the 3-stage state machine below (`LOOP` -> `COMPRESS` -> `INTERRUPT`), with Cycle 4 overriding the `INTERRUPT` with `TERMINATE`.

### STAGE 1: THE ADDITIVE LOOP (Group A + Group B)
1. **Rhythmic Grouping:** Output bars using alternating patterns of `[2+2+3]` (`7/8`) and `[2+2+2+3]` (`9/8`).
2. **Accent Rule:** Place a `sfz` accent on the **first eighth note of every sub-group** (beats 1, 3, 5 in `7/8`; beats 1, 3, 5, 7 in `9/8`). Double every accented eighth note with Xylophone and Bartók pizzicato.
3. **Hocketing Rule:** Alternate non-accented eighth notes between Woodwinds and Pizzicato Strings every 2 pulses to prevent player fatigue.
4. **Shepard-Tone Reset (Group B):**
   - Run 4 overlapping octave voices in bowed Strings and Horns ascending continuously in whole-tone/chromatic steps.
   - **Ceiling Rule:** When any voice reaches the top 15% of its instrument's written range, apply a linear diminuendo from `mf` to `pppp` (*al niente*) over 2 bars, then mute.
   - **Floor Rule:** Simultaneously enter a new voice in the bottom 15% of the low strings/bassoons at `pppp`, applying a linear crescendo to `mf` over 2 bars.

### STAGE 2: EXPONENTIAL COMPRESSION
Progressively reduce bar lengths by stripping `2`-pulse sub-groups every 2 to 4 bars in the following exact order:
1. `9/8` `[2+2+2+3]`
2. `7/8` `[2+2+3]`
3. `5/8` `[2+3]`
4. `4/8` `[2+2]`
5. `3/8` `[3]`
6. `2/8` `[2]`
7. `1/8` `[1]` (Accent every single eighth note; hold this state for 12 eighth-note pulses).
- **Registral Expansion Rule:** During steps 4–7, move Group A and Group B outward toward extreme high (`C6–C8`) and extreme low (`C1–C3`) registers. Leave `C3–C5` completely empty.
- **Dynamic Scaling:** Scale dynamics linearly from `mp` (Step 1) to `ffff` (Step 7).

### STAGE 3: INTERRUPT (BELL RESET) — *Execute in Cycles 1, 2, and 3 only*
1. **Hard Cut:** Immediately silence Group A and Group B on beat 1 after the 12th pulse of `[1]`.
2. **Fire Group C:** Attack a dense polychord (combining `{C#, F#, G#}` and `{C, E, G, B}`) in Trombones, Tuba, Tubular Bells, and Tam-tam at `ff`, marked *laissez vibrer*.
3. **Time Dilation:** Insert a `4/4` bar with a fermata lasting 6 seconds. Let Group C decay naturally to `mp` before starting the next Cycle.

---

## 4. CYCLE PROGRESSION PARAMETERS
- **Cycle 1:** Start at `pp`, mid-register (`C3–C5`). Stage 1 lasts 16 bars; Stage 2 lasts 14 bars. Execute Stage 3.
- **Cycle 2:** Start at `mp`, wider register (`G2–G5`). Stage 1 lasts 12 bars; Stage 2 lasts 12 bars. Execute Stage 3.
- **Cycle 3:** Start at `mf`, extreme register split (`C2–F2` and `D6–A6`). Stage 1 lasts 8 bars; Stage 2 lasts 10 bars. Execute Stage 3.
- **Cycle 4 (Final Ascent):** Start at `f`. Stage 1 lasts 6 bars; Stage 2 lasts 10 bars. **OVERRIDE STAGE 3:** Do not cut to Group C. Sustain the `1/8` `[1]` state at `fffff` across all orchestral sections (including Group C) at maximum registral extremes (`C1` and `C8`) for 16 eighth-note pulses, followed by a hard, dry cutoff (`secco`) with zero resonance.
```
