\version "2.24.4"

\header {
  title = "Hard Toccata"
  subtitle = "Short Toccata for Solo Pipe Organ (after Gerald Barry)"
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
      \tempo "Fierce, mechanical (full pelt)" 4 = 152
      c''8\ff->^"Full Organ (8' 4' 2' + Mixt. + Reeds) — sempre ff" b''8 g''8 c''8 fis''8 c''8-> b''8 g''8 |
      c''8 fis''8 c''8-> b''8 g''8 c''8 fis''8 c''8-> |
      cis''8 a''8 d''8 gis''8 d''8-> cis''8 a''8 d''8 |
      gis''8 d''8-> cis''8 a''8 d''8 gis''8 d''8-> cis''8 |
      c''8 f''8 b''8 f''8-> e''8 c''8 f''8 b''8 |
      f''8-> e''8 c''8 f''8 b''8 f''8-> e''8 c''8 |
      c''8 fis''8 c''8-> b''8 g''8 c''8 fis''8 c''8-> |
      fis''8 d''8 g''8 cis''8 g''8-> fis''8 d''8 g''8 |
      gis''8 d''8-> cis''8 a''8 d''8 gis''8 d''8-> cis''8 |
      g''8 c''8 fis''8 c''8-> b''8 g''8 c''8 fis''8 |
      c''16-> d''16 e''16 fis''16 g''16-> b''16 g''16 fis''16 e''16-> d''16 c''16 b''16 fis''16-> g''16 a''16 b''16 |
      d''16-> e''16 fis''16 gis''16 a''16-> cis''16 a''16 gis''16 fis''16-> e''16 d''16 cis''16 gis''16-> a''16 b''16 cis''16 |
      g''16-> a''16 b''16 cis''16 d''16-> fis''16 d''16 cis''16 b''16-> a''16 g''16 fis''16 cis''16-> d''16 e''16 fis''16 |
      c''8-> c''8-> c''8-> c''8-> r2 |
      \tempo "Stiff, deadpan" 4 = 112
      <c'' e'' g''>4\f^"Gt. Principals 8' 4' 2' (non legato)"-- <b' d'' g''>4-- <c'' e'' g''>4-- <a' c'' f''>4-- |
      <a' d'' f''>4-- <b' d'' g''>4-- <c'' e'' g''>2\ff-> |
      <a' c'' e''>4-- <b' d'' f''>4-- <c'' e'' a''>4-- <b' e'' gis''>4-- |
      <a' c'' e''>4-- <b' d'' g''>4-- <a' c'' e''>2\ff-> |
      <c'' e'' g''>8 <d'' f'' a''>8 <e'' g'' b''>4-- <d'' f'' g''>4-- <c'' e'' g''>4\ff-> |
      <b' d'' f'' g''>4-- <c'' e'' g''>4-- <b' d'' g''>4-- <c'' e'' g''>4-> |
      <c'' e'' g''>4\ff-> <b' d'' g''>4-> <c'' e'' g''>4-> <b' d'' g''>4-> |
      <c'' e'' g''>4-> <b' d'' g''>4-> <c'' e'' g''>4-> <b' d'' g''>4-> |
      <c'' e'' g''>4-> <b' d'' g''>4-> <c'' e'' g''>4-> <b' d'' g''>4-> |
      <c'' e'' g''>4-> <b' d'' g''>4-> <c'' e'' g''>4-> <b' d'' g''>4-> |
      <d'' f'' a''>4-> <b' d'' g''>4-> <c'' e'' g''>4-> <b' d'' g''>4-> |
      <c'' e'' g''>4-> <b' d'' g''>4-> <c'' e'' g''>4-> r4 |
      \tempo "Fierce, relentless" 4 = 152
      c''4\ff^"Gt. + Pos. + Sw. (bright, fierce)"-> g''8 b''8 fis''8 c''8 e''4-> |
      a''8 d''8 fis''8 b''8 g''4-> c''4 |
      d''4-> a''8 cis''8 gis''8 d''8 fis''4-> |
      b''8 e''8 gis''8 cis''8 a''4-> d''4 |
      f''4-> c''8 e''8 b''8 f''8 a''4-> |
      d''8 g''8 b''8 e''8 c''4-> f''4 |
      g''4-> d''8 fis''8 cis''8 g''8 b''4-> |
      e''8 a''8 cis''8 fis''8 d''4-> g''4 |
      c''4-> g''8 b''8 fis''8 c''8 e''4-> |
      a''8 d''8 fis''8 b''8 g''4-> c''4 |
      bes''4-> f''8 a''8 e''8 bes''8 d''4-> |
      g''8 c''8 e''8 a''8 f''4-> bes''4 |
      c''4-> g''8 b''8 fis''8 c''8 e''4-> |
      a''8 d''8 fis''8 b''8 g''4-> c''4 |
      c''8-> fis''8 g''8 c''8 b''8-> g''8 fis''8 d''8 |
      c''4-> c''4-> c''4-> r4 |
      \tempo "Manic, brittle" 4 = 152
      r1^"Power cut" |
      e'''8\ff->^"Pos. 4' + 2' + Cymbel (shrill)" f'''8-. c'''8-. d'''8-> es'''8-. b''8-. e'''8-> f'''8-. |
      e'''16-. f'''16-. e'''16-. f'''16-. c'''8-. d'''8-. es'''16-. d'''16-. b''8-. c'''8-. e'''16-. f'''16-. |
      e'''8-> f'''8-. e'''8-. f'''8-> c'''8-. d'''8-. dis'''8-> b''8-. |
      e'''16-. f'''16-. e'''16-. f'''16-. c'''8-. d'''8-. es'''16-. d'''16-. b''8-. c'''8-. e'''16-. f'''16-. |
      e'''8-> f'''8-. c'''8-. d'''8-> dis'''8-. b''8-. e'''8-> f'''8-. |
      f'''8-> c'''8-. d'''8-. dis'''8-> b''8-. e'''8-. f'''8-> e'''8-. |
      c'''8-> d'''8-. dis'''8-. b''8-> e'''8-. f'''8-. e'''8-> f'''8-. |
      d'''8-> dis'''8-. b''8-. e'''8-> f'''8-. e'''8-. f'''8-> c'''8-. |
      dis'''8-> b''8-. e'''8-. f'''8-> e'''8-. f'''8-. c'''8-> d'''8-. |
      \tempo "Full pelt, brutal" 4 = 164
      <c'' e'' g''>4\fff->^"Tutti — Full Organ (all couplers)" <b' d'' g''>4-> <c'' e'' g''>4-> <d'' f'' a''>4-> |
      <b' d'' g''>4-> <c'' e'' g''>4-> <a' c'' e''>4-> <b' d'' g''>4-> |
      c''8-> b''8 g''8 c''8 fis''8 c''8-> b''8 g''8 |
      c''8 fis''8 c''8-> d''8 e''8 fis''8 g''8 b''8-> |
      <c'' e'' a''>4-> <b' e'' gis''>4-> <c'' e'' g''>4-> <b' d'' g''>4-> |
      <c'' e'' g''>4-> <d'' f'' a''>4-> <b' d'' g''>4-> <c'' e'' g''>4-> |
      d''8-> cis''8 a''8 d''8 gis''8-> d''8 cis''8 a''8 |
      d''8-> gis''8 d''8 e''8 fis''8-> gis''8 a''8 cis''8 |
      c''8-> d''8 e''8 fis''8 g''8-> a''8 b''8 g''8 |
      c''8-> d''8 e''8 fis''8 g''8-> a''8 b''8 g''8 |
      d''8-> e''8 fis''8 gis''8 a''8-> b''8 cis''8 a''8 |
      d''8-> e''8 fis''8 gis''8 a''8-> b''8 cis''8 a''8 |
      f''16-> g''16 a''16 b''16 c''16-> d''16 e''16 c''16 f''16-> g''16 a''16 b''16 c''16-> d''16 e''16 c''16 |
      f''16-> g''16 a''16 b''16 c''16-> d''16 e''16 c''16 f''16-> g''16 a''16 b''16 c''16-> d''16 e''16 c''16 |
      g''16-> a''16 b''16 cis''16 d''16-> e''16 fis''16 d''16 g''16-> a''16 b''16 cis''16 d''16-> e''16 fis''16 d''16 |
      <c'' e'' g'' c'''>4-> <c'' fis'' a'' c'''>4-> <c'' e'' g'' c'''>4-> <c'' fis'' a'' c'''>4-> |
      <c'' e'' g'' c'''>4-> <c'' fis'' a'' c'''>4-> <c'' e'' g'' c'''>4-> <c'' fis'' a'' c'''>4-> |
      c''8-> r8 c''8-> r8 c''4-> r4 | \bar "||"
    }
    \new Staff {
      \clef bass
      \time 4/4
      c'8\ff-> b8 g'8 c'8 fis'8 c'8-> b8 g'8 |
      c'8 fis'8 c'8-> b8 g'8 c'8 fis'8 c'8-> |
      cis'8 a8 d'8 gis8 d'8-> cis'8 a8 d'8 |
      gis8 d'8-> cis'8 a8 d'8 gis8 d'8-> cis'8 |
      c'8 f'8 b8 f'8-> e'8 c'8 f'8 b8 |
      f'8-> e'8 c'8 f'8 b8 f'8-> e'8 c'8 |
      c'8 fis'8 c'8-> b8 g'8 c'8 fis'8 c'8-> |
      fis'8 d'8 g'8 cis'8 g'8-> fis'8 d'8 g'8 |
      gis8 d'8-> cis'8 a8 d'8 gis8 d'8-> cis'8 |
      g'8 c'8 fis'8 c'8-> b8 g'8 c'8 fis'8 |
      c'16-> d'16 e'16 fis'16 g'16-> b16 g'16 fis'16 e'16-> d'16 c'16 b16 fis'16-> g'16 a16 b16 |
      d'16-> e'16 fis'16 gis16 a16-> cis'16 a16 gis16 fis'16-> e'16 d'16 cis'16 gis16-> a16 b16 cis'16 |
      g'16-> a16 b16 cis'16 d'16-> fis'16 d'16 cis'16 b16-> a16 g'16 fis'16 cis'16-> d'16 e'16 fis'16 |
      c'8-> c'8-> c'8-> c'8-> r2 |
      <c g c'>4\f <b, f b>4 <c g c'>4 <a, f>4 |
      <d f c'>4 <b, g b>4 <c g c'>2 |
      <a, e a>4 <b, f b>4 <c e a>4 <b, e gis>4 |
      <a, e a>4 <b, f g>4 <a, e a>2 |
      <c g c'>8 <d a d'>8 <e b e'>4 <d g b>4 <c g c'>4 |
      <b, g b>4 <c g c'>4 <b, g b>4 <c g c'>4 |
      <c g c'>4 <b, f b>4 <c g c'>4 <b, f b>4 |
      <c g c'>4 <b, f b>4 <c g c'>4 <b, f b>4 |
      <c g c'>4 <b, f b>4 <c g c'>4 <b, f b>4 |
      <c g c'>4 <b, f b>4 <c g c'>4 <b, f b>4 |
      <d a d'>4 <b, f b>4 <c g c'>4 <b, g b>4 |
      <c g c'>4-> <b, g b>4-> <c g c'>4-> r4 |
      r4 c4\ff-> g8 b8 fis8 c8 |
      e4-> a8 d8 fis8 b8 g4-> |
      c4 d4-> a8 cis8 gis8 d8 |
      fis4-> b8 e8 gis8 cis8 a4-> |
      d4 f4-> c8 e8 b8 f8 |
      a4-> d8 g8 b8 e8 c4-> |
      f4 g4-> d8 fis8 cis8 g8 |
      b4-> e8 a8 cis8 fis8 d4-> |
      g4 c4-> g8 b8 fis8 c8 |
      e4-> a8 d8 fis8 b8 g4-> |
      c4 bes4-> f8 a8 e8 bes8 |
      d4-> g8 c8 e8 a8 f4-> |
      ais4 c4-> g8 b8 fis8 c8 |
      e4-> a8 d8 fis8 b8 g4-> |
      c4 c'8-> fis'8 g'8 c'8 b8-> g8 |
      c'4-> c'4-> c'4-> r4 |
      r1 |
      r1 |
      r1 |
      r1 |
      r1 |
      r8 <c e g>8\ff-> r8 <d fis a>8-> r8 <c e g>8-> <d fis a>4-> |
      r8 <d fis a>8-> r8 <cis g b>8-> r8 <d fis a>8-> <cis g b>4-> |
      r8 <cis g b>8-> r8 <d gis b>8-> r8 <cis g b>8-> <d gis b>4-> |
      r8 <d gis b>8-> r8 <c e g>8-> r8 <d gis b>8-> <c e g>4-> |
      r8 <c e g>8-> r8 <d fis a>8-> r8 <c e g>8-> <d fis a>4-> |
      <c g c'>4\fff-> <b, f b>4 <c g c'>4 <d a d'>4 |
      <b, g b>4 <c g c'>4 <a, e a>4 <b, g b>4 |
      c'8-> b8 g'8 c'8 fis'8 c'8-> b8 g'8 |
      c'8 fis'8 c'8-> d'8 e'8 fis'8 g'8 b8-> |
      <c e a>4 <b, e gis>4 <c g c'>4 <b, f b>4 |
      <c g c'>4 <d a d'>4 <b, g b>4 <c g c'>4 |
      d'8-> cis'8 a8 d'8 gis8-> d'8 cis'8 a8 |
      d'8-> gis8 d'8 e'8 fis'8-> gis8 a8 cis'8 |
      c'8-> d'8 e'8 fis'8 g'8-> a8 b8 g'8 |
      c'8-> d'8 e'8 fis'8 g'8-> a8 b8 g'8 |
      d'8-> e'8 fis'8 gis8 a8-> b8 cis'8 a8 |
      d'8-> e'8 fis'8 gis8 a8-> b8 cis'8 a8 |
      f'16-> g'16 a16 b16 c'16-> d'16 e'16 c'16 f'16-> g'16 a16 b16 c'16-> d'16 e'16 c'16 |
      f'16-> g'16 a16 b16 c'16-> d'16 e'16 c'16 f'16-> g'16 a16 b16 c'16-> d'16 e'16 c'16 |
      g'16-> a16 b16 cis'16 d'16-> e'16 fis'16 d'16 g'16-> a16 b16 cis'16 d'16-> e'16 fis'16 d'16 |
      <c e g c'>4-> <c fis a c'>4-> <c e g c'>4-> <c fis a c'>4-> |
      <c e g c'>4-> <c fis a c'>4-> <c e g c'>4-> <c fis a c'>4-> |
      c'8-> r8 c'8-> r8 c'4-> r4 | \bar "||"
    }
  >>
  \new Staff \with {
    instrumentName = "Pedal"
    shortInstrumentName = "Ped."
    midiInstrument = "church organ"
  } {
  \clef bass
  \time 4/4
  c,8\ff->^"Ped. 16' 8' 4' + Reeds" b,8 g,8 c,8 fis,8 c,8-> b,8 g,8 |
  c,8 fis,8 c,8-> b,8 g,8 c,8 fis,8 c,8-> |
  cis,8 a,8 d,8 gis,8 d,8-> cis,8 a,8 d,8 |
  gis,8 d,8-> cis,8 a,8 d,8 gis,8 d,8-> cis,8 |
  c,8 f,8 b,8 f,8-> e,8 c,8 f,8 b,8 |
  f,8-> e,8 c,8 f,8 b,8 f,8-> e,8 c,8 |
  c,8 fis,8 c,8-> b,8 g,8 c,8 fis,8 c,8-> |
  fis,8 d,8 g,8 cis,8 g,8-> fis,8 d,8 g,8 |
  gis,8 d,8-> cis,8 a,8 d,8 gis,8 d,8-> cis,8 |
  g,8 c,8 fis,8 c,8-> b,8 g,8 c,8 fis,8 |
  c,16-> d,16 e,16 fis,16 g,16-> b,16 g,16 fis,16 e,16-> d,16 c,16 b,16 fis,16-> g,16 a,16 b,16 |
  d,16-> e,16 fis,16 gis,16 a,16-> cis,16 a,16 gis,16 fis,16-> e,16 d,16 cis,16 gis,16-> a,16 b,16 cis,16 |
  g,16-> a,16 b,16 cis,16 d,16-> fis,16 d,16 cis,16 b,16-> a,16 g,16 fis,16 cis,16-> d,16 e,16 fis,16 |
  c,8-> c,8-> c,8-> c,8-> r2 |
  c4\f b,4 c4 a,4 |
  f,4 g,4 fis,2 |
  a,4 b,4 c4 e,4 |
  a,4 g,4 bes,2 |
  c8 d8 e4 g,4 cis,4 |
  g,4 c4 g,4 fis,4 |
  fis,4 g,4 fis,4 g,4 |
  fis,4 g,4 fis,4 g,4 |
  fis,4 g,4 fis,4 g,4 |
  fis,4 g,4 fis,4 g,4 |
  d,4 g,4 des,4 bes,4 |
  fis,4-> g,4-> c,4-> r4 |
  r2 c,4\ff-> g,8 b,8 |
  fis,8 c,8 e,4-> a,8 d,8 fis,8 b,8 |
  g,4-> c,4 d,4-> a,8 cis,8 |
  gis,8 d,8 fis,4-> b,8 e,8 gis,8 cis,8 |
  a,4-> d,4 f,4-> c,8 e,8 |
  b,8 f,8 a,4-> d,8 g,8 b,8 e,8 |
  c,4-> f,4 g,4-> d,8 fis,8 |
  cis,8 g,8 b,4-> e,8 a,8 cis,8 fis,8 |
  d,4-> g,4 c,4-> g,8 b,8 |
  fis,8 c,8 e,4-> a,8 d,8 fis,8 b,8 |
  g,4-> c,4 bes,4-> f,8 a,8 |
  e,8 bes,8 d,4-> g,8 c,8 e,8 a,8 |
  f,4-> ais,4 c,4-> g,8 b,8 |
  fis,8 c,8 e,4-> a,8 d,8 fis,8 b,8 |
  g,4-> c,4 c,8-> fis,8 g,8 c,8 |
  c,4-> c,4-> c,4-> r4 |
  r1 |
  c,4\ff-> ges,4-> g,4-> c,4-> |
  ges,4-> c,4-> g,4-> c,4-> |
  g,4-> c,4-> g,4-> c,4-> |
  c,4-> ges,4-> g,4-> c,4-> |
  c,4-> fis,4-> g,4-> cis,4-> |
  c,4-> fis,4-> g,4-> cis,4-> |
  c,4-> fis,4-> g,4-> cis,4-> |
  c,4-> fis,4-> g,4-> cis,4-> |
  c,4-> fis,4-> g,4-> cis,4-> |
  c4\fff-> g,4 fis,4 d,4 |
  g,4 des,4 bes,4 g,4 |
  c,8-> b,8 g,8 c,8 fis,8 c,8-> b,8 g,8 |
  c,8 fis,8 c,8-> d,8 e,8 fis,8 g,8 b,8-> |
  a,4 e,4 fis,4 g,4 |
  des,4 bes,4 g,4 ges,4 |
  d,8-> cis,8 a,8 d,8 gis,8-> d,8 cis,8 a,8 |
  d,8-> gis,8 d,8 e,8 fis,8-> gis,8 a,8 cis,8 |
  c,8-> d,8 e,8 fis,8 g,8-> a,8 b,8 g,8 |
  c,8-> d,8 e,8 fis,8 g,8-> a,8 b,8 g,8 |
  d,8-> e,8 fis,8 gis,8 a,8-> b,8 cis,8 a,8 |
  d,8-> e,8 fis,8 gis,8 a,8-> b,8 cis,8 a,8 |
  f,16-> g,16 a,16 b,16 c,16-> d,16 e,16 c,16 f,16-> g,16 a,16 b,16 c,16-> d,16 e,16 c,16 |
  f,16-> g,16 a,16 b,16 c,16-> d,16 e,16 c,16 f,16-> g,16 a,16 b,16 c,16-> d,16 e,16 c,16 |
  g,16-> a,16 b,16 cis,16 d,16-> e,16 fis,16 d,16 g,16-> a,16 b,16 cis,16 d,16-> e,16 fis,16 d,16 |
  g,4-> c,4-> g,4-> c,4-> |
  g,4-> c,4-> g,4-> c,4-> |
  c,8-> r8 c,8-> r8 c,4-> r4 | \bar "||"
  }
  >>
  \layout {
}
  \midi { }
}
