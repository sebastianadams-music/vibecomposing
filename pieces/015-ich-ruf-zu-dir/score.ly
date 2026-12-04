\version "2.24.4"

\header {
  title = "Ich ruf zu dir (Pointillistic Refractions)"
  subtitle = "Ethereal Pointillistic Arrangement after J. S. Bach (BWV 177.5 / 639) for Crash Ensemble"
  instrument = "Flute, Clarinet in Bb, Electric Guitar, Percussion, Piano, Strings"
  composer = "Sebastian Adams (2026-12-04, gemini-2.5-pro)"
  copyright = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
  tagline = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
}

\score {
  <<
  \new StaffGroup <<
    \new Staff \with {
    instrumentName = "Flute"
    shortInstrumentName = "Fl."
    midiInstrument = "flute"
  } {
  \clef treble
  \time 4/4
  \key f \minor
  \tempo "Lontano, sospeso" 4 = 64
  r1 |
  r2 c'''4.\ppp\flageolet^"whistle tone" r8 |
  r2. r8 f''8\pp^"aeolian (50% air)"~ |
  f''8 r2 r8 c'''4\ppp |
  r4 as''4\flageolet^"whistle tone" r4 as'8:32\pp^"flz." r8 |
  r2 f'8^"bisbigliando" r4. |
  r4. bes'8-.^"key click + pitch" r8 bes''4\ppp^"bisbigliando" r8 |
  c''4.\pp r2 r8 |
  r1 |
  as'4 r2. |
  r8 des'''4\ppp r2 r8 |
  r8 c'''4\flageolet^"whistle tone" r4. c'''4^"bisbigliando" |
  as'4.\p^"aeolian (50% air)" r4. as'8^"bisbigliando" r8 |
  r1 |
  r2 r8 bes''4\ppp\flageolet^"whistle tone" r8 |
  r4 c'''4^"bisbigliando" r2 |
  es''8.\p r2. r16 |
  as'4.-.^"key click + pitch" r4. c''8.^"bisbigliando" r16 |
  r8 des'''4\pp\flageolet^"whistle tone" r2 r8 |
  r8 c'''4^"aeolian (50% air)" r4. es'''4\flageolet^"whistle tone" |
  r4 f'''4\flageolet es''8\mp^"bisbigliando" r4. |
  c''8.\flageolet^"whistle tone" r4 r16 as'8.-.^"key click + pitch" r4 r16 |
  r4 des''8.^"aeolian (50% air)" r4 r16 bes''4\pp |
  r4 as''4^"bisbigliando" r4 c'''4^"aeolian (50% air)" |
  r8 c'''4^"bisbigliando" r4 c'''4\flageolet^"whistle tone" r8 |
  r4 bes''4\flageolet r4 g'8.\mp-.^"key click + pitch" r16 |
  r8 g''4\pp\flageolet^"whistle tone" r2 r8 |
  r8 f''4^"aeolian (50% air)" r2 r8 |
  as'4.\p r4. g''4\ppp\flageolet^"whistle tone" |
  r8 f''4^"bisbigliando" r2 r8 |
  r4 es''4 r8 es''4^"aeolian (50% air)" r8 |
  r8 as''4^"bisbigliando" r4 as''4\flageolet^"whistle tone" r8 |
  r4 bes''4^"bisbigliando" bes'4\pp^"aeolian (50% air)" r4 |
  r4 c'''4\ppp^"bisbigliando" r4 des'''4^"aeolian (50% air)" |
  r4 c'''4^"bisbigliando" r4 bes''4\flageolet^"whistle tone" |
  r1 |
  r4 as''4^"aeolian (50% air)" r4 g''4\flageolet^"whistle tone" |
  r4 f''4^"bisbigliando" r2 |
  \tempo "Morendo, evanescente" 4 = 52
  r1 |
  r1 |
  f'''2\flageolet^"whistle tone" r2 |
  r1 |
  r2 r8 c'''4.\flageolet |
  r2 f'''2^"aeolian (50% air)" | \bar "||"
  }
    \new Staff \with {
    instrumentName = "Clarinet in Bb"
    shortInstrumentName = "Cl."
    midiInstrument = "clarinet"
  } {
  \clef treble
  \time 4/4
  \key f \minor
  r2. r8 f'8\pp^"air tone"~ |
  f'8 r2. r8 |
  r1 |
  r2 r8 g''4\ppp r8 |
  r4 f''4^"bisbigliando" des''4 e''4^"air tone" |
  r4 c''4^"bisbigliando" r4 e'8\pp-.^"soft slap tongue" r8 |
  c'8.^"subtone" r16 f''4\ppp^"bisbigliando" r8 as8\pp-.^"key click" g'8-. r8 |
  r8 e''4\ppp^"air tone" r8 f'4.\pp^"bisbigliando" r8 |
  r4 es''4\ppp^"air tone" as8.\pp^"bisbigliando" r16 es''4\ppp^"subtone" |
  f'4.\pp^"bisbigliando" r4. es''4\ppp |
  r2 f''4^"subtone" g'4^"bisbigliando" |
  f'4\pp as'4\ppp^"subtone" r8 g''4 r8 |
  r4 f''4^"air tone" des''4 e''4^"subtone" |
  c'2\pp-.^"key click" r4 e'8^"bisbigliando" r8 |
  r4 f''4\ppp^"air tone" r2 |
  r8 e''4^"subtone" r4. f''4^"air tone" |
  r4 es''4^"subtone" as8.\pp-.^"key click" r16 es''4\ppp^"bisbigliando" |
  f'4\pp-.^"key click" r2 es''4^"air tone" |
  bes8^"bisbigliando" r4. f''4 e'8 r8 |
  r4 f''4^"air tone" r8 as'4^"subtone" r8 |
  r8 f''4^"bisbigliando" r4 g''4^"air tone" r8 |
  g'4\p^"subtone" c''4\pp^"bisbigliando" r8 as''4 r8 |
  r4 bes'8\p-.^"key click" r8 es'8-. g''4\pp^"air tone" r8 |
  es'4.\p-.^"key click" r8 as4-. r4 |
  r8 g'4\pp^"air tone" r8 as'8\p^"bisbigliando" f'4\pp^"air tone" r8 |
  r2 r8 f''4^"bisbigliando" r8 |
  f'4^"subtone" r4 bes'4^"bisbigliando" as8.^"subtone" r16 |
  r4 f''4^"bisbigliando" r2 |
  f'4.-.^"soft slap tongue" r8 bes4.^"subtone" r8 |
  es''4\ppp^"air tone" c''4^"subtone" d'4.\pp-.^"key click" r8 |
  r8 bes'4\ppp^"subtone" r8 bes4\pp-.^"soft slap tongue" r4 |
  r4 es''4\ppp^"subtone" f8.\pp^"bisbigliando" r16 es'8^"air tone" r8 |
  r2 f'8.-.^"soft slap tongue" r4 r16 |
  r4 f''4\ppp^"subtone" r8 f''4^"air tone" r8 |
  f'8.\pp^"subtone" r16 g'4\ppp^"air tone" r2 |
  f'8\pp^"bisbigliando" c''4\ppp^"air tone" r4 f''4^"subtone" r8 |
  r4 f''4^"air tone" e'4.\pp-.^"key click" r8 |
  r4 c''4\ppp^"subtone" r2 |
  r2 r8 f'4.\pp |
  r1 |
  r1 |
  r1 |
  r1 |
  r1 | \bar "||"
  }
    \new Staff \with {
    instrumentName = "Electric Guitar"
    shortInstrumentName = "E. Gtr."
    midiInstrument = "electric guitar (clean)"
  } {
  \clef treble
  \time 4/4
  \key f \minor
  r1 |
  g''2\pp^"vol. swell" r2 |
  r1 |
  c''4.\flageolet^"nat. harm." r2 r8 |
  as'4.^"e-bow" r8 e'4 r4 |
  as'8 r2 r8 g'8.\flageolet^"nat. harm." r16 |
  r2 bes'4.\flageolet r8 |
  r1 |
  r1 |
  r2. c''8.\flageolet r16 |
  des'8^"e-bow" r2 r8 e'8^"vol. swell" r8 |
  r2 c''4\p\flageolet^"nat. harm." r4 |
  r2 e'4\pp\flageolet r4 |
  as'8\p\flageolet r8 e'8.\pp\flageolet r16 f'8\p^"e-bow" r4. |
  r1 |
  r2 c''8.^"vol. swell" r4 r16 |
  es'4\pp-.^"behind bridge" des''8\p\flageolet^"nat. harm." r2 r8 |
  r1 |
  r4 f'4\pp^"e-bow" r2 |
  c''4.\mp-.^"behind bridge" r2 ges'8\p^"vol. swell" |
  r2. des''8.\mp r16 |
  r2 as'4.\p^"e-bow" r8 |
  c''8.\mp r2. r16 |
  r1 |
  c''4.\flageolet^"nat. harm." r2 r8 |
  bes'4^"vol. swell" r2. |
  g'2\p^"e-bow" r8 e''4\pp r8 |
  r1 |
  r2 g'4\p es'4\pp-.^"sul pont. chime" |
  r1 |
  r1 |
  r1 |
  r2. es'8.^"e-bow" r16 |
  r2 des''4. r8 |
  r2 bes'4 r4 |
  r4 g'8. r2 r16 |
  f'4 r2. |
  f'4.^"vol. swell" r2 r8 |
  r4 f''2 r4 |
  r1 |
  r1 |
  r8 c'''4.\ppp\flageolet^"nat. harm." r2 |
  r1 |
  r1 | \bar "||"
  }
    \new Staff \with {
    instrumentName = "Percussion"
    shortInstrumentName = "Perc."
    midiInstrument = "vibraphone"
  } {
  \clef treble
  \time 4/4
  \key f \minor
  r4 c''4.\pp\flageolet^"harm. node" r4. |
  r1 |
  r2 r8 as''4.\flageolet^"bowed crotale" |
  r2 g'4.\flageolet^"harm. node" r8 |
  r1 |
  r1 |
  r2. r8 f8^"bowed vib." |
  e'4.^"soft yarn (l.v.)" r4. f4\ppp |
  bes4.\pp\flageolet^"harm. node" r8 c''8.^"bowed vib." r4 r16 |
  r1 |
  bes8.\flageolet^"harm. node" r2. r16 |
  r1 |
  c'8.\flageolet r2. r16 |
  f'8.^"bowed vib." r4 r16 f'8. r4 r16 |
  f'4.\flageolet^"harm. node" r8 bes8^"bowed vib." r4 f8\flageolet^"harm. node" |
  r2. f4\ppp^"bowed vib." |
  r2 c''8.\p^"soft yarn (l.v.)" r4 r16 |
  r2 bes'8.^"bowed vib." r4 r16 |
  des'8.\pp r2. r16 |
  r2 es''4\mp^"soft yarn (l.v.)" r4 |
  r4 des'8.\p^"bowed vib." r2 r16 |
  c'2 r4 bes'8.\mp\flageolet^"harm. node" r16 |
  as'8.\p^"bowed vib." r4 r16 bes'4.\mp r8 |
  r8 as4\pp\flageolet^"harm. node" r4. f'8.\p\flageolet r16 |
  r4 bes'8^"bowed vib." r4. g'8 r8 |
  r1 |
  r4 bes4\pp r2 |
  f'2\p r2 |
  r4 d'4\ppp r2 |
  f'2\p\flageolet^"harm. node" r2 |
  r2 es'4.\pp^"soft yarn (l.v.)" r8 |
  es'4^"bowed vib." ges8^"soft yarn (l.v.)" r8 as'4.\flageolet^"harm. node" r8 |
  r2 bes4.^"bowed vib." r8 |
  f'4 r2. |
  c''4 e'8. r4 r16 g'8.\flageolet^"harm. node" r16 |
  r4 e'8.\flageolet r4 r16 g'8.^"soft yarn (l.v.)" r16 |
  r2. bes8.\flageolet^"harm. node" r16 |
  r4 f4\ppp\flageolet r2 |
  r1 |
  a''2\pp^"bowed vib." r2 |
  r1 |
  r2 r8 f'''4.\ppp\flageolet^"bowed crotale"~ |
  f'''8 r2. r8 |
  r4. c'''2^"soft yarn (l.v.)" r8 | \bar "||"
  }
    \new PianoStaff \with {
    instrumentName = "Piano"
    shortInstrumentName = "Pno."
    midiInstrument = "acoustic grand"
  } <<
    \new Staff {
      \clef treble
      \time 4/4
      \key f \minor
      r1 |
      r1 |
      r4. es''4\pp^"una corda, bell-like" r4. |
      r1 |
      r2 g'8.^"silently depress" r4 r16 |
      f'8.\flageolet^"harm. (touch node)" r4 r16 f'8.^"una corda, bell-like" r4 r16 |
      r1 |
      r2. des''8.-.^"palm muted" r16 |
      r4 des''8.-. r16 es'4\flageolet^"harm. (touch node)" r4 |
      r2 bes'8^"una corda, bell-like" r4. |
      r4 f'4 r2 |
      c''4.\p r2 r8 |
      f'4\pp\flageolet^"harm. (touch node)" r2. |
      r1 |
      as'4.\p^"silently depress" r8 bes'4.\flageolet^"harm. (touch node)" r8 |
      e'4.\pp^"silently depress" r4. des''8.\p-.^"palm muted" r16 |
      r2. bes'8\flageolet^"harm. (touch node)" r8 |
      r1 |
      r1 |
      f'4.^"silently depress" r4. as'8\flageolet^"harm. (touch node)" r8 |
      f''4.\mp^"una corda, bell-like" r8 g'4.\p^"silently depress" r8 |
      r1 |
      r1 |
      as'4.\mp\flageolet^"harm. (touch node)" r2 r8 |
      g'8\p\flageolet r2. r8 |
      r4 e'8.\flageolet r16 as'8\mp^"una corda, bell-like" r4. |
      r1 |
      f'4.\pp\flageolet^"harm. (touch node)" r2 r8 |
      r1 |
      r4 d'8\flageolet r2 r8 |
      es'4\flageolet r2. |
      r2 des'8\flageolet r4. |
      bes'4^"una corda, bell-like" des'8 r2 r8 |
      r2 f'4.-.^"palm muted" r8 |
      r1 |
      r1 |
      r2 g'4.^"una corda, bell-like" r8 |
      r1 |
      r1 |
      r1 |
      r2. f''4\ppp\flageolet^"harm. (touch node)"~ |
      f''8 r2. r8 |
      r1 |
      r8 f''2\flageolet r4. | \bar "||"
    }
    \new Staff {
      \clef bass
      \time 4/4
      \key f \minor
      r1 |
      r4. c4\pp\flageolet^"harm. (touch node)" r4. |
      r1 |
      r2 e4.^"una corda, bell-like" r8 |
      r1 |
      f8 r2. r8 |
      r2 bes8-.^"palm muted" r4. |
      c4.-.^"pizz. inside" r8 as4.^"una corda, bell-like" r8 |
      g,4^"silently depress" r2 ges8.\flageolet^"harm. (touch node)" r16 |
      r8 f'4\ppp^"una corda, bell-like" r8 g8.\pp-.^"pizz. inside" r16 c8^"silently depress" r8 |
      r4 as8.-.^"pizz. inside" r2 r16 |
      f,4.\p-. r8 c'4\pp^"silently depress" e'4\ppp |
      f2\p r4. bes8\pp-.^"palm muted" |
      r4 g8\p^"una corda, bell-like" r2 r8 |
      r4 es8.^"silently depress" r4 r16 g8\pp-.^"palm muted" r8 |
      c4.\p\flageolet^"harm. (touch node)" r4 as4\ppp^"silently depress" r8 |
      g,4.\p-.^"palm muted" r4. ges8.\pp\flageolet^"harm. (touch node)" r16 |
      des8\p\flageolet f'4\ppp\flageolet r8 g8.\pp-.^"palm muted" r16 c8\p^"silently depress" r8 |
      r1 |
      f,4.\flageolet^"harm. (touch node)" r4. c'4\pp^"una corda, bell-like" |
      as8\p-.^"pizz. inside" r4. c'8-.^"palm muted" r4. |
      r2 f4\flageolet^"harm. (touch node)" r4 |
      r4 f'8.-.^"palm muted" r16 es4.-.^"pizz. inside" r8 |
      c'4-. r2. |
      e4.-. r8 f4.-. r8 |
      des4-. c'8.\flageolet^"harm. (touch node)" r4 r16 des'4\pp\flageolet |
      c'8.-.^"palm muted" r2. r16 |
      des2\p-.^"pizz. inside" r2 |
      bes4.\pp\flageolet^"harm. (touch node)" r2 r8 |
      as,4.\p-.^"palm muted" r4. as8.\pp\flageolet^"harm. (touch node)" r16 |
      r4 g'4\ppp^"una corda, bell-like" g4.\pp r8 |
      c4.^"silently depress" r4. c8.^"una corda, bell-like" r16 |
      des'8-.^"palm muted" r8 as,8.-.^"pizz. inside" r2 r16 |
      r4 f4\ppp^"silently depress" bes,4.\pp\flageolet^"harm. (touch node)" r8 |
      r2 f8\flageolet r8 e8.-.^"pizz. inside" r16 |
      r2. des'8\flageolet^"harm. (touch node)" r8 |
      c'4.\flageolet r2 r8 |
      r8 a4\ppp^"una corda, bell-like" r2 r8 |
      r1 |
      r4. f,4\pp^"silently depress" r4. |
      r1 |
      r1 |
      r1 |
      r1 | \bar "||"
    }
  >>
    \new Staff \with {
    instrumentName = "Violin"
    shortInstrumentName = "Vln."
    midiInstrument = "violin"
  } {
  \clef treble
  \time 4/4
  \key f \minor
  r2 as''4.\ppp^"sul tasto, flaut." r8 |
  r1 |
  r1 |
  r2 c''4.\pp r8 |
  r2. r8 bes'8:32^"sul pont. trem." |
  r4 g'8.^"sul tasto, flaut." r2 r16 |
  as'4:32^"sul pont. trem." r2. |
  r4 c'''4\ppp^"sul tasto, flaut." c''8\pp\flageolet^"nat. harm." r4. |
  es''8.-.^"pizz." r2 r16 bes'8^"sul tasto, flaut." r8 |
  r4 as''4:32\ppp^"sul pont. trem." r2 |
  des''2\p^"sul tasto, flaut." r2 |
  r1 |
  r8 as''4\ppp r8 g'8.\p-.^"pizz." r8. bes'8:32^"sul pont. trem." |
  r4 g'8.\flageolet^"nat. harm." r4 r16 g'8.-.^"pizz." r16 |
  r4. bes'8^"sul tasto, flaut." r2 |
  c''4:32^"sul pont. trem." r2. |
  r1 |
  r4 as''4\ppp\flageolet^"nat. harm." r2 |
  des''2\p^"sul tasto, flaut." r2 |
  r1 |
  r1 |
  r4 bes'8:32\mp^"sul pont. trem." r2 r8 |
  r1 |
  r2 c''4.\flageolet^"nat. harm." r8 |
  r2 c''4.\flageolet r8 |
  r1 |
  r1 |
  r1 |
  r8 as''4\ppp^"sul tasto, flaut." r2 r8 |
  r1 |
  r1 |
  as'4.\pp\flageolet^"nat. harm." r2 r8 |
  r2. bes''4\ppp^"sul tasto, flaut." |
  c''4.\pp r2 r8 |
  r1 |
  as'8.-.^"col legno batt." r4 r16 f'8^"sul tasto, flaut." r4. |
  as'4. r2 r8 |
  r1 |
  r1 |
  r2 r8 c'''4.\ppp |
  r1 |
  r1 |
  r1 |
  r4 a''2\flageolet^"nat. harm." r4 | \bar "||"
  }
    \new Staff \with {
    instrumentName = "Viola"
    shortInstrumentName = "Vla."
    midiInstrument = "viola"
  } {
  \clef alto
  \time 4/4
  \key f \minor
  r1 |
  r2. r8 es'8\pp^"sul tasto, flaut."~ |
  es'4 r2. |
  r8 as'4\ppp^"col legno tratto" r8 c'4\pp-.^"pizz." r4 |
  f'4^"sul tasto, flaut." des'4.:32^"sul pont. trem." r4 bes8^"sul tasto, flaut." |
  r4 e'8 r2 r8 |
  f'2:32^"sul pont. trem." r4 g8^"sul tasto, flaut." r8 |
  r4 g'4:32\ppp^"sul pont. trem." r4 f''4^"col legno tratto" |
  es'4\pp-.^"pizz." r2. |
  r4 f''4\ppp^"col legno tratto" es'4.\pp-.^"pizz." r8 |
  r2 g4.^"sul tasto, flaut." r8 |
  r4 f''4\ppp^"col legno tratto" g'4.\pp-.^"pizz." r8 |
  r2. c'8:32^"sul pont. trem." r8 |
  r8 c''4\ppp^"col legno tratto" r2 r8 |
  c'8.\pp^"sul tasto, flaut." r4. r16 as8 g'8 r8 |
  g4 r4 f'4:32^"sul pont. trem." r4 |
  bes4.:32 r8 es'4:32 r4 |
  r4 f''4\ppp^"sul tasto, flaut." es'4:32\pp^"sul pont. trem." a8.-.^"pizz." r16 |
  r4 as8.\flageolet^"nat. harm." r8. g'4\flageolet r8 |
  as4\p^"sul tasto, flaut." r4 es'8.^"col legno tratto" r4 r16 |
  f'4.^"sul tasto, flaut." r4. bes8:32^"sul pont. trem." r8 |
  r4 g'4\pp\flageolet^"nat. harm." r4 des'8\p-.^"pizz." r8 |
  r2 g'4.:32^"sul pont. trem." r8 |
  r8 es''4\pp^"sul tasto, flaut." r8 es'8\p-.^"pizz." r8 as'4\pp^"col legno tratto" |
  g4.:32\p^"sul pont. trem." r2 r8 |
  f'8.^"col legno tratto" r4 r16 f'4.^"sul tasto, flaut." r8 |
  r4 f''4\pp e'4.:32^"sul pont. trem." r8 |
  as4.:32 r2 r8 |
  r4 f''4:32\ppp r8 bes'4:32 r8 |
  c'4:32\pp r8 c'8^"col legno tratto" r8 d''4:32\ppp^"sul pont. trem." r8 |
  bes4.:32\pp r4. bes'4\ppp^"sul tasto, flaut." |
  as8.\pp r2. r16 |
  f'8.^"col legno tratto" r4. r16 bes'4\ppp\flageolet^"nat. harm." r8 |
  a4.\pp-.^"pizz." r4. as8.^"col legno tratto" r16 |
  r2 f'8.^"sul tasto, flaut." r4 r16 |
  c'2:32^"sul pont. trem." f'4.:32 r8 |
  c'4.-.^"pizz." r4 e''4:32\ppp^"sul pont. trem." r8 |
  c'4:32\pp r2. |
  a4.\flageolet^"nat. harm." r2 r8 |
  r1 |
  r1 |
  r1 |
  r8 a'4.\ppp^"sul tasto, flaut." r2 |
  r1 | \bar "||"
  }
    \new Staff \with {
    instrumentName = "Cello"
    shortInstrumentName = "Vc."
    midiInstrument = "cello"
  } {
  \clef bass
  \time 4/4
  \key f \minor
  r1 |
  r1 |
  f4.\pp^"sul tasto, flaut." r2 r8 |
  r2. c'4:32\ppp^"sul pont. trem." |
  c'8.\pp-.^"col legno batt." r16 f'4\ppp\flageolet^"nat. harm." r4 c'8\pp-.^"col legno batt." r8 |
  c'2-. as8.^"sul tasto, flaut." r4 r16 |
  f8-.^"col legno batt." r8 c'8.\flageolet^"nat. harm." r16 des4.-.^"pizz." r8 |
  g4^"sul tasto, flaut." r4. as'4\ppp r8 |
  r8 bes4:32^"sul pont. trem." r8 as,4.\pp^"sul tasto, flaut." r8 |
  f4. r8 des8\flageolet^"nat. harm." r8 a8.^"sul tasto, flaut." r16 |
  r8 bes4:32\ppp^"sul pont. trem." r2 r8 |
  as4.\pp^"sul tasto, flaut." r4. c'4\ppp\flageolet^"nat. harm." |
  r4 des'4\pp^"sul tasto, flaut." r2 |
  r2. g8.\p\flageolet^"nat. harm." r16 |
  r4 c'8.\pp-.^"pizz." r16 des4.\p-. r8 |
  r4 g'4\ppp\flageolet^"nat. harm." as4.\pp^"sul tasto, flaut." r8 |
  r8 bes4\ppp\flageolet^"nat. harm." r4 as4\flageolet r8 |
  f4.\pp^"sul tasto, flaut." r8 des8\p\flageolet^"nat. harm." r4. |
  bes,2-.^"pizz." g4.\pp\flageolet^"nat. harm." r8 |
  r4 as'4:32^"sul pont. trem." as4.\p^"sul tasto, flaut." r8 |
  des4.-.^"col legno batt." r4. es'4\pp^"sul tasto, flaut." |
  e4.\p-.^"col legno batt." r2 r8 |
  es'8\flageolet^"nat. harm." r8 des8-.^"col legno batt." r4. des'8-. r8 |
  r4 c'4\pp\flageolet^"nat. harm." as4.:32\p^"sul pont. trem." r8 |
  r2 f8.^"sul tasto, flaut." r4 r16 |
  bes8.-.^"pizz." r4 r16 des'4^"sul tasto, flaut." bes,8-.^"pizz." r8 |
  r8 c'4\pp\flageolet^"nat. harm." r2 r8 |
  r4 as'4\flageolet r2 |
  r8 bes4:32\ppp^"sul pont. trem." r8 es4\p-.^"col legno batt." r4 |
  r2 bes8:32\pp^"sul pont. trem." bes4\ppp^"sul tasto, flaut." r8 |
  g4\pp es4:32\ppp^"sul pont. trem." es8\pp^"sul tasto, flaut." g'4:32\ppp^"sul pont. trem." r8 |
  r2. as8.\pp-.^"pizz." r16 |
  r4 f'8.\flageolet^"nat. harm." r16 ges,4-.^"pizz." r4 |
  r8 a'4\ppp\flageolet^"nat. harm." r8 bes8\pp\flageolet r4. |
  g4-.^"col legno batt." c'4:32\ppp^"sul pont. trem." d8.\pp-.^"pizz." r16 c'8^"sul tasto, flaut." r8 |
  r4 g8-.^"col legno batt." r4. bes8.-. r16 |
  r4 c'4\ppp^"sul tasto, flaut." r4 c'4 |
  a4.:32\pp^"sul pont. trem." r4 c4.^"sul tasto, flaut." |
  r1 |
  r1 |
  r1 |
  r1 |
  r1 |
  r1 | \bar "||"
  }
    \new Staff \with {
    instrumentName = "Double Bass"
    shortInstrumentName = "Cb."
    midiInstrument = "contrabass"
  } {
  \clef bass
  \time 4/4
  \key f \minor
  f,2\ppp^"sul tasto (senza vib.)" r2 |
  r1 |
  r1 |
  r2 r8 e4^"col legno tratto" r8 |
  f4.\pp r2 r8 |
  r4 g8.^"sul tasto (senza vib.)" r4 r16 g8. r16 |
  r4 es8^"col legno tratto" r4 des4\ppp\flageolet^"harm." r8 |
  r8 c'4\flageolet r8 f,4\pp-.^"pizz. (l.v.)" r4 |
  r4 g4\ppp^"sul tasto (senza vib.)" r4 as4^"col legno tratto" |
  des8\pp-.^"pizz. (l.v.)" r8 es8.\flageolet^"harm." r2 r16 |
  bes,2\p^"sul tasto (senza vib.)" r2 |
  r8 f4\ppp\flageolet^"harm." r8 e4.\p^"arco flaut." r8 |
  r4 f4\ppp\flageolet^"harm." r2 |
  f8\p-.^"pizz. (l.v.)" r4. as8.\flageolet^"harm." r4 r16 |
  f8^"col legno tratto" r2 r8 des4\ppp |
  r4 c'4 f,4\p-.^"pizz. (l.v.)" r4 |
  r4 g4\ppp^"arco flaut." as,4.\p\flageolet^"harm." r8 |
  r4 es8.^"col legno tratto" r2 r16 |
  r8 bes4\pp r2 r8 |
  r8 f4 r8 c4\p-.^"pizz. (l.v.)" r4 |
  r8 des4\pp\flageolet^"harm." r8 es4.\p^"sul tasto (senza vib.)" r8 |
  r8 e4\pp^"arco flaut." r4. f4 |
  es8.\p^"sul tasto (senza vib.)" r4. r16 es4\pp r8 |
  as,4.\p-.^"pizz. (l.v.)" r4 as4\pp^"sul tasto (senza vib.)" r8 |
  r4 e4^"arco flaut." r4 es8.\p\flageolet^"harm." r16 |
  r4 des4\pp^"col legno tratto" c8.\p^"sul tasto (senza vib.)" r4 r16 |
  c2^"col legno tratto" r2 |
  r4 des4\pp^"sul tasto (senza vib.)" r2 |
  d4.\p^"col legno tratto" r4. es4\ppp\flageolet^"harm." |
  r8 as4\flageolet r8 bes,4.\p-.^"pizz. (l.v.)" r8 |
  es,4.\pp-. r4. des8.\flageolet^"harm." r16 |
  r4 c'4\ppp^"arco flaut." des8.\pp-.^"pizz. (l.v.)" r4 r16 |
  bes,8.^"sul tasto (senza vib.)" r2 r16 ges4\ppp^"col legno tratto" |
  f,4\pp r4. bes4\ppp^"arco flaut." r8 |
  c4.\pp^"sul tasto (senza vib.)" r2 r8 |
  f8^"arco flaut." r4. as8.-.^"pizz. (l.v.)" r4 r16 |
  r8 c'4\ppp\flageolet^"harm." r8 c4\pp\flageolet r4 |
  f,4-.^"pizz. (l.v.)" r2. |
  r1 |
  r1 |
  r4. f,4\flageolet^"harm." r4. |
  r1 |
  r1 |
  f,4\ppp^"col legno tratto" r2. | \bar "||"
  }
  >>
  >>
  \layout {
}
  \midi { }
}
