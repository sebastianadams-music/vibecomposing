### Compositional & Algorithmic Report

*Speculum Aureum* (*Palindromic Chorale in Four Timescales and Prime Silences*) was generated deterministically from `pieces/001-speculum-aureum/scripts/generate.py` using shared modules promoted into `shared/python/vibe_lib/`.

#### 1. Form, Tempo & Reconciliation of Rules 1 and 2
- **Tempo & Duration**: Set at `Andante` (`4 = 72` BPM, `4/4`) across **108 bars** (`432` quarter-note beats), yielding an exact duration of **360.0 seconds (6:00)**.
- **Palindromic Core + Golden-Ratio Macro-Form**: Each voice's underlying rhythmic proportion series is an exact palindrome (`seq == seq[::-1]`), and the pitch architecture uses the four symmetrical row forms (`P`, `I`, `R`, `RI`). Over this symmetrical core, staggered instrument windows, the `golden_density_curve` envelope, and forward prime-number silences produce a single density summit right before Bar 67 (`108 * 0.618 ≈ 66.75`), followed by a steep tail-off across Bars 68–108.

#### 2. Four Distinct Timescales & Beethoven Op. 132 Texture
Each instrument occupies a partial window of the 108-bar form at its own timescale and irrational Sturmian/Beatty generator, keeping all notes sustained (`>= 1.5` beats) with legato phrase slurs:
- **Violoncello**: Bars `1–76`, timescale `1.618`, slope `1 / φ`
- **Viola**: Bars `15–84`, timescale `1.272`, slope `√2 − 1`
- **Violin II**: Bars `31–92`, timescale `1.000`, slope `√3 − 1`
- **Violin I**: Bars `51–108`, timescale `0.786`, slope `√5 − 2`

#### 3. Non-Repeating Master Tone Row (`P / I / R / RI`)
- A single 144-note non-repeating master row `P` is derived from `fibonacci_word`, `thue_morse`, and `sturmian_sequence`.
- It opens and closes in pure **F Lydian** (`F G A B C D E`, honoring Beethoven Op. 132's *Heiliger Dankgesang*), which is inversionally self-dual around axis **D4 (`MIDI 62`)**—ensuring all four row forms (`P` in Violin I, `I` in Violin II, `R` in Viola, `RI` in Violoncello) enter in pure diatonic F Lydian before modulating through `F → C → G → D → A` Lydian with progressive interval multiplication across the interior.

#### 4. Two-Tier Prime-Number Silences & Dynamics
- On the 108-bar temporal grid, each prime bar `p` deletes the sounding note in one voice (`p_index % 4`), while every prime ending in `3` or `7` (`3, 7, 13, 17, 23, 37, 43, 47, 53, 67, 73, 83, 97, 103, 107`) deletes the sounding note in **all** active voices—creating a dramatic collective breath at Bar 67 and hushed silences before Violin I's final `ppp` F4 in Bar 108.
- Dynamics follow a smooth Op. 132 arc (`pp → p → mp → mf → f` at the Golden Ratio approach, dropping to `mp → p → pp → ppp` afterward).

#### 5. Reusable `vibe_lib` Modules Created
- `shared/python/vibe_lib/sequences.py` (Sturmian/Fibonacci/Thue-Morse sequences, palindromizer, prime sieve, golden density curve)
- `shared/python/vibe_lib/pitch.py` (P/I/R/RI row transforms, range folding, LilyPond pitch formatting)
- `shared/python/vibe_lib/rhythm.py` (exact `Fraction` barline splitting, ties, whole-bar rests, legato slurs)
- `shared/python/vibe_lib/lily.py` (added `render_staff_group` for `StaffGroup` notation)
