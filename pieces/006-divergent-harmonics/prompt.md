# Prompt — Divergent Harmonics

```text
Using the system prompt vibecomposing/MASTER_PROMPT.md create a piece lasting 3 minutes for flute, clarinet in Bb, oboe and bassoon. The tempo should be crotchet = 120 and most of the material should be semiquavers.
2. Each instrument will follow the same "tonal trajectory" which is based on a list of notes with one note for every rhythmic position in the piece. 
3. The instruments play "motifs", where the first note of each instrument's motif is drawn from the current note in the tonal trajectory. 
4. The tonal trajectory should be following a sinusoidal pattern which is gradually slowing down throughout the piece. The "sine wave" goes over an diminished 12th and is truncated to the nearest semitone at each rhythmic position.  
5. Resulting motifs should be transposed up or down by an octave(s) so that they are in a suitable range for the instrument.
6. Instruments cycle through a series of motif sources in strict consecutive order (a) → (b) → (c) → (d), but each instrument starts at a different point in the cycle (flute on (a), oboe on (b), clarinet on (c), bassoon on (d)), and with staggered starting harmonics (3rd, 5th, 7th, 9th) for the harmonic-series motifs: (keep your existing (a)–(d) descriptions).
7. Dynamics can be randomised or deterministic at your discretion but they should only ever change on motif beginnings (crescendi and diminurndi should also be used within motifs if used)
8. Each instrument is offset by one semiquaver at the beginning (0, 1, 2, 3). The number of notes in each phrase is determined by (pos modulo m) + 3, using a different modulus m per instrument (m = 7, 8, 9, 11 for flute, oboe, clarinet, bassoon) so instruments never permanently lock together  if they align.
9. A rest is added at the end of each motif with duration (end_pos modulo r) - 1, using a different modulus r per instrument (r = 4, 5, 6, 7). Rests of length 0 or less are ignored (the instrument immediately plays another motif).
```
