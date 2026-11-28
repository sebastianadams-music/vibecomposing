# Prompt — Harmonic Drift

```text
. Using the system prompt vibecomposing/MASTER_PROMPT.md create a piece lasting 3 minutes for flute, clarinet in Bb, oboe and bassoon. The tempo should be crotchet = 120 and most of the material should be semiquavers.
2. Each instrument will follow the same "tonal trajectory" which is based on a list of notes with one note for every rhythmic position in the piece. 
3. The instruments play "motifs", where the first note of each instrument's motif is drawn from the current note in the tonal trajectory. 
4. The tonal trajectory should be following a sinusoidal pattern which is gradually slowing down throughout the piece. The "sine wave" goes over an diminished 12th and is truncated to the nearest semitone at each rhythmic position.  
5. Resulting motifs should be transposed up or down by an octave(s) so that they are in a suitable range for the instrument.
6. Instruments cycle through a series of motif sources in strict consecutive order: (a) ascending runs up the harmonic series of the current note, beginning on harmonics through 3rd - 9th of the note from the "tonal trajectory" also running in consecutive order; (b) descending microtonal chromatic staccato hits comprising of semiquavers, dotted semiquavers and quavers (c) short legato lamenting sighs (d) notes jumping up and down the octave several times before doing a descending harmonic series run beginning on harmonics through 3rd - 9th of the note from the "tonal trajectory" also running in consecutive order;
7. Dynamics can be randomised or deterministic at your discretion but they should only ever change on motif beginnings (crescendi and diminurndi should also be used within motifs if used)
8. The number of notes in each phrase should be determined by (its numeric position in the "tonal trajectory"  modulo 9) + 3; each instrument should be offset by one semiquaver at the very beginning of the piece as a way of seeding different sequences among the instruments. 
9. A rest should be added at the end of each motif with a duration of (its numeric position in the "tonal trajectory"  modulo 5) - 1. Rests of length 0 or less should be ignored (i.e. the instrument immediately plays another motif)
```
