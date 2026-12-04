\version "2.24.4"

\header {
  title = "2026.13 (Hollow Toccata)"
  subtitle = "Short Toccata for Solo Pipe Organ (after Sebastian Adams)"
  instrument = "Solo Pipe Organ"
  composer = "Sebastian Adams (2026-12-04, gemini-2.5-pro)"
  copyright = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
  tagline = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
}

\score {
  <<
  \new PianoStaff \with {
    instrumentName = "Manuals"
    shortInstrumentName = "Man."
    midiInstrument = "church organ"
  } <<
    \new Staff {
      \clef treble
      \time 4/4
      \tempo "Mechanisch, resonant" 4 = 116
      <d' a'>4\ff->^"Gt. 8' 4' 2' + Mixt." r16 e''16 gis''16 r16 r16 cis''16 d''16 r16 gis''16 r16 r16 cis''16 |
      e''16 d''16 a'16 r16 cis''16 r16 r16 d''16 a'16 r16 r16 b'16 e''16 d''16 a'16 r16 |
      fis''8-> e''16 r16 ais'16 r16 r16 b'16 e''8 r16 cis''16 fis'16 b'16 e''16 r16 |
      b'16\f fis''16 dis''16 e''16 cis''16 ais'16 b'16 fis''16 r8 cis'''16\pp-.^"Sw. 2'" e'''16-. f'''16-. r8. |
      d''8-> a'16 r16 g'16 r16 r16 fis'16 a''8 r16 cis''16 d''16 fis'16 a'16 r16 |
      fis'16 r16 r16 a'16 cis''16 g'16 fis'16 r16 e''16 a'16 cis''16 r16 fis'16 r16 r16 a'16 |
      gis''8-> r16 dis''16 b'16 a'16 gis'16 r16 e''8 b'16 r16 gis'16 r16 r16 dis''16 |
      fis''16\f gis'16 dis''16 e''16 a'16 b'16 fis''16 gis'16 r8 cis'''16\pp-.^"Sw. 2'" e'''16-. f'''16-. r8. |
      a''8-> b'16 r16 g'16 r16 r16 ges'16 b'8 r16 d''16 a'16 ges'16 b'16 r16 |
      ges'16 r16 r16 b'16 d''16 g'16 ges'16 r16 c''16 b'16 d''16 r16 ges'16 r16 r16 b'16 |
      gis'16\f d''16 b'16 e''16 cis''16 a'16 gis'16 d''16 r8 f'''16\pp-.^"Sw. 2'" d'''16-. e'''16-. r8. |
      d''16\ff gis''16 e''16 b''16 a''16 cis''16 <a' d'' e''>8-> r2 |
      \tempo "Still, listening" 4 = 88
      r1^"Listening window I — let room decay" |
      <fis' g' gis' a'>2.\p\<^"Sw. Strings + Celeste" r4\! |
      <e' g' gis' a'>2\mp <f' gis' a' ais'>2 |
      <f' ges' a' bes'>2\f-- r8 f'''16\pp-.^"Sw. 2' Piccolo" r16 c'''16-. r8. |
      <e' f' fis' g'>2\mf <f' fis' g' gis'>2 |
      <g' gis' b' c''>2\f <gis' a' c'' cis''>2 |
      <fis' g' gis' a'>2\ff-> r8 f'''16\pp-.^"Sw. 2' Piccolo" r16 c'''16-. r8. |
      <gis' a' c'' cis''>2\ff <a' ais' cis'' d''>2 |
      <f' fis' g' gis'>2\ff-> r8 dis'''16\pp-.^"Sw. 2' Piccolo" r16 e'''16-. r8. |
      <e' g' as' a'>2\mf\< <ges' a' bes' b'>2\ff |
      \tempo "Driving, relentless" 4 = 116
      d''16\f^"Gt. + Sw. coupled (8' 4' 2')" e''16 gis'16 a'16 b'16 cis''16 e''16-> d''16 a'16 gis'16 cis''16 b'16 d''16-> e''16 gis'16 a'16 |
      fis''16-> e''16 b'16 ais'16 dis''16 cis''16 fis''16-> b'16 e''16 dis''16 ais'16 cis''16 fis''16-> e''16 b'16 ais'16 |
      gis'16-> cis''16 fis''16 f''16 c''16 dis''16 cis''16-> gis'16 f''16 fis''16 dis''16 c''16 gis'16-> cis''16 fis''16 f''16 |
      <d'' dis'' a''>4-> fis''16 g''16 e''16 cis''16 <dis'' gis'' a''>4-> d''16 fis''16 a''16 e''16 |
      e''16-> gis'16 b'16 fis''16 a'16 dis''16 gis'16-> e''16 fis''16 b'16 dis''16 a'16 e''16-> gis'16 b'16 fis''16 |
      ais'16-> fis''16 gis'16 cis''16 f''16 b'16 ais'16-> gis'16 fis''16 f''16 cis''16 b'16 ais'16-> fis''16 gis'16 cis''16 |
      c''16-> ais'16 gis'16 g'16 dis''16 cis''16 ais'16-> c''16 g'16 gis'16 cis''16 dis''16 c''16-> ais'16 gis'16 g'16 |
      <fis'' b'' c'''>4-> gis''16 a''16 d''16 e''16 <cis'' g'' c'''>4-> b'16 gis''16 cis''16 d''16 |
      cis''16-> ais'16 dis''16 e''16 b'16 fis''16 ais'16-> cis''16 e''16 dis''16 fis''16 b'16 cis''16-> ais'16 dis''16 e''16 |
      c''16-> dis''16 fis''16 f''16 gis'16 cis''16 c''16-> fis''16 dis''16 gis'16 f''16 cis''16 c''16-> dis''16 fis''16 f''16 |
      cis''16-> g'16 e''16 a'16 fis''16 d''16 g'16-> cis''16 a'16 e''16 d''16 fis''16 cis''16-> g'16 e''16 a'16 |
      <e'' a'' ais''>4-> b'16 fis''16 e''16 gis''16 <dis'' a'' d'''>4-> a''16 b'16 dis''16 e''16 |
      b'16-> cis''16 f''16 fis''16 gis'16 ais'16 cis''16-> b'16 fis''16 f''16 ais'16 gis'16 b'16-> cis''16 f''16 fis''16 |
      dis''16-> cis''16 gis'16 g'16 c''16 ais'16 dis''16-> gis'16 cis''16 c''16 g'16 ais'16 dis''16-> cis''16 gis'16 g'16 |
      \tempo "Furioso, meccanico" 4 = 128
      <gis' a' d'' e''>4\fff->^"Full Organ (Tutti, 16' 8' 4' 2' + Mixt. + Reeds)" <b' c'' f'' g''>4-> <gis' a' d'' e''>8-. <b' c'' f'' g''>8-. <gis' a' d'' e''>4-> |
      r16 dis''16 ais'16 r16 d''16 r16 r16 ais'16 dis''16 r16 r16 c''16 r16 dis''16 ais'16 r16 |
      <b' dis'' e'' fis''>4-> <a' d'' fis'' g''>4-> <b' dis'' e'' fis''>8-. <a' d'' fis'' g''>8-. <b' dis'' e'' fis''>4-> |
      c''16 r16 r16 f''16 r16 b'16 c''16 r16 r16 d''16 f''16 r16 c''16 r16 r16 f''16 |
      <gis' cis'' dis'' f''>4-> <gis' b' e'' fis''>4-> <gis' cis'' dis'' f''>8-. <gis' b' e'' fis''>8-. <gis' cis'' dis'' f''>4-> |
      fis''16 r16 r16 a''16 r16 g''16 fis''16 r16 r16 cis''16 a''16 r16 fis''16 r16 r16 a''16 |
      <d'' dis'' f'' g''>4-> <gis' ais' f'' fis''>4-> <d'' dis'' f'' g''>8-. <gis' ais' f'' fis''>8-. <d'' dis'' f'' g''>4-> |
      r16 gis''16 dis''16 r16 a''16 r16 r16 dis''16 gis''16 r16 r16 b'16 r16 gis''16 dis''16 r16 |
      <d'' e'' gis'' a''>2\fff-> <f'' a'' cis''' f'''>2-> |
      <f'' a'' cis''' f'''>2.-> r4 |
      \tempo "Hollow, fragile" 4 = 68
      r1^"Listening window II — listen to decay" |
      r4\pp^"Sw. 8' Flute + 2' Piccolo (box closed)" cis'''16-. r8. r2 |
      r2 <d' a'>2-- |
      r4. d'''16-. r16 r2 |
      r2. f'''16-. r8. |
      <gis' cis''>2-- r2 |
      r4 cis'''16-. r16 r4 d'''16-. r16 r4 |
      <d' a'>2.-- r4 |
      r2 r8 cis'''16-. r16 r4 |
      <a' d'' e''>1\pp^"morendo" | \bar "||"
    }
    \new Staff {
      \clef bass
      \time 4/4
      <d a>4\ff-> d'16 r16 r16 a16 b16 r16 r16 e'16 r16 a16 b16 r16 |
      r16 r16 r16 gis16 r16 b16 e16 r16 r16 gis16 cis'16 r16 r16 r16 r16 gis16 |
      fis8 r16 dis'16 r16 cis'16 fis16 r16 e8 ais16 r16 r16 r16 r16 dis'16 |
      b16\f fis16 dis16 e16 cis'16 ais16 b16 fis16 <a, e>4\mf-- r4 |
      d8 r16 e16 r16 cis'16 d'16 r16 a8 g16 r16 r16 r16 r16 e16 |
      r16 d'16 e16 r16 r16 r16 r16 d'16 r16 r16 r16 g16 r16 d'16 e16 r16 |
      gis8 e16 r16 r16 r16 r16 fis16 e8 r16 a16 r16 fis16 e16 r16 |
      fis16\f gis16 dis16 e16 a16 b16 fis16 gis16 <a, e>4\mf-- r4 |
      a8 r16 c'16 r16 d'16 a16 r16 b8 g16 r16 r16 r16 r16 c'16 |
      r16 a16 c'16 r16 r16 r16 r16 a16 r16 r16 r16 g16 r16 a16 c'16 r16 |
      gis16\f d'16 b16 e16 cis'16 a16 gis16 d'16 <a, e>4\mf-- r4 |
      d16\ff gis16 e16 b16 a16 cis16 <a, d a>8-> r2 |
      r1 |
      <d dis fis g>2.\p\< r4\! |
      <dis e g gis>2\mp <d dis fis g>2 |
      <f ges a bes>2\f-- r2 |
      <c cis e f>2\mf <b, c dis e>2 |
      <fis g gis b>2\f <f fis g ais>2 |
      <d dis fis g>2\ff-> r2 |
      <g gis a c'>2\ff <fis g gis b>2 |
      <cis d f fis>2\ff-> r2 |
      <es e g as>2\mf\< <f ges a bes>2\ff |
      <d gis a>8.\f-> r8 <cis gis b>8.-> r8 <d gis a>4-> <cis gis b>8-. |
      <d gis a>8.-> <cis gis b>8.-> <d gis a>8-. <cis gis b>8.-> <d gis a>8.-> <cis gis b>8-. |
      <e a cis'>8.-> r8 <e a cis'>8.-> r8 <e a cis'>4-> <e a cis'>8-. |
      <d gis a>8.-> r8 <cis gis b>8.-> r8 <d gis a>4-> <cis gis b>8-. |
      <d gis a>8.-> <cis gis b>8.-> <d gis a>8-. <cis gis b>8.-> <d gis a>8.-> <cis gis b>8-. |
      <d gis a>8.-> r8 <e a cis'>8.-> r8 <d gis a>4-> <e a cis'>8-. |
      <d gis a>8.-> <cis gis b>8.-> <d gis a>8-. <cis gis b>8.-> <d gis a>8.-> <cis gis b>8-. |
      <e a cis'>8.-> r8 <cis gis b>8.-> r8 <e a cis'>4-> <cis gis b>8-. |
      <e a cis'>8.-> r8 <e a cis'>8.-> r8 <e a cis'>4-> <e a cis'>8-. |
      <d gis a>8.-> <cis gis b>8.-> <d gis a>8-. <cis gis b>8.-> <d gis a>8.-> <cis gis b>8-. |
      <d gis a>8.-> r8 <cis gis b>8.-> r8 <d gis a>4-> <cis gis b>8-. |
      <e a cis'>8.-> r8 <e a cis'>8.-> r8 <e a cis'>4-> <e a cis'>8-. |
      <d gis a>8.-> <cis gis b>8.-> <d gis a>8-. <cis gis b>8.-> <d gis a>8.-> <cis gis b>8-. |
      <e a cis'>8.-> r8 <cis gis b>8.-> r8 <e a cis'>4-> <cis gis b>8-. |
      <gis a b cis'>4\fff-> <e b c' d'>4-> <gis a b cis'>8-. <e b c' d'>8-. <gis a b cis'>4-> |
      f'16 r16 r16 a16 r16 c'16 f'16 r16 r16 d'16 a16 r16 f'16 r16 r16 a16 |
      <dis e ais cis'>4-> <e fis g cis'>4-> <dis e ais cis'>8-. <e fis g cis'>8-. <dis e ais cis'>4-> |
      r16 g16 e'16 r16 d'16 r16 r16 e'16 g16 r16 r16 b16 r16 g16 e'16 r16 |
      <dis fis gis c'>4-> <dis fis a b>4-> <dis fis gis c'>8-. <dis fis a b>8-. <dis fis gis c'>4-> |
      r16 d'16 e'16 r16 cis'16 r16 r16 e'16 d'16 r16 r16 g16 r16 d'16 e'16 r16 |
      <dis gis ais d'>4-> <f fis b cis'>4-> <dis gis ais d'>8-. <f fis b cis'>8-. <dis gis ais d'>4-> |
      fis16 r16 r16 e'16 r16 b16 fis16 r16 r16 a16 e'16 r16 fis16 r16 r16 e'16 |
      <d a cis'>2\fff-> <cis g c'>2-> |
      <c e gis>2.-> r4 |
      r1 |
      r1\pp |
      r1 |
      <gis cis'>2-- r2 |
      r1 |
      r1 |
      r2 <d a>2-- |
      r1 |
      r1 |
      <gis cis'>1\pp | \bar "||"
    }
  >>
  \new Staff \with {
    instrumentName = "Pedal"
    shortInstrumentName = "Ped."
    midiInstrument = "church organ"
  } {
  \clef bass
  \time 4/4
  <c, des,>2.\ff^"Ped. 16' Subbass, 8' Principal" r4 |
  <d, a,>2 <d, dis,>2 |
  <c, g,>2 <c, cis,>2 |
  r2 <c, des,>4\mf-- r4 |
  <c, g,>2 <c, cis,>2 |
  <d, a,>2 <d, dis,>2 |
  d,4\f-> gis,4-> cis,2 |
  r2 <c, des,>4\mf-- r4 |
  <c, g,>2 <c, cis,>2 |
  <d, a,>2 <d, dis,>2 |
  r2 <c, cis,>4\mf-- r4 |
  <c, g,>2\ff-> r2 |
  r1 |
  c,2.\p r4 |
  cis,2\mp f,2 |
  <c, des,>2\f c,2\p |
  c,2\mf f,2 |
  cis,2\f fis,2 |
  <fis, g,>2\f c,2\p |
  c,2\ff fis,2 |
  <c, cis,>2\f c,2\p |
  <c, g,>2\mf\< <des, as,>2\ff |
  c,1\f |
  fis,1 |
  b,1 |
  e,1 |
  ais,1 |
  dis,1 |
  ais,2-> dis,2-> |
  a,2-> d,2-> |
  c,2-> fis,2-> |
  b,2-> e,2-> |
  c,4-> fis,4-> b,4-> e,4-> |
  ais,4-> dis,4-> a,4-> d,4-> |
  c,4-> fis,4-> b,4-> e,4-> |
  ais,4-> dis,4-> a,4-> d,4-> |
  c,8\fff des,8 ges,8 g,8 <c, des,>4-> <c, g,>4-> |
  c,4-> des,4-> ges,4-> g,4-> |
  c,8 cis,8 fis,8 g,8 <c, cis,>4-> <c, g,>4-> |
  c,4-> cis,4-> fis,4-> g,4-> |
  c,8 cis,8 fis,8 g,8 <c, cis,>4-> <c, g,>4-> |
  c,4-> cis,4-> fis,4-> g,4-> |
  c,8 cis,8 fis,8 g,8 <c, cis,>4-> <c, g,>4-> |
  c,4-> cis,4-> fis,4-> g,4-> |
  <c, g,>2\fff-> <c, des,>2-> |
  <c, g,>2.-> r4 |
  r1 |
  c,1\pp |
  c,1 |
  c,1 |
  c,1 |
  c,2 <c, des,>4 c,4 |
  c,1 |
  c,1 |
  c,1 |
  c,1\pp | \bar "||"
  }
  >>
  \layout {
}
  \midi { }
}
