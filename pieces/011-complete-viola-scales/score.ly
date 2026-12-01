\version "2.24.4"

\header {
  title = "Complete Viola Scales"
  subtitle = "All 24 Major and Melodic Minor Scales with Fingerings"
  instrument = "Viola"
  composer = "Sebastian Adams (2026-12-01, gemini-2.5-pro)"
  copyright = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
  tagline = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
}

\score {
  <<
  \new Staff \with {
    instrumentName = "Viola"
    shortInstrumentName = "Vla."
    midiInstrument = "viola"
  } {
  \clef alto
  \tempo "Moderato, cantabile e studiato" 4 = 104
  \time 4/4
  \key c \major
  c4-0--\mf\downbow_"IV"^\markup \bold "1. C Major (3 oct.)" d8-1(\<\upbow e8-2 f8-3 g8-0 a8-1 b8-2) | % m.1
  c'4-3--\downbow d'8-0(\upbow e'8-1 f'8-2 g'8-3 a'8-0 b'8-1) | % m.2
  \clef treble c''4-2--\downbow d''8-1(\upbow_"I" e''8-2 f''8-3 g''8-1 a''8-2 b''8-3) | % m.3
  c'''4-4--\f\downbow b''8-3(\>\upbow a''8-2 g''8-1 f''8-3 e''8-2 d''8-1) | % m.4
  \clef alto c''4-2--\downbow b'8-1(\upbow a'8-4 g'8-3 f'8-2 e'8-1 d'8-4) | % m.5
  c'4-3--\downbow b8-2(\upbow a8-1 g8-4 f8-3 e8-2 d8-1) | % m.6
  c2.-0\mf\downbow r4 \bar "||" \break | % m.7

  \key a \minor
  a4-1--\mf\downbow_"III"^\markup \bold "2. A Melodic Minor (2 oct.)" b8-2(\<\upbow c'8-3 d'8-4 e'8-1 fis'8-2 gis'8-3) | % m.8
  \clef treble a'4-4--\downbow b'8-1(\upbow c''8-2 d''8-3_"I" e''8-1 fis''8-2 gis''8-3) | % m.9
  a''4-4--\f\downbow g''8-3(\>\upbow f''8-2 e''8-1 d''8-3 c''8-2 b'8-1) | % m.10
  \clef alto a'4-4--\downbow g'8-3(\upbow f'8-2 e'8-1 d'8-4 c'8-3 b8-2) | % m.11
  a2.-1\mf\downbow r4 \bar "||" \break | % m.12

  \key g \major
  g4-0--\mf\downbow_"III"^\markup \bold "3. G Major (3 oct.)" a8-1(\<\upbow b8-2 c'8-3 d'8-0 e'8-1 fis'8-2) | % m.13
  g'4-3--\downbow a'8-0(\upbow b'8-1 c''8-2 d''8-3_"I" e''8-1 fis''8-2) | % m.14
  \clef treble g''4-3--\downbow a''8-1(\upbow b''8-2 c'''8-3 d'''8-1 e'''8-2 fis'''8-3) | % m.15
  g'''4-4--\f\downbow fis'''8-3(\>\upbow e'''8-2 d'''8-1 c'''8-3 b''8-2 a''8-1) | % m.16
  \clef alto g''4-3--\downbow fis''8-2(\upbow e''8-1 d''8-3 c''8-2 b'8-1 a'8-4) | % m.17
  g'4-3--\downbow fis'8-2(\upbow e'8-1 d'8-4 c'8-3 b8-2 a8-1) | % m.18
  g2.-0\mf\downbow r4 \bar "||" \break | % m.19

  \key e \minor
  e4-1--\mf\downbow_"IV"^\markup \bold "4. E Melodic Minor (3 oct.)" fis8-2(\<\upbow g8-3 a8-4 b8-1 cis'8-2 dis'8-3) | % m.20
  e'4-4--\downbow fis'8-1(\upbow g'8-2 a'8-3 b'8-4 cis''8-1 dis''8-2)_"I" | % m.21
  \clef treble e''4-3--\downbow fis''8-1(\upbow g''8-2 a''8-3 b''8-1 cis'''8-2 dis'''8-3) | % m.22
  e'''4-4--\f\downbow d'''8-3(\>\upbow c'''8-2 b''8-1 a''8-3 g''8-2 fis''8-1) | % m.23
  \clef alto e''4-3--\downbow d''8-2(\upbow c''8-1 b'8-4 a'8-3 g'8-2 fis'8-1) | % m.24
  e'4-4--\downbow d'8-3(\upbow c'8-2 b8-1 a8-4 g8-3 fis8-2) | % m.25
  e2.-1\mf\downbow r4 \bar "||" \break | % m.26

  \key d \major
  d4-1--\mf\downbow_"IV"^\markup \bold "5. D Major (3 oct.)" e8-2(\<\upbow fis8-3 g8-4 a8-1 b8-2 cis'8-3) | % m.27
  d'4-4--\downbow e'8-1(\upbow fis'8-2 g'8-3 a'8-4 b'8-1 cis''8-2) | % m.28
  \clef treble d''4-3--\downbow_"I" e''8-1(\upbow fis''8-2 g''8-3 a''8-1 b''8-2 cis'''8-3) | % m.29
  d'''4-4--\f\downbow cis'''8-3(\>\upbow b''8-2 a''8-1 g''8-3 fis''8-2 e''8-1) | % m.30
  \clef alto d''4-3--\downbow cis''8-2(\upbow b'8-1 a'8-4 g'8-3 fis'8-2 e'8-1) | % m.31
  d'4-4--\downbow cis'8-3(\upbow b8-2 a8-1 g8-4 fis8-3 e8-2) | % m.32
  d2.-1\mf\downbow r4 \bar "||" \break | % m.33

  \key b \minor
  b4-1--\mf\downbow_"III"^\markup \bold "6. B Melodic Minor (2 oct.)" cis'8-2(\<\upbow d'8-3 e'8-4 fis'8-1 gis'8-2 ais'8-3) | % m.34
  \clef treble b'4-4--\downbow cis''8-1(\upbow d''8-2_"I" e''8-3 fis''8-1 gis''8-2 ais''8-3) | % m.35
  b''4-4--\f\downbow a''8-3(\>\upbow g''8-2 fis''8-1 e''8-3 d''8-2 cis''8-1) | % m.36
  \clef alto b'4-4--\downbow a'8-3(\upbow g'8-2 fis'8-1 e'8-4 d'8-3 cis'8-2) | % m.37
  b2.-1\mf\downbow r4 \bar "||" \break | % m.38

  \key a \major
  a4-1--\mf\downbow_"III"^\markup \bold "7. A Major (2 oct.)" b8-2(\<\upbow cis'8-3 d'8-4 e'8-1 fis'8-2 gis'8-3) | % m.39
  \clef treble a'4-4--\downbow b'8-1(\upbow cis''8-2 d''8-3_"I" e''8-1 fis''8-2 gis''8-3) | % m.40
  a''4-4--\f\downbow gis''8-3(\>\upbow fis''8-2 e''8-1 d''8-3 cis''8-2 b'8-1) | % m.41
  \clef alto a'4-4--\downbow gis'8-3(\upbow fis'8-2 e'8-1 d'8-4 cis'8-3 b8-2) | % m.42
  a2.-1\mf\downbow r4 \bar "||" \break | % m.43

  \key fis \minor
  fis4-3--\mf\downbow_"IV"^\markup \bold "8. F# Melodic Minor (3 oct.)" gis8-1(\<\upbow a8-2 b8-3 cis'8-4 dis'8-1 eis'8-2) | % m.44
  fis'4-3--\downbow gis'8-4(\upbow a'8-0 b'8-1 cis''8-2 dis''8-1_"I" eis''8-2) | % m.45
  \clef treble fis''4-3--\downbow gis''8-1(\upbow a''8-2 b''8-3 cis'''8-1 dis'''8-2 eis'''8-3) | % m.46
  fis'''4-4--\f\downbow e'''8-3(\>\upbow d'''8-2 cis'''8-1 b''8-3 a''8-2 gis''8-1) | % m.47
  \clef alto fis''4-3--\downbow e''8-2(\upbow d''8-1 cis''8-2 b'8-1 a'8-0 gis'8-3) | % m.48
  fis'4-2--\downbow e'8-1(\upbow d'8-0 cis'8-4 b8-3 a8-2 gis8-1) | % m.49
  fis2.-3\mf\downbow r4 \bar "||" \break | % m.50

  \key e \major
  e4-1--\mf\downbow_"IV"^\markup \bold "9. E Major (3 oct.)" fis8-2(\<\upbow gis8-3 a8-4 b8-1 cis'8-2 dis'8-3) | % m.51
  e'4-4--\downbow fis'8-1(\upbow gis'8-2 a'8-3 b'8-4 cis''8-1 dis''8-2)_"I" | % m.52
  \clef treble e''4-3--\downbow fis''8-1(\upbow gis''8-2 a''8-3 b''8-1 cis'''8-2 dis'''8-3) | % m.53
  e'''4-4--\f\downbow dis'''8-3(\>\upbow cis'''8-2 b''8-1 a''8-3 gis''8-2 fis''8-1) | % m.54
  \clef alto e''4-3--\downbow dis''8-2(\upbow cis''8-1 b'8-4 a'8-3 gis'8-2 fis'8-1) | % m.55
  e'4-4--\downbow dis'8-3(\upbow cis'8-2 b8-1 a8-4 gis8-3 fis8-2) | % m.56
  e2.-1\mf\downbow r4 \bar "||" \break | % m.57

  \key cis \minor
  cis4-1--\mf\downbow_"IV"^\markup \bold "10. C# Melodic Minor (3 oct.)" dis8-2(\<\upbow e8-3 fis8-4 gis8-1 ais8-2 bis8-3) | % m.58
  cis'4-4--\downbow dis'8-1(\upbow e'8-2 fis'8-3 gis'8-4 ais'8-1 bis'8-2) | % m.59
  \clef treble cis''4-3--\downbow dis''8-1(\upbow_"I" e''8-2 fis''8-3 gis''8-1 ais''8-2 bis''8-3) | % m.60
  cis'''4-4--\f\downbow b''8-3(\>\upbow a''8-2 gis''8-1 fis''8-3 e''8-2 dis''8-1) | % m.61
  \clef alto cis''4-2--\downbow b'8-1(\upbow a'8-0 gis'8-4 fis'8-3 e'8-2 dis'8-1) | % m.62
  cis'4-4--\downbow b8-3(\upbow a8-2 gis8-1 fis8-4 e8-3 dis8-2) | % m.63
  cis2.-1\mf\downbow r4 \bar "||" \break | % m.64

  \key b \major
  b4-1--\mf\downbow_"III"^\markup \bold "11. B Major (2 oct.)" cis'8-2(\<\upbow dis'8-3 e'8-4 fis'8-1 gis'8-2 ais'8-3) | % m.65
  \clef treble b'4-4--\downbow cis''8-1(\upbow dis''8-2_"I" e''8-3 fis''8-1 gis''8-2 ais''8-3) | % m.66
  b''4-4--\f\downbow ais''8-3(\>\upbow gis''8-2 fis''8-1 e''8-3 dis''8-2 cis''8-1) | % m.67
  \clef alto b'4-4--\downbow ais'8-3(\upbow gis'8-2 fis'8-1 e'8-4 dis'8-3 cis'8-2) | % m.68
  b2.-1\mf\downbow r4 \bar "||" \break | % m.69

  \key gis \minor
  gis4-1--\mf\downbow_"III"^\markup \bold "12. G# Melodic Minor (2 oct.)" ais8-2(\<\upbow b8-3 cis'8-4 dis'8-1 eis'8-2 fisis'8-3) | % m.70
  \clef treble gis'4-4--\downbow ais'8-1(\upbow b'8-2 cis''8-3 dis''8-1_"I" eis''8-2 fisis''8-3) | % m.71
  gis''4-4--\f\downbow fis''8-3(\>\upbow e''8-2 dis''8-1 cis''8-3 b'8-2 ais'8-1) | % m.72
  \clef alto gis'4-4--\downbow fis'8-3(\upbow e'8-2 dis'8-1 cis'8-4 b8-3 ais8-2) | % m.73
  gis2.-1\mf\downbow r4 \bar "||" \break | % m.74

  \key ges \major
  ges4-3--\mf\downbow_"IV"^\markup \bold "13. Gb Major (3 oct.)" aes8-1(\<\upbow bes8-2 ces'8-3 des'8-4 ees'8-1 f'8-2) | % m.75
  ges'4-3--\downbow aes'8-4(\upbow bes'8-1 ces''8-2 des''8-3 ees''8-1_"I" f''8-2) | % m.76
  \clef treble ges''4-3--\downbow aes''8-1(\upbow bes''8-2 ces'''8-3 des'''8-1 ees'''8-2 f'''8-3) | % m.77
  ges'''4-4--\f\downbow f'''8-3(\>\upbow ees'''8-2 des'''8-1 ces'''8-3 bes''8-2 aes''8-1) | % m.78
  \clef alto ges''4-3--\downbow f''8-2(\upbow ees''8-1 des''8-3 ces''8-2 bes'8-1 aes'8-4) | % m.79
  ges'4-3--\downbow f'8-2(\upbow ees'8-1 des'8-4 ces'8-3 bes8-2 aes8-1) | % m.80
  ges2.-3\mf\downbow r4 \bar "||" \break | % m.81

  \key es \minor
  ees4-1--\mf\downbow_"IV"^\markup \bold "14. Eb Melodic Minor (3 oct.)" f8-2(\<\upbow ges8-3 aes8-4 bes8-1 c'8-2 d'8-3) | % m.82
  ees'4-4--\downbow f'8-1(\upbow ges'8-2 aes'8-3 bes'8-4 c''8-1 d''8-2)_"I" | % m.83
  \clef treble ees''4-3--\downbow f''8-1(\upbow ges''8-2 aes''8-3 bes''8-1 c'''8-2 d'''8-3) | % m.84
  ees'''4-4--\f\downbow des'''8-3(\>\upbow ces'''8-2 bes''8-1 aes''8-3 ges''8-2 f''8-1) | % m.85
  \clef alto ees''4-3--\downbow des''8-2(\upbow ces''8-1 bes'8-4 aes'8-3 ges'8-2 f'8-1) | % m.86
  ees'4-4--\downbow des'8-3(\upbow ces'8-2 bes8-1 aes8-4 ges8-3 f8-2) | % m.87
  ees2.-1\mf\downbow r4 \bar "||" \break | % m.88

  \key des \major
  des4-1--\mf\downbow_"IV"^\markup \bold "15. Db Major (3 oct.)" ees8-2(\<\upbow f8-3 ges8-4 aes8-1 bes8-2 c'8-3) | % m.89
  des'4-4--\downbow ees'8-1(\upbow f'8-2 ges'8-3 aes'8-4 bes'8-1 c''8-2) | % m.90
  \clef treble des''4-3--\downbow ees''8-1(\upbow_"I" f''8-2 ges''8-3 aes''8-1 bes''8-2 c'''8-3) | % m.91
  des'''4-4--\f\downbow c'''8-3(\>\upbow bes''8-2 aes''8-1 ges''8-3 f''8-2 ees''8-1) | % m.92
  \clef alto des''4-3--\downbow c''8-2(\upbow bes'8-1 aes'8-4 ges'8-3 f'8-2 ees'8-1) | % m.93
  des'4-4--\downbow c'8-3(\upbow bes8-2 aes8-1 ges8-4 f8-3 ees8-2) | % m.94
  des2.-1\mf\downbow r4 \bar "||" \break | % m.95

  \key bes \minor
  bes4-1--\mf\downbow_"III"^\markup \bold "16. Bb Melodic Minor (2 oct.)" c'8-2(\<\upbow des'8-3 ees'8-4 f'8-1 g'8-2 a'8-3) | % m.96
  \clef treble bes'4-4--\downbow c''8-1(\upbow des''8-2 ees''8-3_"I" f''8-1 g''8-2 a''8-3) | % m.97
  bes''4-4--\f\downbow aes''8-3(\>\upbow ges''8-2 f''8-1 ees''8-3 des''8-2 c''8-1) | % m.98
  \clef alto bes'4-4--\downbow aes'8-3(\upbow ges'8-2 f'8-1 ees'8-4 des'8-3 c'8-2) | % m.99
  bes2.-1\mf\downbow r4 \bar "||" \break | % m.100

  \key as \major
  aes4-1--\mf\downbow_"III"^\markup \bold "17. Ab Major (2 oct.)" bes8-2(\<\upbow c'8-3 des'8-4 ees'8-1 f'8-2 g'8-3) | % m.101
  \clef treble aes'4-4--\downbow bes'8-1(\upbow c''8-2 des''8-3 ees''8-1_"I" f''8-2 g''8-3) | % m.102
  aes''4-4--\f\downbow g''8-3(\>\upbow f''8-2 ees''8-1 des''8-3 c''8-2 bes'8-1) | % m.103
  \clef alto aes'4-4--\downbow g'8-3(\upbow f'8-2 ees'8-1 des'8-4 c'8-3 bes8-2) | % m.104
  aes2.-1\mf\downbow r4 \bar "||" \break | % m.105

  \key f \minor
  f4-3--\mf\downbow_"IV"^\markup \bold "18. F Melodic Minor (3 oct.)" g8-0(\<\upbow aes8-1 bes8-2 c'8-3 d'8-0 e'8-1) | % m.106
  f'4-2--\downbow g'8-3(\upbow aes'8-4 bes'8-1 c''8-2 d''8-1_"I" e''8-2) | % m.107
  \clef treble f''4-3--\downbow g''8-1(\upbow aes''8-2 bes''8-3 c'''8-1 d'''8-2 e'''8-3) | % m.108
  f'''4-4--\f\downbow ees'''8-3(\>\upbow des'''8-2 c'''8-1 bes''8-3 aes''8-2 g''8-1) | % m.109
  \clef alto f''4-3--\downbow ees''8-2(\upbow des''8-1 c''8-2 bes'8-1 aes'8-4 g'8-3) | % m.110
  f'4-2--\downbow ees'8-1(\upbow des'8-4 c'8-3 bes8-2 aes8-1 g8-4) | % m.111
  f2.-3\mf\downbow r4 \bar "||" \break | % m.112

  \key es \major
  ees4-1--\mf\downbow_"IV"^\markup \bold "19. Eb Major (3 oct.)" f8-2(\<\upbow g8-3 aes8-4 bes8-1 c'8-2 d'8-3) | % m.113
  ees'4-4--\downbow f'8-1(\upbow g'8-2 aes'8-3 bes'8-4 c''8-1 d''8-2)_"I" | % m.114
  \clef treble ees''4-3--\downbow f''8-1(\upbow g''8-2 aes''8-3 bes''8-1 c'''8-2 d'''8-3) | % m.115
  ees'''4-4--\f\downbow d'''8-3(\>\upbow c'''8-2 bes''8-1 aes''8-3 g''8-2 f''8-1) | % m.116
  \clef alto ees''4-3--\downbow d''8-2(\upbow c''8-1 bes'8-4 aes'8-3 g'8-2 f'8-1) | % m.117
  ees'4-4--\downbow d'8-3(\upbow c'8-2 bes8-1 aes8-4 g8-3 f8-2) | % m.118
  ees2.-1\mf\downbow r4 \bar "||" \break | % m.119

  \key c \minor
  c4-0--\mf\downbow_"IV"^\markup \bold "20. C Melodic Minor (3 oct.)" d8-1(\<\upbow ees8-2 f8-3 g8-0 a8-1 b8-2) | % m.120
  c'4-3--\downbow d'8-0(\upbow ees'8-1 f'8-2 g'8-3 a'8-0 b'8-1) | % m.121
  \clef treble c''4-2--\downbow d''8-1(\upbow_"I" ees''8-2 f''8-3 g''8-1 a''8-2 b''8-3) | % m.122
  c'''4-4--\f\downbow bes''8-3(\>\upbow aes''8-2 g''8-1 f''8-3 ees''8-2 d''8-1) | % m.123
  \clef alto c''4-2--\downbow bes'8-1(\upbow aes'8-4 g'8-3 f'8-2 ees'8-1 d'8-0) | % m.124
  c'4-3--\downbow bes8-2(\upbow aes8-1 g8-4 f8-3 ees8-2 d8-1) | % m.125
  c2.-0\mf\downbow r4 \bar "||" \break | % m.126

  \key bes \major
  bes4-1--\mf\downbow_"III"^\markup \bold "21. Bb Major (2 oct.)" c'8-2(\<\upbow d'8-3 ees'8-4 f'8-1 g'8-2 a'8-3) | % m.127
  \clef treble bes'4-4--\downbow c''8-1(\upbow d''8-2_"I" ees''8-3 f''8-1 g''8-2 a''8-3) | % m.128
  bes''4-4--\f\downbow a''8-3(\>\upbow g''8-2 f''8-1 ees''8-3 d''8-2 c''8-1) | % m.129
  \clef alto bes'4-4--\downbow a'8-3(\upbow g'8-2 f'8-1 ees'8-4 d'8-3 c'8-2) | % m.130
  bes2.-1\mf\downbow r4 \bar "||" \break | % m.131

  \key g \minor
  g4-0--\mf\downbow_"III"^\markup \bold "22. G Melodic Minor (3 oct.)" a8-1(\<\upbow bes8-2 c'8-3 d'8-0 e'8-1 fis'8-2) | % m.132
  g'4-3--\downbow a'8-0(\upbow bes'8-1 c''8-2 d''8-3_"I" e''8-1 fis''8-2) | % m.133
  \clef treble g''4-3--\downbow a''8-1(\upbow bes''8-2 c'''8-3 d'''8-1 e'''8-2 fis'''8-3) | % m.134
  g'''4-4--\f\downbow f'''8-3(\>\upbow ees'''8-2 d'''8-1 c'''8-3 bes''8-2 a''8-1) | % m.135
  \clef alto g''4-3--\downbow f''8-2(\upbow ees''8-1 d''8-3 c''8-2 bes'8-1 a'8-0) | % m.136
  g'4-3--\downbow f'8-2(\upbow ees'8-1 d'8-4 c'8-3 bes8-2 a8-1) | % m.137
  g2.-0\mf\downbow r4 \bar "||" \break | % m.138

  \key f \major
  f4-3--\mf\downbow_"IV"^\markup \bold "23. F Major (3 oct.)" g8-0(\<\upbow a8-1 bes8-2 c'8-3 d'8-0 e'8-1) | % m.139
  f'4-2--\downbow g'8-3(\upbow a'8-0 bes'8-1 c''8-2 d''8-1_"I" e''8-2) | % m.140
  \clef treble f''4-3--\downbow g''8-1(\upbow a''8-2 bes''8-3 c'''8-1 d'''8-2 e'''8-3) | % m.141
  f'''4-4--\f\downbow e'''8-3(\>\upbow d'''8-2 c'''8-1 bes''8-3 a''8-2 g''8-1) | % m.142
  \clef alto f''4-3--\downbow e''8-2(\upbow d''8-1 c''8-2 bes'8-1 a'8-4 g'8-3) | % m.143
  f'4-2--\downbow e'8-1(\upbow d'8-4 c'8-3 bes8-2 a8-1 g8-4) | % m.144
  f2.-3\mf\downbow r4 \bar "||" \break | % m.145

  \key d \minor
  d4-1--\mf\downbow_"IV"^\markup \bold "24. D Melodic Minor (3 oct.)" e8-2(\<\upbow f8-3 g8-4 a8-1 b8-2 cis'8-3) | % m.146
  d'4-4--\downbow e'8-1(\upbow f'8-2 g'8-3 a'8-4 b'8-1 cis''8-2) | % m.147
  \clef treble d''4-3--\downbow_"I" e''8-1(\upbow f''8-2 g''8-3 a''8-1 b''8-2 cis'''8-3) | % m.148
  d'''4-4--\f\downbow c'''8-3(\>\upbow bes''8-2 a''8-1 g''8-3 f''8-2 e''8-1) | % m.149
  \clef alto d''4-3--\downbow c''8-2(\upbow bes'8-1 a'8-4 g'8-3 f'8-2 e'8-1) | % m.150
  d'4-4--\downbow c'8-3(\upbow bes8-2 a8-1 g8-4 f8-3 e8-2) | % m.151
  d2.-1\mf\downbow r4 \bar "||" | % m.152
  }
  >>
  \layout {
    \context {
      \Staff
      \override VerticalAxisGroup.staff-staff-spacing.minimum-distance = #14
    }
  }
  \midi { }
}
