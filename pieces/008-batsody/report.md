# AI Report — *BATSODY!*

## Artistic Concept & Homage
*BATSODY!* is a full-colour pop-art graphic score for an unspecified solo performer (voice or any acoustic instrument), directly inspired by Cathy Berberian's 1966 *Stripsody* and reimagined through the visual, sonic, and camp theatrical palette of the 1966 *Batman* television series starring Adam West.

Rather than inserting an external raster image, every comic panel is rendered directly inside LilyPond 2.24 (`score.ly`) using native vector markup primitives (`\polygon`, `\path`, `\draw-circle`, `\with-color`, `\rotate`, and `\sans \bold`), producing crisp scalable graphics in both the printable PDF and the web scrolling SVG.

## Performance Guide (Any Solo Performer)
- **Pitch Space (3-Line *Stripsody* Staff)**: Each panel sits across three subtle horizontal guide lines representing **HIGH**, **MID**, and **LOW** relative register within your voice or instrument's range—interpret exact contours freely and idiomatically.
- **Time & Pacing (`40` Panels = `2:40`)**: Each comic-strip panel lasts **4 seconds** (`4 = 60` BPM, marked with `0:00`–`2:36` timestamps in the top-right corner). Read continuously left-to-right at a steady pulse.
- **1966 *Batman* Color-to-Timbre Key**:
  - **Bat-Yellow (`#FFD60A`)**: Brassy, bright, heroic fanfare or metallic ring.
  - **Pow-Red (`#E63946`)**: Percussive, explosive attack (`sfz`, tongue-slap, key-click, col legno, or vocal plosive).
  - **Gotham Cobalt / Midnight Navy**: Smooth, dark, veiled, or stealthy *sotto voce* tone.
  - **Riddler Acid-Green**: Airy, nasal, *flautando*, whistle-tone, or quizzical inflection.
  - **Joker Shock-Magenta**: Wild, theatrical vibrato, multiphonics, or maniacal *glissandi*.
  - **Catwoman Purple / Atomic Orange**: Purring *frullato* / growl or roaring distortion/overblowing.
- **Sample Acoustic Realization**: The accompanying FluidSynth MP3 (`alto sax`) demonstrates one concrete solo interpretation aligned frame-by-frame with the scrolling graphic panels.

## Form (6 Comic Scenes, 40 Panels)
1. **Panels 1–5 — Opening Fanfare**: Title emblem & Color-Timbre Key, `NA-NA-NA-NA!` stepped surf-spy chevrons, `BAT-MAN!` starburst, `SPIN-WHOOSH!` vortex, and `RING-A-LING!` Bat-phone sonar.
2. **Panels 6–10 — Batpoles & Batmobile**: `WHOOSH-SLIDE!` drop, `KLICK-KLAK-BUZZ!` Bat-computer dots, `IGNITION...`, `VRRROOOM!`, and `SCREEECH!` skid halt.
3. **Panels 11–18 — Gotham Noir & Rogues' Gallery**: Tip-toe stealth, Riddler `? ? ?`, Penguin `QUACK-HONK!`, Catwoman `PRRRR-MEOW~`, Joker `HA-HA-HAAA!`, `PSST... SNAP!`, `CREEEAK...`, and `TRAP-DOOR! GASP!`.
4. **Panels 19–28 — The 1966 Pop-Art Fistfight**: `BAM!`, `POW!`, split `BIFF! / SOCK!`, `ZLONK!`, `THWACK! + BOING!`, `CRUNCH!`, `SPLAT!`, `ZAP! TZZZ!`, `WHAM! / KRAKK!`, and `KA-POWWW!!`.
5. **Panels 29–34 — Cliffhanger Deathtrap**: `"SAME BAT-TIME..."` suspense bar, `TICK... TOCK...`, `ZZZZ-SAW!`, `GLUG-GLUG`, `AIEEEE!`, and `BEEP-BEEP-BEEP!`.
6. **Panels 35–40 — Escape & Grand Bat-Spin Finale**: Batarang `SHING! ZING!`, `PFFFT-SMOKE!`, `WHOOSH-UP!`, fanfare reprise, `BAT-MAN!!`, and `HOLY FINALE! PING!`.
