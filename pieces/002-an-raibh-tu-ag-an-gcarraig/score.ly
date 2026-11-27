\version "2.24.4"

\header {
  title = "An Raibh Tú ag an gCarraig?"
  subtitle = "Traditional Irish Air — Arrangement for Solo Piano after Bartók"
  instrument = "Solo Piano"
  composer = "Sebastian Adams (2026-11-27, gemini-2.5-pro)"
  copyright = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
  tagline = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
}

right = {
  \clef treble
  \time 3/4
  \tempo "Lento, rubato" 4 = 58
  %% Austere Prelude (mm. 1-4)
  R2. | % m.1
  r4 <a' e''>2\pp | % m.2
  r4 <b' f''>2( | % m.3
  <b' e''>4)\ppp r8 e''8(^\markup { \italic "semplice" } d'' b') | % m.4

  %% Strophe I — E Dorian (mm. 5-27)
  b'4.(\pp b'8 d'' e'') | % m.5
  e''2( e''8 fis'') | % m.6
  g''4 g''2 | % m.7
  fis''8( e'' fis''4.) e''8 | % m.8
  d''8( b' a' b'4.~) | % m.9
  b'2( e''8 fis'') | % m.10
  g''4 g''2 | % m.11
  fis''8( e'' fis''4 fis'') | % m.12
  e''8( d'' b' e'' e''4~) | % m.13
  e''4( d''8 e'' \acciaccatura { g''8 } fis''8. e''16) | % m.14
  e''2. | % m.15
  g''8.(\p fis''16 e''8 d'' b'4~) | % m.16
  b'4.( a'8 b' c'') | % m.17
  d''4. b'4. | % m.18
  g''8.( fis''16 e''8 d'' b'4) | % m.19
  a'8( fis'16 e' d'2~) | % m.20
  d'4.( d'8 e' fis') | % m.21
  g'8( g'4.) e''8( d'') | % m.22
  b'8( g' fis'4 fis'~) | % m.23
  fis'4( b'8 a' fis' g') | % m.24
  e'8( e'4.) d'8( e') | % m.25
  fis'8.( e'16 e'2~) | % m.26
  e'4\pp r8 e''8( d'' b') | % m.27

  %% Strophe II — Poco piu mosso, pesante (mm. 28-50)
  \tempo "Poco più mosso, pesante" 4 = 64
  <fis' b'>4.(\mp b'8 d'' e'') | % m.28
  <a' e''>2( e''8 fis'') | % m.29
  <c'' g''>4\mf <bes' g''>2 | % m.30
  <a' fis''>8( e'' <b' fis''>4.) e''8 | % m.31
  d''8( b' <e' a'> <fis' b'>4.~) | % m.32
  <fis' b'>2( e''8 fis'') | % m.33
  <b' g''>4\f <c'' g''>2 | % m.34
  <a' fis''>8( e'' <c'' fis''>4 <b' fis''>) | % m.35
  e''8( d'' b' <b' e''> <a' e''>4~) | % m.36
  <a' e''>4(\mf d''8 e'' \acciaccatura { g''8 } fis''8. e''16) | % m.37
  <b' e''>2.\p | % m.38
  g''8.( fis''16 e''8 d'' b'4~) | % m.39
  b'4.( a'8 b' c'') | % m.40
  <fis' d''>4. <e' b'>4. | % m.41
  g''8.( fis''16 e''8 d'' b'4) | % m.42
  <e' a'>8( fis'16 e' d'2~) | % m.43
  d'4.( d'8 e' fis') | % m.44
  <d' g'>8( <c' g'>4.) e''8( d'') | % m.45
  b'8( g' <cis' fis'>4 <c' fis'>~) | % m.46
  <c' fis'>4( b'8 a' fis' g') | % m.47
  <b e'>8( <a e'>4.) d'8( e') | % m.48
  fis'8.( e'16 <b e'>2~) | % m.49
  <b e'>2.\pp | % m.50

  %% Strophe III & Open-Question Non-Ending (mm. 51-68)
  \tempo "Molto lento, lontano" 4 = 52
  r4 r8 e''8(\pp d'' b') | % m.51
  b'4.( b'8 d'' e'') | % m.52
  e''2( e''8 fis'') | % m.53
  g''4 g''2 | % m.54
  fis''8( e'' fis''4.) e''8 | % m.55
  d''8( b' a' b'4.) | % m.56
  R2. | % m.57
  r4 r8 e''8(\pp fis''4) | % m.58
  g''4 <c'' g''>2 | % m.59
  fis''8( e'' fis''2) | % m.60
  e''8( d'' b'4) r4 | % m.61
  r4 d''8( e'' fis''8. e''16) | % m.62
  e''2 r4 | % m.63
  R2. | % m.64
  r4 b''4.(\ppp a''8) | % m.65
  g''8( fis'' e''4) r4 | % m.66
  r4 r8 e''8(\ppp d'' b') | % m.67
  e''8(^\markup { \italic "quasi domanda" } fis''4.)\fermata r4 \bar "||" | % m.68
}

left = {
  \clef bass
  \time 3/4
  %% Austere Prelude (mm. 1-4)
  <e, b,>2.\pp\sustainOn | % m.1
  <a,, e,>2. | % m.2
  <e, b,>2. | % m.3
  <e, b,>2\ppp\sustainOff r4 | % m.4

  %% Strophe I (mm. 5-27)
  <e, b,>2.\pp\sustainOn | % m.5
  <b,, fis,>2. | % m.6
  <c, g,>2.\sustainOff | % m.7
  <d, a,>2. | % m.8
  <g, d>4 <e, b,>2 | % m.9
  R2. | % m.10
  <a, d g>2. | % m.11
  <b, e a>2. | % m.12
  <e, a, d>2. | % m.13
  <b,, fis,>2 r4 | % m.14
  <e, b,>2. | % m.15
  <c, g,>2. | % m.16
  R2. | % m.17
  <g, d>4 <fis, cis>2 | % m.18
  <e, b,>2. | % m.19
  <d, a,>2. | % m.20
  <a,, e,>2. | % m.21
  <c, g,>2. | % m.22
  <d, g, c>2. | % m.23
  <b,, fis,>2. | % m.24
  <e, a, d>2. | % m.25
  <e, b,>2.\pp\sustainOn | % m.26
  <e, b,>2\sustainOff r4 | % m.27

  %% Strophe II (mm. 28-50)
  <e, b,>4 <f, c>2\sustainOn | % m.28
  <b,, fis, b,>2. | % m.29
  <c, g, d>2. | % m.30
  <d, a, e>2.\sustainOff | % m.31
  <g, d>4 <e, b, f>2 | % m.32
  <b,, e, a,>2 r4 | % m.33
  <a, d g>4 <bes, es as>2 | % m.34
  <d, a, e>2. | % m.35
  <e, a, d>2 <c, g,>4 | % m.36
  <b,, fis, c>2. | % m.37
  <e, b,>2.\p | % m.38
  R2. | % m.39
  <c, g,>2. | % m.40
  <g, d>4 <fis, cis>2 | % m.41
  <e, b,>4 <d, a,>2 | % m.42
  <d, a,>2. | % m.43
  <a,, e,>4 <bes,, f,>2 | % m.44
  <c, g,>2. | % m.45
  <d, g, c>2. | % m.46
  <b,, fis,>2. | % m.47
  <e, a, d>2. | % m.48
  <e, b,>2.\pp\sustainOn | % m.49
  <e, b,>2.\sustainOff | % m.50

  %% Strophe III & Open-Question Non-Ending (mm. 51-68)
  R2. | % m.51
  <e, b,>2.\pp | % m.52
  R2. | % m.53
  <c, g,>2. | % m.54
  <d, a,>2. | % m.55
  R2. | % m.56
  R2. | % m.57
  <e, b,>2. | % m.58
  <a, d g>2. | % m.59
  R2. | % m.60
  <e, a, d>2. | % m.61
  <b,, fis,>2. | % m.62
  <e, b,>2\ppp r4 | % m.63
  <a,, e,>2. | % m.64
  R2. | % m.65
  <f, c>2.\ppp\sustainOn | % m.66
  R2. | % m.67
  <c, g,>2.\ppp\fermata\sustainOff \bar "||" | % m.68
}

\score {
  \new PianoStaff \with {
    instrumentName = "Piano"
    shortInstrumentName = "Pno."
    midiInstrument = "acoustic grand"
  } <<
    \new Staff = "right" \right
    \new Staff = "left" \left
  >>
  \layout { }
  \midi { }
}
