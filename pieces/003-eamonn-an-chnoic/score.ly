\version "2.24.4"

\header {
  title = "Éamonn an Chnoic"
  subtitle = "Traditional Irish Air — Arrangement for Solo Piano after Bartók"
  instrument = "Solo Piano"
  composer = "Sebastian Adams (2026-11-27, gemini-2.5-pro)"
  copyright = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
  tagline = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
}

right = {
  \clef treble
  \time 3/4
  \tempo "Allegretto inquieto, secco" 4 = 116
  %% Prelude: off-beat knocks (mm. 1-6)
  R2. | % m.1
  r4 <d'' g''>8-.\p r4. | % m.2
  R2. | % m.3
  r8 <cis'' g''>8-.\p r4 <c'' f''>8-. | % m.4
  R2. | % m.5
  r2 b'8(^\markup { \italic "semplice ma ritmico" } a') | % m.6

  %% Strophe I — A1 (mm. 7-14)
  g'2\p e'8( fis') | % m.7
  g'2 g'8( a') | % m.8
  b'8( g''4.) fis''4 | % m.9
  e''2 fis''8( e'') | % m.10
  d''4. b'8 a'4 | % m.11
  g'2 a'8( b') | % m.12
  c''4. b'8 a'( g') | % m.13
  e'2 b'8( a') | % m.14

  %% Strophe I — A2 (mm. 15-22)
  g'2 e'8( fis') | % m.15
  g'2 g'8( a') | % m.16
  b'8( g''4.) fis''4 | % m.17
  e''2 fis''8( e'') | % m.18
  d''4. b'8 a'4 | % m.19
  g'2 a'8( b') | % m.20
  a'2 g'4 | % m.21
  g'2 d''4 | % m.22

  %% Strophe I — B (mm. 23-30)
  e''4\mf c'' g'' | % m.23
  d''2 b'8( d'') | % m.24
  e''4 fis'' e'' | % m.25
  d''2 d''4 | % m.26
  d''4. b'8 a'4 | % m.27
  g'4 a' b' | % m.28
  c''4. b'8 a'( g') | % m.29
  e'2\p b'8( a') | % m.30

  %% Strophe I — A2' (mm. 31-38)
  g'2 e'8( fis') | % m.31
  g'2 g'8( a') | % m.32
  b'8( g''4.) fis''4 | % m.33
  e''2 fis''8( e'') | % m.34
  d''4. b'8 a'4 | % m.35
  g'2 a'8( b') | % m.36
  a'2 g'4 | % m.37
  g'2 b'8(\mf a') | % m.38

  %% Strophe II — Poco piu vivo, marcato (mm. 39-70)
  \tempo "Poco più vivo, marcato" 4 = 128
  <d' g'>2 e'8( fis') | % m.39
  <d' g'>2 <d' g'>8( a') | % m.40
  <fis' b'>8( <c'' g''>4.) <b' fis''>4 | % m.41
  <a' e''>2 <b' fis''>8( e'') | % m.42
  <g' d''>4. b'8 <e' a'>4 | % m.43
  <d' g'>2 a'8( b') | % m.44
  <g' c''>4. b'8 a'( g') | % m.45
  <b e'>2 b'8( a') | % m.46

  <d' g'>2\f e'8( fis') | % m.47
  <cis' g'>2 <d' g'>8( a') | % m.48
  <fis' b'>8( <bes' g''>4.) <a' fis''>4 | % m.49
  <g' e''>2 <a' fis''>8( e'') | % m.50
  <fis' d''>4. b'8 <e' a'>4 | % m.51
  <d' g'>2 a'8( b') | % m.52
  <d' a'>2 <d' g'>4 | % m.53
  <b g'>2 r4 | % m.54

  %% Strophe II — B (subito p, LH melody, RH spiky off-beat 4ths/2nds) (mm. 55-62)
  r8 <d'' g''>8-.\p r4 <cis'' g''>8-. r8 | % m.55
  r4 <d'' a''>8-. r8 r4 | % m.56
  r8 <e'' a''>8-. r8 <f'' bes''>8-. r4 | % m.57
  r4 <d'' g''>8-. r4. | % m.58
  r8 <a' d''>8-. r4 <g' c''>8-. r8 | % m.59
  r4 <b' e''>8-. r4. | % m.60
  r8 <c'' g''>8-. r8 <bes' f''>8-. r4 | % m.61
  r2 b'8(\p a') | % m.62

  %% Strophe II — A2' (mm. 63-70)
  <d' g'>2 e'8( fis') | % m.63
  <d' g'>2 g'8( a') | % m.64
  b'8( <c'' g''>4.) <b' fis''>4 | % m.65
  e''2 fis''8( e'') | % m.66
  d''4. b'8 a'4 | % m.67
  g'2 a'8( b') | % m.68
  a'2 <d' g'>4 | % m.69
  <b g'>2 b'8(\p a') | % m.70

  %% Strophe III Fragment & Open-Question Non-Ending (mm. 71-88)
  \tempo "Tempo I" 4 = 116
  g'2 e'8( fis') | % m.71
  g'2 g'8( a') | % m.72
  b'8( g''4.) fis''4 | % m.73
  e''2 fis''8( e'') | % m.74
  d''4. b'8 a'4 | % m.75
  g'2 a'8( b') | % m.76
  c''4. b'8 a'( g') | % m.77
  e'2 r4 | % m.78

  R2. | % m.79
  r4 <d'' g''>8-.\pp r4. | % m.80
  g''2 e''8( fis'') | % m.81
  g''4 r2 | % m.82
  r8 b'8( g''4 fis'') | % m.83
  e''2 r4 | % m.84
  R2. | % m.85

  \tempo "Meno mosso, esitando" 4 = 96
  g'2(\pp e'8 fis' | % m.86
  g'4) r4 g'8( a' | % m.87
  b'8 cis''8-.)^\markup { \italic "quasi domanda" } r2\fermata \bar "||" | % m.88
}

left = {
  \clef bass
  \time 3/4
  %% Prelude: off-beat knocks subverting 3/4 (mm. 1-6)
  r8 <g, d>8-.\p r4 <a, e>8-. r8 | % m.1
  r4 r8 <f, c>8-.-> r4 | % m.2
  r8 <g, d>8-. r8 <aes, es>8-. r4 | % m.3
  r4 r8 <d, a,>8-. r4 | % m.4
  r8 <g, d>8-. r4 <c, g,>8-.-> r8 | % m.5
  r4 <d, a,>8-. r4. | % m.6

  %% Strophe I — A1 (mm. 7-14)
  r8 <g, d>8-. r4 <g, d>8-. r8 | % m.7
  r4 <f, c>8-. r8 <e, b,>8-. r8 | % m.8
  r8 <e, b,>8-. r4 <d, a,>8-. r8 | % m.9
  r4 <c, g,>8-. r8 <cis, gis,>8-. r8 | % m.10
  r8 <d, a,>8-. r4 <fis, cis>8-. r8 | % m.11
  r4 <g, d>8-. r8 <e, b,>8-. r8 | % m.12
  r8 <a, e>8-. r4 <f, c>8-. r8 | % m.13
  r4 <e, b,>8-. r8 <d, a,>8-. r8 | % m.14

  %% Strophe I — A2 (mm. 15-22)
  r8 <g, d>8-. r4 <d, a,>8-. r8 | % m.15
  r4 <g, c>8-. r8 <f, bes,>8-. r8 | % m.16
  r8 <e, b,>8-. r4 <d, a,>8-. r8 | % m.17
  r4 <c, g,>8-. r8 <b,, fis,>8-. r8 | % m.18
  r8 <d, a,>8-. r4 <a,, e,>8-. r8 | % m.19
  r4 <g, d>8-. r8 <e, b,>8-. r8 | % m.20
  r8 <d, a, d>8-. r4 <d, g, c>8-. r8 | % m.21
  r4 <g,, d,>8-. r4. | % m.22

  %% Strophe I — B (hemiola 2+2+2 against 3/4) (mm. 23-30)
  <c, g,>4-. r8 <c, g,>8-. <e, b,>4-. | % m.23
  r4 <g, d>4-. <fis, cis>4-. | % m.24
  <e, b,>4-. r8 <dis, ais,>8-. <e, b,>4-. | % m.25
  r4 <d, a,>4-. <a,, e,>4-. | % m.26
  <d, a,>4-. r8 <c, g,>8-. <d, a,>4-. | % m.27
  r4 <g, d>4-. <e, b,>4-. | % m.28
  <a, d>4-. r8 <g, c>8-. <f, bes,>4-. | % m.29
  r8 <e, b,>8-. r4 <d, a,>8-. r8 | % m.30

  %% Strophe I — A2' (mm. 31-38)
  r8 <g, d>8-. r4 <f, c>8-. r8 | % m.31
  r4 <e, b,>8-. r8 <d, a,>8-. r8 | % m.32
  r8 <e, b,>8-. r4 <b,, fis,>8-. r8 | % m.33
  r4 <c, g,>8-. r8 <a,, e,>8-. r8 | % m.34
  r8 <d, a,>8-. r4 <fis, cis>8-. r8 | % m.35
  r4 <g, d>8-. r8 <e, b,>8-. r8 | % m.36
  r8 <d, a, d>8-. r4 <c, g,>8-. r8 | % m.37
  r4 <g,, d,>8-. r4. | % m.38

  %% Strophe II — A1 & A2: aggressive cross-beat accents & harsh 4ths/2nds (mm. 39-54)
  r8 <g, d>8-.\mf r8 <aes, es>8-.-> <g, d>8-. r8 | % m.39
  <f, c>4-. r8 <e, b,>8-.-> r8 <d, a,>8-. | % m.40
  r8 <e, a, d>8-. <e, b,>4-.-> <d, a,>8-. r8 | % m.41
  <c, g, d>4-.-> r8 <cis, gis,>8-. r8 <a,, e,>8-. | % m.42
  r8 <d, a,>8-. <bes,, f,>4-.-> <a,, e,>8-. r8 | % m.43
  <g,, d,>4-. r8 <f, c>8-.-> r8 <e, b,>8-. | % m.44
  r8 <a, d g>8-.-> <g, c f>4-. <f, bes,>8-. r8 | % m.45
  <e, b,>4-. r8 <d, a,>8-. r4 | % m.46

  r8 <g, d>8-.\f <aes, des>4-.-> <g, d>8-. r8 | % m.47
  <f, bes,>4-. r8 <e, a,>8-.-> r8 <d, g,>8-. | % m.48
  r8 <e, b,>8-. <bes,, f, c>4-.-> <a,, e,>8-. r8 | % m.49
  <c, g, d>4-.-> r8 <b,, fis, cis>8-. r8 <a,, e,>8-. | % m.50
  r8 <d, a,>8-. <es, bes,>4-.-> <d, a,>8-. r8 | % m.51
  <g,, d,>4-. r8 <c, g,>8-.-> r8 <e, b,>8-. | % m.52
  r8 <d, a, d>8-.-> r4 <c, g, c>8-. r8 | % m.53
  <g,, d,>4-. r2 | % m.54

  %% Strophe II — B: melody in LH tenor/baritone register (mm. 55-62)
  e4\p c g | % m.55
  d2 b,8( d) | % m.56
  e4 fis e | % m.57
  d2 d4 | % m.58
  d4. b,8 a,4 | % m.59
  g,4 a, b, | % m.60
  c4. b,8 a,( g,) | % m.61
  e,2 r4 | % m.62

  %% Strophe II — A2' (mm. 63-70)
  r8 <g, d>8-. r8 <f, c>8-. r4 | % m.63
  r4 <e, b,>8-. r8 <d, a,>8-. r8 | % m.64
  r8 <e, b,>8-. r4 <b,, fis,>8-. r8 | % m.65
  r4 <c, g,>8-. r8 <cis, gis,>8-. r8 | % m.66
  r8 <d, a,>8-. r4 <a,, e,>8-. r8 | % m.67
  r4 <g, d>8-. r8 <e, b,>8-. r8 | % m.68
  r8 <d, a, d>8-. r4 <c, g,>8-. r8 | % m.69
  r4 <g,, d,>8-. r4. | % m.70

  %% Strophe III Fragment & Open-Question Non-Ending (mm. 71-88)
  r8 <g, d>8-.\p r4 <a, e>8-. r8 | % m.71
  r4 <f, c>8-. r4. | % m.72
  r8 <e, b,>8-. r4 <d, a,>8-. r8 | % m.73
  r4 <c, g,>8-. r4. | % m.74
  r8 <d, a,>8-. r4 <fis, cis>8-. r8 | % m.75
  r4 <g, d>8-. r4. | % m.76
  r8 <a, e>8-. r4 <f, c>8-. r8 | % m.77
  r4 <e, b,>8-. r4. | % m.78

  r4 <g, d>8-.\pp r4. | % m.79
  r8 <c, g,>8-. r4. r8 | % m.80
  R2. | % m.81
  r4 <aes, es>8-.\pp r4. | % m.82
  r8 <e, b,>8-. r4 <d, a,>8-. r8 | % m.83
  r4 <c, g,>8-. r4. | % m.84
  R2. | % m.85

  r8 <g, d>8-.\pp r4. r8 | % m.86
  r4 <f, c>8-.\ppp r4. | % m.87
  r4 <d, a,>8-.\ppp r4.\fermata \bar "||" | % m.88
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
