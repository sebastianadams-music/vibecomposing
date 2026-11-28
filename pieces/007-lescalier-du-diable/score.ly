\version "2.24.4"

\header {
  title = "L'Escalier du Diable (Orchestral)"
  subtitle = "Orchestral State-Machine Adaptation after Gyorgy Ligeti"
  instrument = "Full Orchestra (22 staves: Picc., 2 Fl., 2 Ob., 2 Cl. in Bb, 2 Bsn., Cbsn., 4 Hn. in F, 3 Tbn., Tba., Timp., Xyl., Mar., Tub. Bells, Tam-tam, Hp., Strings)"
  composer = "Sebastian Adams (2026-11-28, gemini-2.5-pro)"
  copyright = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
  tagline = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
}

#(set-global-staff-size 13)

\score {
  <<
  \new StaffGroup <<
    \new Staff \with {
    instrumentName = "Piccolo"
    shortInstrumentName = "Picc."
    midiInstrument = "flute"
  } {
  \clef treble
  \tempo "Presto meccanico" 8 = 260 \time 7/8 gis''8->\sfz^"Cycle 1: Additive Loop" gis''8\pp ais''8->\sfz r8 ais''8-> cis'''8\pp r8 | % m.1
  \time 9/8 ais''8->\sfz cis'''8\pp dis''8->\sfz r8 dis''8-> dis''8\pp dis''8->\sfz r8 r8 | % m.2
  \time 7/8 dis''8-> fis''8\pp gis''8->\sfz r8 gis''8-> ais''8\pp r8 | % m.3
  \time 9/8 gis''8->\sfz ais''8\pp ais''8->\sfz r8 ais''8-> cis'''8\pp cis'''8->\sfz r8 r8 | % m.4
  \time 7/8 cis'''8-> dis''8\pp dis''8->\sfz r8 fis''8-> fis''8\pp r8 | % m.5
  \time 9/8 fis''8->\sfz fis''8\pp gis''8->\sfz r8 gis''8-> ais''8\pp ais''8->\sfz r8 r8 | % m.6
  \time 7/8 ais''8-> ais''8\pp cis'''8->\sfz r8 dis''8-> dis''8\pp r8 | % m.7
  \time 9/8 dis''8->\sfz dis''8\pp fis''8->\sfz r8 fis''8-> fis''8\pp fis''8->\sfz r8 r8 | % m.8
  \time 7/8 gis''8-> gis''8\pp ais''8->\sfz r8 ais''8-> cis'''8\pp r8 | % m.9
  \time 9/8 ais''8->\sfz cis'''8\pp dis''8->\sfz r8 dis''8-> dis''8\pp dis''8->\sfz r8 r8 | % m.10
  \time 7/8 dis''8-> fis''8\pp gis''8->\sfz r8 gis''8-> ais''8\pp r8 | % m.11
  \time 9/8 gis''8->\sfz ais''8\pp ais''8->\sfz r8 ais''8-> cis'''8\pp cis'''8->\sfz r8 r8 | % m.12
  \time 7/8 cis'''8-> dis''8\pp dis''8->\sfz r8 fis''8-> fis''8\pp r8 | % m.13
  \time 9/8 fis''8->\sfz fis''8\pp gis''8->\sfz r8 gis''8-> ais''8\pp ais''8->\sfz r8 r8 | % m.14
  \time 7/8 ais''8-> ais''8\pp cis'''8->\sfz r8 dis''8-> dis''8\pp r8 | % m.15
  \time 9/8 dis''8->\sfz dis''8\pp fis''8->\sfz r8 fis''8-> fis''8\pp fis''8->\sfz r8 r8 | % m.16
  gis''8->\mp^"Cycle 1: Compression" gis''8 ais''8-> r8 ais''8-> ais''8 ais''8-> r8 cis'''8 | % m.17
  cis'''8-> r8 dis''8-> cis'''8 dis''8-> r8 dis''8-> fis''8 fis''8 | % m.18
  \time 7/8 fis''8->\mf r8 gis''8-> fis''8 ais''8-> r8 gis''8 | % m.19
  ais''8-> r8 cis'''8-> ais''8 cis'''8-> r8 r8 | % m.20
  \time 5/8 cis'''8->\f dis''8 fis''8-> r8 dis''8 | % m.21
  dis''8-> r8 gis''8-> fis''8 gis''8 | % m.22
  \time 4/8 gis'''8->\ff r8 ais'''8-> gis'''8 | % m.23
  ais'''8-> r8 cis'''8-> ais'''8 | % m.24
  \time 3/8 cis'''8->\fff r8 dis'''8 | % m.25
  dis'''8-> r8 r8 | % m.26
  \time 2/8 dis'''8-> dis'''8 | % m.27
  \time 4/8 dis'''8->\ffff^"[1] x 12" fis'''8-> gis'''8-> gis'''8-> | % m.28
  gis'''8-> ais'''8-> cis'''8-> ais'''8-> | % m.29
  cis'''8-> dis'''8-> dis'''8-> dis'''8-> | % m.30
  \tempo "Laissez vibrer (ca. 6s)" 4 = 40 \time 4/4 R1\fermata | % m.31
  \tempo "Tempo I" 8 = 260 \time 7/8 dis''8->\sfz^"Cycle 2: Additive Loop" r8 fis''8-> dis''8\mp fis''8->\sfz r8 fis''8\mp | % m.32
  \time 9/8 fis''8->\sfz r8 dis''8-> fis''8\mp dis''8->\sfz r8 dis''8-> dis''8\mp dis''8 | % m.33
  \time 7/8 dis''8->\sfz r8 dis''8-> dis''8\mp dis''8->\sfz r8 dis''8\mp | % m.34
  \time 9/8 dis''8->\sfz r8 fis''8-> dis''8\mp fis''8->\sfz r8 fis''8-> dis''8\mp dis''8 | % m.35
  \time 7/8 dis''8->\sfz r8 dis''8-> dis''8\mp dis''8->\sfz r8 dis''8\mp | % m.36
  \time 9/8 dis''8->\sfz r8 dis''8-> dis''8\mp dis''8->\sfz r8 dis''8-> fis''8\mp fis''8 | % m.37
  \time 7/8 fis''8->\sfz r8 dis''8-> fis''8\mp dis''8->\sfz r8 dis''8\mp | % m.38
  \time 9/8 dis''8->\sfz r8 dis''8-> dis''8\mp dis''8->\sfz r8 dis''8-> dis''8\mp dis''8 | % m.39
  \time 7/8 dis''8->\sfz r8 fis''8-> dis''8\mp fis''8->\sfz r8 fis''8\mp | % m.40
  \time 9/8 fis''8->\sfz r8 dis''8-> fis''8\mp dis''8->\sfz r8 dis''8-> dis''8\mp dis''8 | % m.41
  \time 7/8 dis''8->\sfz r8 dis''8-> dis''8\mp dis''8->\sfz r8 dis''8\mp | % m.42
  \time 9/8 dis''8->\sfz r8 fis''8-> dis''8\mp fis''8->\sfz r8 fis''8-> dis''8\mp dis''8 | % m.43
  dis''8->^"Cycle 2: Compression" r8 dis''8-> dis''8 dis''8-> r8 dis''8-> dis''8 r8 | % m.44
  dis''8-> dis''8 dis''8-> r8 dis''8-> fis''8 fis''8-> r8 r8 | % m.45
  \time 7/8 fis''8->\mf fis''8 dis''8-> r8 dis''8-> dis''8 r8 | % m.46
  dis''8-> dis''8 dis''8-> r8 dis''8-> dis''8 dis''8 | % m.47
  \time 5/8 dis''8->\f r8 fis''8-> dis''8 r8 | % m.48
  fis''8-> fis''8 dis''8-> r8 r8 | % m.49
  \time 4/8 gis'''8->\ff ais'''8 ais'''8-> r8 | % m.50
  \time 3/8 ais'''8->\fff cis'''8 r8 | % m.51
  \time 2/8 cis'''8-> cis'''8 | % m.52
  \time 4/8 cis'''8->\ffff^"[1] x 12" dis'''8-> fis'''8-> dis'''8-> | % m.53
  fis'''8-> gis'''8-> ais'''8-> gis'''8-> | % m.54
  ais'''8-> ais'''8-> cis'''8-> cis'''8-> | % m.55
  \tempo "Laissez vibrer (ca. 6s)" 4 = 40 \time 4/4 R1\fermata | % m.56
  \tempo "Tempo I" 8 = 260 \time 7/8 gis'''8->\sfz^"Cycle 3: Additive Loop" r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 r8 | % m.57
  \time 9/8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8-> fis'''8\mf fis'''8->\sfz r8 gis'''8\mf | % m.58
  \time 7/8 fis'''8->\sfz r8 gis'''8-> gis'''8\mf dis'''8->\sfz r8 r8 | % m.59
  \time 9/8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8\mf | % m.60
  \time 7/8 dis'''8->\sfz r8 fis'''8-> dis'''8\mf gis'''8->\sfz r8 r8 | % m.61
  \time 9/8 gis'''8-> gis'''8\mf dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8\mf | % m.62
  \time 7/8 dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 r8 | % m.63
  \time 9/8 dis'''8-> fis'''8\mf gis'''8->\sfz r8 gis'''8-> gis'''8\mf gis'''8->\sfz r8 dis'''8\mf | % m.64
  gis'''8->\mp^"Cycle 3: Compression" r8 dis'''8-> dis'''8 dis'''8-> r8 dis'''8-> dis'''8 dis'''8 | % m.65
  dis'''8-> r8 fis'''8-> dis'''8 fis'''8-> r8 fis'''8-> gis'''8 r8 | % m.66
  \time 7/8 gis'''8->\mf gis'''8 dis'''8-> r8 dis'''8-> dis'''8 dis'''8 | % m.67
  \time 5/8 dis'''8->\f r8 dis'''8-> dis'''8 r8 | % m.68
  \time 4/8 dis'''8->\ff dis'''8 fis'''8-> r8 | % m.69
  \time 3/8 fis'''8->\fff fis'''8 gis'''8 | % m.70
  \time 2/8 fis'''8-> r8 | % m.71
  \time 4/8 gis'''8->\ffff^"[1] x 12" ais'''8-> ais'''8-> ais'''8-> | % m.72
  ais'''8-> cis'''8-> dis'''8-> dis'''8-> | % m.73
  dis'''8-> fis'''8-> gis'''8-> fis'''8-> | % m.74
  \tempo "Laissez vibrer (ca. 6s)" 4 = 40 \time 4/4 R1\fermata | % m.75
  \tempo "Tempo I" 8 = 260 \time 7/8 ais''8->\sfz^"Cycle 4: Additive Loop" cis'''8\f dis''8->\sfz r8 dis''8-> dis''8\f r8 | % m.76
  \time 9/8 dis''8->\sfz dis''8\f fis''8->\sfz r8 fis''8-> gis''8\f gis''8->\sfz r8 r8 | % m.77
  \time 7/8 gis''8-> ais''8\f ais''8->\sfz r8 cis'''8-> cis'''8\f r8 | % m.78
  \time 9/8 cis'''8->\sfz cis'''8\f dis''8->\sfz r8 dis''8-> dis''8\f dis''8->\sfz r8 r8 | % m.79
  \time 7/8 fis''8-> fis''8\f gis''8->\sfz r8 ais''8-> ais''8\f r8 | % m.80
  \time 9/8 ais''8->\sfz ais''8\f cis'''8->\sfz r8 cis'''8-> cis'''8\f cis'''8->\sfz r8 r8 | % m.81
  dis''8->\mp^"Cycle 4: Compression" dis''8 fis''8-> r8 fis''8-> fis''8 fis''8-> r8 gis''8 | % m.82
  gis''8-> r8 ais''8-> gis''8 ais''8-> r8 ais''8-> cis'''8 cis'''8 | % m.83
  \time 7/8 cis'''8->\mf r8 dis''8-> cis'''8 dis''8-> r8 dis''8 | % m.84
  \time 5/8 dis''8->\f r8 gis''8-> fis''8 gis''8 | % m.85
  \time 4/8 gis'''8->\ff r8 ais'''8-> gis'''8 | % m.86
  \time 3/8 ais'''8->\fff r8 cis'''8 | % m.87
  \time 2/8 ais'''8-> r8 | % m.88
  \time 4/8 cis'''8->\ffff^"[1] x 12" dis'''8-> dis'''8-> dis'''8-> | % m.89
  dis'''8-> fis'''8-> gis'''8-> gis'''8-> | % m.90
  gis'''8-> ais'''8-> cis'''8-> ais'''8-> | % m.91
  c'''''8->\fffff^"TERMINATE (fffff)" c'''''8-> c'''''8-> c'''''8-> | % m.92
  c'''''8-> c'''''8-> c'''''8-> c'''''8-> | % m.93
  c'''''8-> c'''''8-> c'''''8-> c'''''8-> | % m.94
  c'''''8-> c'''''8-> c'''''8-> c'''''8-.^"secco" | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Flutes 1-2"
    shortInstrumentName = "Fl. 1-2"
    midiInstrument = "flute"
  } {
  \clef treble
  \time 7/8 ais'8->\sfz ais'8\pp cis'8->\sfz r8 dis'8-> dis'8\pp r8 | % m.1
  \time 9/8 dis'8->\sfz dis'8\pp fis'8->\sfz r8 fis'8-> fis'8\pp fis'8->\sfz r8 r8 | % m.2
  \time 7/8 gis'8-> gis'8\pp ais'8->\sfz r8 ais'8-> ais'8\pp r8 | % m.3
  \time 9/8 ais'8->\sfz ais'8\pp dis'8->\sfz r8 dis'8-> dis'8\pp dis'8->\sfz r8 r8 | % m.4
  \time 7/8 dis'8-> fis'8\pp gis'8->\sfz r8 gis'8-> ais'8\pp r8 | % m.5
  \time 9/8 gis'8->\sfz ais'8\pp ais'8->\sfz r8 ais'8-> cis'8\pp cis'8->\sfz r8 r8 | % m.6
  \time 7/8 cis'8-> dis'8\pp dis'8->\sfz r8 fis'8-> fis'8\pp r8 | % m.7
  \time 9/8 fis'8->\sfz fis'8\pp gis'8->\sfz r8 gis'8-> ais'8\pp ais'8->\sfz r8 r8 | % m.8
  \time 7/8 ais'8-> ais'8\pp cis'8->\sfz r8 dis'8-> dis'8\pp r8 | % m.9
  \time 9/8 dis'8->\sfz dis'8\pp fis'8->\sfz r8 fis'8-> fis'8\pp fis'8->\sfz r8 r8 | % m.10
  \time 7/8 gis'8-> gis'8\pp ais'8->\sfz r8 ais'8-> cis'8\pp r8 | % m.11
  \time 9/8 ais'8->\sfz cis'8\pp dis'8->\sfz r8 dis'8-> dis'8\pp dis'8->\sfz r8 r8 | % m.12
  \time 7/8 dis'8-> fis'8\pp gis'8->\sfz r8 gis'8-> ais'8\pp r8 | % m.13
  \time 9/8 gis'8->\sfz ais'8\pp ais'8->\sfz r8 ais'8-> ais'8\pp ais'8->\sfz r8 r8 | % m.14
  \time 7/8 cis'8-> dis'8\pp dis'8->\sfz r8 fis'8-> fis'8\pp r8 | % m.15
  \time 9/8 fis'8->\sfz fis'8\pp gis'8->\sfz r8 gis'8-> ais'8\pp ais'8->\sfz r8 r8 | % m.16
  ais'8->\mp ais'8 cis'8-> r8 cis'8-> dis'8 dis'8-> r8 dis'8 | % m.17
  dis'8-> r8 fis'8-> dis'8 fis'8-> r8 gis'8-> gis'8 ais'8 | % m.18
  \time 7/8 gis'8->\mf r8 ais'8-> ais'8 ais'8-> r8 ais'8 | % m.19
  ais'8-> r8 dis'8-> cis'8 dis'8-> r8 r8 | % m.20
  \time 5/8 dis'8->\f fis'8 gis'8-> r8 gis'8 | % m.21
  gis'8-> r8 ais'8-> ais'8 ais'8 | % m.22
  \time 4/8 ais'''8->\ff r8 cis'''8-> ais'''8 | % m.23
  cis'''8-> r8 dis'''8-> cis'''8 | % m.24
  \time 3/8 dis'''8->\fff r8 fis'''8 | % m.25
  fis'''8-> r8 r8 | % m.26
  \time 2/8 fis'''8-> gis'''8 | % m.27
  \time 4/8 gis'''8->\ffff ais'''8-> ais'''8-> ais'''8-> | % m.28
  ais'''8-> cis'''8-> dis'''8-> dis'''8-> | % m.29
  dis'''8-> fis'''8-> gis'''8-> fis'''8-> | % m.30
  \time 4/4 R1\fermata | % m.31
  \time 7/8 fis'8->\sfz r8 gis'8-> fis'8\mp ais'8->\sfz r8 gis'8\mp | % m.32
  \time 9/8 ais'8->\sfz r8 cis'8-> ais'8\mp cis'8->\sfz r8 cis'8-> dis'8\mp dis'8 | % m.33
  \time 7/8 dis'8->\sfz r8 fis'8-> dis'8\mp fis'8->\sfz r8 fis'8\mp | % m.34
  \time 9/8 fis'8->\sfz r8 ais'8-> gis'8\mp ais'8->\sfz r8 ais'8-> ais'8\mp cis''8 | % m.35
  \time 7/8 ais'8->\sfz r8 dis''8-> cis''8\mp dis''8->\sfz r8 dis''8\mp | % m.36
  \time 9/8 dis'8->\sfz r8 fis'8-> dis'8\mp fis'8->\sfz r8 gis'8-> gis'8\mp ais'8 | % m.37
  \time 7/8 gis'8->\sfz r8 ais'8-> ais'8\mp cis'8->\sfz r8 ais'8\mp | % m.38
  \time 9/8 cis'8->\sfz r8 dis'8-> cis'8\mp dis'8->\sfz r8 dis'8-> fis'8\mp fis'8 | % m.39
  \time 7/8 fis'8->\sfz r8 gis'8-> fis'8\mp ais'8->\sfz r8 gis'8\mp | % m.40
  \time 9/8 ais'8->\sfz r8 cis''8-> ais'8\mp cis''8->\sfz r8 cis''8-> dis''8\mp dis''8 | % m.41
  \time 7/8 dis''8->\sfz r8 fis'8-> dis'8\mp fis'8->\sfz r8 fis'8\mp | % m.42
  \time 9/8 fis'8->\sfz r8 ais'8-> gis'8\mp ais'8->\sfz r8 ais'8-> ais'8\mp cis'8 | % m.43
  ais'8-> r8 dis'8-> cis'8 dis'8-> r8 dis'8-> dis'8 r8 | % m.44
  dis'8-> fis'8 gis'8-> r8 gis'8-> gis'8 gis'8-> r8 r8 | % m.45
  \time 7/8 ais'8->\mf ais'8 cis''8-> r8 cis''8-> dis''8 r8 | % m.46
  cis''8-> dis''8 dis''8-> r8 fis'8-> fis'8 dis'8 | % m.47
  \time 5/8 fis'8->\f r8 ais'8-> gis'8 r8 | % m.48
  gis'8-> ais'8 cis'8-> r8 r8 | % m.49
  \time 4/8 ais'''8->\ff cis'''8 dis'''8-> r8 | % m.50
  \time 3/8 dis'''8->\fff dis'''8 r8 | % m.51
  \time 2/8 dis'''8-> dis'''8 | % m.52
  \time 4/8 dis'''8->\ffff fis'''8-> gis'''8-> gis'''8-> | % m.53
  gis'''8-> ais'''8-> cis'''8-> ais'''8-> | % m.54
  cis'''8-> dis'''8-> dis'''8-> dis'''8-> | % m.55
  \time 4/4 R1\fermata | % m.56
  \time 7/8 dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 r8 | % m.57
  \time 9/8 dis'''8-> fis'''8\mf gis'''8->\sfz r8 gis'''8-> gis'''8\mf gis'''8->\sfz r8 dis'''8\mf | % m.58
  \time 7/8 gis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 r8 | % m.59
  \time 9/8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8-> fis'''8\mf fis'''8->\sfz r8 gis'''8\mf | % m.60
  \time 7/8 fis'''8->\sfz r8 gis'''8-> gis'''8\mf dis'''8->\sfz r8 r8 | % m.61
  \time 9/8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8\mf | % m.62
  \time 7/8 dis'''8->\sfz r8 fis'''8-> dis'''8\mf gis'''8->\sfz r8 r8 | % m.63
  \time 9/8 gis'''8-> gis'''8\mf dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8\mf | % m.64
  dis'''8->\mp r8 dis'''8-> dis'''8 dis'''8-> r8 dis'''8-> fis'''8 fis'''8 | % m.65
  fis'''8-> r8 gis'''8-> fis'''8 gis'''8-> r8 gis'''8-> dis'''8 r8 | % m.66
  \time 7/8 dis'''8->\mf dis'''8 dis'''8-> r8 dis'''8-> dis'''8 dis'''8 | % m.67
  \time 5/8 dis'''8->\f r8 fis'''8-> dis'''8 r8 | % m.68
  \time 4/8 fis'''8->\ff fis'''8 gis'''8-> r8 | % m.69
  \time 3/8 gis'''8->\fff ais'''8 ais'''8 | % m.70
  \time 2/8 ais'''8-> r8 | % m.71
  \time 4/8 ais'''8->\ffff cis'''8-> dis'''8-> cis'''8-> | % m.72
  dis'''8-> dis'''8-> fis'''8-> fis'''8-> | % m.73
  fis'''8-> gis'''8-> ais'''8-> ais'''8-> | % m.74
  \time 4/4 R1\fermata | % m.75
  \time 7/8 dis'8->\sfz dis'8\f fis'8->\sfz r8 fis'8-> gis'8\f r8 | % m.76
  \time 9/8 fis'8->\sfz gis'8\f ais'8->\sfz r8 ais'8-> ais'8\f ais'8->\sfz r8 r8 | % m.77
  \time 7/8 ais'8-> cis''8\f dis''8->\sfz r8 dis''8-> dis''8\f r8 | % m.78
  \time 9/8 dis'8->\sfz dis'8\f fis'8->\sfz r8 fis'8-> gis'8\f gis'8->\sfz r8 r8 | % m.79
  \time 7/8 gis'8-> ais'8\f ais'8->\sfz r8 cis'8-> cis'8\f r8 | % m.80
  \time 9/8 cis'8->\sfz cis'8\f dis'8->\sfz r8 dis'8-> dis'8\f dis'8->\sfz r8 r8 | % m.81
  fis'8->\mp fis'8 gis'8-> r8 gis'8-> ais'8 ais'8-> r8 ais'8 | % m.82
  ais'8-> r8 cis''8-> ais'8 cis''8-> r8 dis''8-> dis''8 dis''8 | % m.83
  \time 7/8 dis'8->\mf r8 fis'8-> dis'8 gis'8-> r8 fis'8 | % m.84
  \time 5/8 gis'8->\f r8 ais'8-> ais'8 ais'8 | % m.85
  \time 4/8 ais'''8->\ff r8 cis'''8-> ais'''8 | % m.86
  \time 3/8 cis'''8->\fff r8 dis'''8 | % m.87
  \time 2/8 dis'''8-> r8 | % m.88
  \time 4/8 dis'''8->\ffff fis'''8-> gis'''8-> fis'''8-> | % m.89
  gis'''8-> ais'''8-> ais'''8-> ais'''8-> | % m.90
  ais'''8-> cis'''8-> dis'''8-> dis'''8-> | % m.91
  c''''8->\fffff c''''8-> c''''8-> c''''8-> | % m.92
  c''''8-> c''''8-> c''''8-> c''''8-> | % m.93
  c''''8-> c''''8-> c''''8-> c''''8-> | % m.94
  c''''8-> c''''8-> c''''8-> c''''8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Oboes 1-2"
    shortInstrumentName = "Ob. 1-2"
    midiInstrument = "oboe"
  } {
  \clef treble
  \time 7/8 cis'8->\sfz dis'8\pp dis'8->\sfz r8 fis'8-> fis'8\pp r8 | % m.1
  \time 9/8 fis'8->\sfz fis'8\pp gis'8->\sfz r8 gis'8-> ais'8\pp ais'8->\sfz r8 r8 | % m.2
  \time 7/8 ais'8-> ais'8\pp cis'8->\sfz r8 dis'8-> dis'8\pp r8 | % m.3
  \time 9/8 dis'8->\sfz dis'8\pp fis'8->\sfz r8 fis'8-> fis'8\pp fis'8->\sfz r8 r8 | % m.4
  \time 7/8 gis'8-> gis'8\pp ais8->\sfz r8 ais8-> cis'8\pp r8 | % m.5
  \time 9/8 ais8->\sfz cis'8\pp dis'8->\sfz r8 dis'8-> dis'8\pp dis'8->\sfz r8 r8 | % m.6
  \time 7/8 dis'8-> fis'8\pp gis'8->\sfz r8 gis'8-> ais'8\pp r8 | % m.7
  \time 9/8 gis'8->\sfz ais'8\pp ais'8->\sfz r8 ais'8-> ais'8\pp ais'8->\sfz r8 r8 | % m.8
  \time 7/8 cis'8-> dis'8\pp dis'8->\sfz r8 fis'8-> fis'8\pp r8 | % m.9
  \time 9/8 fis'8->\sfz fis'8\pp gis'8->\sfz r8 gis'8-> ais'8\pp ais'8->\sfz r8 r8 | % m.10
  \time 7/8 ais8-> ais8\pp cis'8->\sfz r8 dis'8-> dis'8\pp r8 | % m.11
  \time 9/8 dis'8->\sfz dis'8\pp fis'8->\sfz r8 fis'8-> fis'8\pp fis'8->\sfz r8 r8 | % m.12
  \time 7/8 gis'8-> gis'8\pp ais'8->\sfz r8 ais'8-> ais'8\pp r8 | % m.13
  \time 9/8 ais'8->\sfz ais'8\pp dis'8->\sfz r8 dis'8-> dis'8\pp dis'8->\sfz r8 r8 | % m.14
  \time 7/8 dis'8-> fis'8\pp gis'8->\sfz r8 gis'8-> ais'8\pp r8 | % m.15
  \time 9/8 gis'8->\sfz ais'8\pp ais8->\sfz r8 ais8-> cis'8\pp cis'8->\sfz r8 r8 | % m.16
  cis'8->\mp dis'8 dis'8-> r8 dis'8-> fis'8 fis'8-> r8 gis'8 | % m.17
  fis'8-> r8 ais'8-> gis'8 ais'8-> r8 ais'8-> ais'8 ais'8 | % m.18
  \time 7/8 ais'8->\mf r8 dis'8-> ais'8 dis'8-> r8 dis'8 | % m.19
  dis'8-> r8 fis'8-> dis'8 gis'8-> r8 r8 | % m.20
  \time 5/8 gis'8->\f gis'8 ais8-> r8 ais8 | % m.21
  ais8-> r8 dis'8-> cis'8 cis'8 | % m.22
  \time 4/8 cis'''8->\ff r8 dis'''8-> dis'''8 | % m.23
  dis'''8-> r8 cis'''8-> dis'''8 | % m.24
  \time 3/8 cis'''8->\fff r8 cis'''8 | % m.25
  cis'''8-> r8 r8 | % m.26
  \time 2/8 cis'''8-> cis'''8 | % m.27
  \time 4/8 cis'''8->\ffff cis'''8-> dis'''8-> cis'''8-> | % m.28
  dis'''8-> dis'''8-> cis'''8-> cis'''8-> | % m.29
  cis'''8-> cis'''8-> cis'''8-> cis'''8-> | % m.30
  \time 4/4 R1\fermata | % m.31
  \time 7/8 gis'8->\sfz r8 ais8-> ais'8\mp cis'8->\sfz r8 ais8\mp | % m.32
  \time 9/8 cis'8->\sfz r8 dis'8-> cis'8\mp dis'8->\sfz r8 dis'8-> fis'8\mp fis'8 | % m.33
  \time 7/8 fis'8->\sfz r8 gis'8-> fis'8\mp ais'8->\sfz r8 gis'8\mp | % m.34
  \time 9/8 ais'8->\sfz r8 cis''8-> ais'8\mp cis''8->\sfz r8 cis''8-> dis''8\mp dis''8 | % m.35
  \time 7/8 dis''8->\sfz r8 fis''8-> dis''8\mp fis''8->\sfz r8 fis''8\mp | % m.36
  \time 9/8 fis'8->\sfz r8 ais'8-> gis'8\mp ais'8->\sfz r8 ais8-> ais8\mp cis'8 | % m.37
  \time 7/8 ais8->\sfz r8 dis'8-> cis'8\mp dis'8->\sfz r8 dis'8\mp | % m.38
  \time 9/8 dis'8->\sfz r8 fis'8-> dis'8\mp fis'8->\sfz r8 gis'8-> gis'8\mp ais'8 | % m.39
  \time 7/8 gis'8->\sfz r8 ais'8-> ais'8\mp cis''8->\sfz r8 ais'8\mp | % m.40
  \time 9/8 cis''8->\sfz r8 dis''8-> cis''8\mp dis''8->\sfz r8 dis''8-> fis''8\mp fis''8 | % m.41
  \time 7/8 fis''8->\sfz r8 gis'8-> fis'8\mp ais'8->\sfz r8 gis'8\mp | % m.42
  \time 9/8 ais'8->\sfz r8 cis'8-> ais8\mp cis'8->\sfz r8 cis'8-> dis'8\mp dis'8 | % m.43
  dis'8-> r8 fis'8-> dis'8 fis'8-> r8 fis'8-> gis'8 r8 | % m.44
  gis'8-> gis'8 ais'8-> r8 ais'8-> ais'8 ais'8-> r8 r8 | % m.45
  \time 7/8 cis''8->\mf cis''8 dis''8-> r8 dis''8-> fis''8 r8 | % m.46
  dis''8-> fis''8 fis''8-> r8 gis'8-> ais'8 gis'8 | % m.47
  \time 5/8 gis'8->\f r8 cis'8-> ais8 r8 | % m.48
  ais8-> cis'8 dis'8-> r8 r8 | % m.49
  \time 4/8 dis'''8->\ff dis'''8 cis'''8-> r8 | % m.50
  \time 3/8 cis'''8->\fff cis'''8 r8 | % m.51
  \time 2/8 cis'''8-> cis'''8 | % m.52
  \time 4/8 cis'''8->\ffff cis'''8-> cis'''8-> cis'''8-> | % m.53
  cis'''8-> cis'''8-> dis'''8-> dis'''8-> | % m.54
  dis'''8-> cis'''8-> cis'''8-> cis'''8-> | % m.55
  \time 4/4 R1\fermata | % m.56
  \time 7/8 dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 r8 | % m.57
  \time 9/8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8\mf | % m.58
  \time 7/8 dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 r8 | % m.59
  \time 9/8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8\mf | % m.60
  \time 7/8 dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 r8 | % m.61
  \time 9/8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8\mf | % m.62
  \time 7/8 dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 r8 | % m.63
  \time 9/8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8\mf | % m.64
  dis'''8->\mp r8 dis'''8-> dis'''8 dis'''8-> r8 dis'''8-> dis'''8 dis'''8 | % m.65
  dis'''8-> r8 dis'''8-> dis'''8 dis'''8-> r8 dis'''8-> dis'''8 r8 | % m.66
  \time 7/8 dis'''8->\mf dis'''8 dis'''8-> r8 dis'''8-> dis'''8 dis'''8 | % m.67
  \time 5/8 dis'''8->\f r8 dis'''8-> dis'''8 r8 | % m.68
  \time 4/8 cis'''8->\ff cis'''8 cis'''8-> r8 | % m.69
  \time 3/8 cis'''8->\fff cis'''8 cis'''8 | % m.70
  \time 2/8 cis'''8-> r8 | % m.71
  \time 4/8 cis'''8->\ffff dis'''8-> cis'''8-> dis'''8-> | % m.72
  cis'''8-> cis'''8-> cis'''8-> cis'''8-> | % m.73
  cis'''8-> cis'''8-> cis'''8-> cis'''8-> | % m.74
  \time 4/4 R1\fermata | % m.75
  \time 7/8 fis'8->\sfz fis'8\f gis'8->\sfz r8 ais'8-> ais'8\f r8 | % m.76
  \time 9/8 ais'8->\sfz ais'8\f cis''8->\sfz r8 cis''8-> cis''8\f cis''8->\sfz r8 r8 | % m.77
  \time 7/8 dis''8-> dis''8\f fis''8->\sfz r8 fis''8-> gis''8\f r8 | % m.78
  \time 9/8 fis'8->\sfz gis'8\f ais'8->\sfz r8 ais'8-> ais8\f ais8->\sfz r8 r8 | % m.79
  \time 7/8 ais8-> cis'8\f dis'8->\sfz r8 dis'8-> dis'8\f r8 | % m.80
  \time 9/8 dis'8->\sfz dis'8\f fis'8->\sfz r8 fis'8-> gis'8\f gis'8->\sfz r8 r8 | % m.81
  gis'8->\mp ais'8 ais'8-> r8 ais'8-> cis''8 cis''8-> r8 dis''8 | % m.82
  cis''8-> r8 dis''8-> dis''8 dis''8-> r8 fis''8-> fis''8 gis''8 | % m.83
  \time 7/8 fis'8->\mf r8 ais'8-> gis'8 ais8-> r8 ais'8 | % m.84
  \time 5/8 ais8->\f r8 dis'8-> cis'8 cis'8 | % m.85
  \time 4/8 cis'''8->\ff r8 dis'''8-> dis'''8 | % m.86
  \time 3/8 dis'''8->\fff r8 cis'''8 | % m.87
  \time 2/8 cis'''8-> r8 | % m.88
  \time 4/8 cis'''8->\ffff cis'''8-> cis'''8-> cis'''8-> | % m.89
  cis'''8-> cis'''8-> dis'''8-> cis'''8-> | % m.90
  dis'''8-> dis'''8-> cis'''8-> cis'''8-> | % m.91
  c'''8->\fffff c'''8-> c'''8-> c'''8-> | % m.92
  c'''8-> c'''8-> c'''8-> c'''8-> | % m.93
  c'''8-> c'''8-> c'''8-> c'''8-> | % m.94
  c'''8-> c'''8-> c'''8-> c'''8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Clarinets in Bb 1-2"
    shortInstrumentName = "Cl. (Bb)"
    midiInstrument = "clarinet"
  } {
  \clef treble
  \transposition bes
  \time 7/8 f'8->\sfz gis'8\pp ais'8->\sfz r8 ais'8-> c''8\pp r8 | % m.1
  \time 9/8 ais'8->\sfz c''8\pp c''8->\sfz r8 c''8-> c''8\pp c''8->\sfz r8 r8 | % m.2
  \time 7/8 dis'8-> f'8\pp f'8->\sfz r8 gis'8-> gis'8\pp r8 | % m.3
  \time 9/8 gis'8->\sfz gis'8\pp ais'8->\sfz r8 ais'8-> c''8\pp c'8->\sfz r8 r8 | % m.4
  \time 7/8 c'8-> c'8\pp dis'8->\sfz r8 f'8-> f'8\pp r8 | % m.5
  \time 9/8 f'8->\sfz f'8\pp gis'8->\sfz r8 gis'8-> gis'8\pp gis'8->\sfz r8 r8 | % m.6
  \time 7/8 ais'8-> ais'8\pp c''8->\sfz r8 c''8-> c''8\pp r8 | % m.7
  \time 9/8 c''8->\sfz c''8\pp f'8->\sfz r8 f'8-> f'8\pp f'8->\sfz r8 r8 | % m.8
  \time 7/8 f'8-> gis'8\pp ais'8->\sfz r8 ais'8-> c''8\pp r8 | % m.9
  \time 9/8 ais'8->\sfz c''8\pp c'8->\sfz r8 c'8-> dis'8\pp dis'8->\sfz r8 r8 | % m.10
  \time 7/8 dis'8-> f'8\pp f'8->\sfz r8 gis'8-> gis'8\pp r8 | % m.11
  \time 9/8 gis'8->\sfz gis'8\pp ais'8->\sfz r8 ais'8-> c''8\pp c''8->\sfz r8 r8 | % m.12
  \time 7/8 c''8-> c''8\pp dis'8->\sfz r8 f'8-> f'8\pp r8 | % m.13
  \time 9/8 f'8->\sfz f'8\pp gis'8->\sfz r8 gis'8-> gis'8\pp gis'8->\sfz r8 r8 | % m.14
  \time 7/8 ais'8-> ais'8\pp c''8->\sfz r8 c'8-> dis'8\pp r8 | % m.15
  \time 9/8 c'8->\sfz dis'8\pp f'8->\sfz r8 f'8-> f'8\pp f'8->\sfz r8 r8 | % m.16
  f'8->\mp gis'8 ais'8-> r8 ais'8-> ais'8 ais'8-> r8 c''8 | % m.17
  c''8-> r8 c''8-> c''8 c''8-> r8 dis'8-> f'8 f'8 | % m.18
  \time 7/8 f'8->\mf r8 gis'8-> f'8 gis'8-> r8 gis'8 | % m.19
  gis'8-> r8 c''8-> ais'8 c'8-> r8 r8 | % m.20
  \time 5/8 c'8->\f c'8 f'8-> r8 dis'8 | % m.21
  dis'8-> r8 gis'8-> f'8 f'8 | % m.22
  \time 4/8 f'''8->\ff r8 dis'''8-> f'''8 | % m.23
  dis'''8-> r8 dis'''8-> dis'''8 | % m.24
  \time 3/8 dis'''8->\fff r8 dis'''8 | % m.25
  dis'''8-> r8 r8 | % m.26
  \time 2/8 dis'''8-> dis'''8 | % m.27
  \time 4/8 dis'''8->\ffff f'''8-> f'''8-> f'''8-> | % m.28
  f'''8-> dis'''8-> dis'''8-> dis'''8-> | % m.29
  dis'''8-> dis'''8-> dis'''8-> dis'''8-> | % m.30
  \time 4/4 R1\fermata | % m.31
  \time 7/8 c'8->\sfz r8 f'8-> dis'8\mp f'8->\sfz r8 f'8\mp | % m.32
  \time 9/8 f'8->\sfz r8 gis'8-> f'8\mp gis'8->\sfz r8 ais'8-> ais'8\mp c''8 | % m.33
  \time 7/8 ais'8->\sfz r8 c''8-> c''8\mp dis''8->\sfz r8 c''8\mp | % m.34
  \time 9/8 dis''8->\sfz r8 f''8-> dis''8\mp f''8->\sfz r8 f''8-> gis''8\mp gis''8 | % m.35
  \time 7/8 gis''8->\sfz r8 ais'8-> gis''8\mp c''8->\sfz r8 ais'8\mp | % m.36
  \time 9/8 c'8->\sfz r8 dis'8-> c'8\mp dis'8->\sfz r8 dis'8-> f'8\mp f'8 | % m.37
  \time 7/8 f'8->\sfz r8 gis'8-> f'8\mp gis'8->\sfz r8 gis'8\mp | % m.38
  \time 9/8 gis'8->\sfz r8 c''8-> ais'8\mp c''8->\sfz r8 c''8-> c''8\mp dis''8 | % m.39
  \time 7/8 c''8->\sfz r8 f''8-> dis''8\mp f''8->\sfz r8 f''8\mp | % m.40
  \time 9/8 f''8->\sfz r8 gis''8-> f''8\mp gis''8->\sfz r8 gis''8-> ais'8\mp c''8 | % m.41
  \time 7/8 ais'8->\sfz r8 c'8-> c'8\mp dis'8->\sfz r8 c'8\mp | % m.42
  \time 9/8 dis'8->\sfz r8 f'8-> dis'8\mp f'8->\sfz r8 f'8-> gis'8\mp gis'8 | % m.43
  gis'8-> r8 ais'8-> gis'8 ais'8-> r8 c''8-> c''8 r8 | % m.44
  c''8-> c''8 dis''8-> r8 dis''8-> f''8 f''8-> r8 r8 | % m.45
  \time 7/8 f''8->\mf f''8 gis''8-> r8 gis''8-> ais'8 r8 | % m.46
  gis''8-> ais'8 c''8-> r8 c'8-> dis'8 c'8 | % m.47
  \time 5/8 c'8->\f r8 f'8-> dis'8 r8 | % m.48
  f'8-> f'8 gis'8-> r8 r8 | % m.49
  \time 4/8 f'''8->\ff dis'''8 dis'''8-> r8 | % m.50
  \time 3/8 dis'''8->\fff dis'''8 r8 | % m.51
  \time 2/8 dis'''8-> dis'''8 | % m.52
  \time 4/8 dis'''8->\ffff dis'''8-> f'''8-> dis'''8-> | % m.53
  f'''8-> f'''8-> dis'''8-> f'''8-> | % m.54
  dis'''8-> dis'''8-> dis'''8-> dis'''8-> | % m.55
  \time 4/4 R1\fermata | % m.56
  \time 7/8 f'''8->\sfz r8 f'''8-> f'''8\mf f'''8->\sfz r8 r8 | % m.57
  \time 9/8 f'''8-> f'''8\mf f'''8->\sfz r8 f'''8-> f'''8\mf f'''8->\sfz r8 f'''8\mf | % m.58
  \time 7/8 f'''8->\sfz r8 f'''8-> f'''8\mf f'''8->\sfz r8 r8 | % m.59
  \time 9/8 f'''8-> f'''8\mf f'''8->\sfz r8 f'''8-> f'''8\mf f'''8->\sfz r8 f'''8\mf | % m.60
  \time 7/8 f'''8->\sfz r8 f'''8-> f'''8\mf f'''8->\sfz r8 r8 | % m.61
  \time 9/8 f'''8-> f'''8\mf f'''8->\sfz r8 f'''8-> f'''8\mf f'''8->\sfz r8 f'''8\mf | % m.62
  \time 7/8 f'''8->\sfz r8 f'''8-> f'''8\mf f'''8->\sfz r8 r8 | % m.63
  \time 9/8 f'''8-> f'''8\mf f'''8->\sfz r8 f'''8-> f'''8\mf f'''8->\sfz r8 f'''8\mf | % m.64
  f'''8->\mp r8 f'''8-> f'''8 f'''8-> r8 f'''8-> f'''8 f'''8 | % m.65
  f'''8-> r8 f'''8-> f'''8 f'''8-> r8 f'''8-> f'''8 r8 | % m.66
  \time 7/8 f'''8->\mf f'''8 f'''8-> r8 f'''8-> f'''8 f'''8 | % m.67
  \time 5/8 f'''8->\f r8 f'''8-> f'''8 r8 | % m.68
  \time 4/8 dis'''8->\ff dis'''8 f'''8-> r8 | % m.69
  \time 3/8 f'''8->\fff f'''8 f'''8 | % m.70
  \time 2/8 f'''8-> r8 | % m.71
  \time 4/8 f'''8->\ffff dis'''8-> dis'''8-> dis'''8-> | % m.72
  dis'''8-> dis'''8-> dis'''8-> dis'''8-> | % m.73
  dis'''8-> f'''8-> f'''8-> f'''8-> | % m.74
  \time 4/4 R1\fermata | % m.75
  \time 7/8 ais'8->\sfz c''8\f c''8->\sfz r8 dis''8-> dis''8\f r8 | % m.76
  \time 9/8 dis''8->\sfz dis''8\f f''8->\sfz r8 f''8-> f''8\f f''8->\sfz r8 r8 | % m.77
  \time 7/8 gis''8-> gis''8\f ais''8->\sfz r8 c'''8-> c'''8\f r8 | % m.78
  \time 9/8 c'8->\sfz c'8\f dis'8->\sfz r8 dis'8-> dis'8\f dis'8->\sfz r8 r8 | % m.79
  \time 7/8 f'8-> f'8\f gis'8->\sfz r8 gis'8-> ais'8\f r8 | % m.80
  \time 9/8 gis'8->\sfz ais'8\f c''8->\sfz r8 c''8-> c''8\f c''8->\sfz r8 r8 | % m.81
  c''8->\mp dis''8 f''8-> r8 f''8-> f''8 f''8-> r8 gis''8 | % m.82
  f''8-> r8 ais''8-> gis''8 ais''8-> r8 ais''8-> c'''8 c'''8 | % m.83
  \time 7/8 c'8->\mf r8 dis'8-> c'8 dis'8-> r8 dis'8 | % m.84
  \time 5/8 dis'8->\f r8 gis'8-> f'8 f'8 | % m.85
  \time 4/8 f'''8->\ff r8 dis'''8-> f'''8 | % m.86
  \time 3/8 dis'''8->\fff r8 dis'''8 | % m.87
  \time 2/8 dis'''8-> r8 | % m.88
  \time 4/8 dis'''8->\ffff dis'''8-> dis'''8-> dis'''8-> | % m.89
  dis'''8-> f'''8-> f'''8-> f'''8-> | % m.90
  f'''8-> dis'''8-> dis'''8-> dis'''8-> | % m.91
  d'''8->\fffff d'''8-> d'''8-> d'''8-> | % m.92
  d'''8-> d'''8-> d'''8-> d'''8-> | % m.93
  d'''8-> d'''8-> d'''8-> d'''8-> | % m.94
  d'''8-> d'''8-> d'''8-> d'''8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Bassoons 1-2"
    shortInstrumentName = "Bsn. 1-2"
    midiInstrument = "bassoon"
  } {
  \clef bass
  \time 7/8 c,2..\pppp\< | % m.1
  \time 9/8 d,2.~ d,4. | % m.2
  \time 7/8 e,2..\mf | % m.3
  \time 9/8 f,2.~ f,4. | % m.4
  \time 7/8 g,2.. | % m.5
  \time 9/8 as,2.~ as,4. | % m.6
  \time 7/8 bes,2.. | % m.7
  \time 9/8 b,2.~ b,4. | % m.8
  \time 7/8 des2.. | % m.9
  \time 9/8 d2.~ d4. | % m.10
  \time 7/8 es2.. | % m.11
  \time 9/8 f2.~ f4. | % m.12
  \time 7/8 ges2.. | % m.13
  \time 9/8 as2.~ as4. | % m.14
  \time 7/8 a2.. | % m.15
  \time 9/8 b2.~ b4. | % m.16
  c'2.~ c'4. | % m.17
  d'2.~ d'4. | % m.18
  \time 7/8 es'2..\mf\> | % m.19
  f'2..\pppp^"al niente" | % m.20
  \time 5/8 b,,2\pppp\<~ b,,8 | % m.21
  b,,2~ b,,8 | % m.22
  \time 4/8 g,2\ff | % m.23
  a,2 | % m.24
  \time 3/8 b,4.\fff | % m.25
  bes,,4. | % m.26
  \time 2/8 c,4 | % m.27
  \time 4/8 des,2\ffff | % m.28
  es,2 | % m.29
  f,2 | % m.30
  \time 4/4 R1\fermata | % m.31
  \time 7/8 f2..\mf | % m.32
  \time 9/8 ges2.~ ges4. | % m.33
  \time 7/8 as2.. | % m.34
  \time 9/8 a2.~ a4. | % m.35
  \time 7/8 b2.. | % m.36
  \time 9/8 c'2.~ c'4. | % m.37
  \time 7/8 d'2.. | % m.38
  \time 9/8 es'2.\mf\>~ es'4. | % m.39
  \time 7/8 f'2..\pppp^"al niente" | % m.40
  \time 9/8 b,,2.\pppp\<~ b,,4. | % m.41
  \time 7/8 b,,2.. | % m.42
  \time 9/8 des,2.~ des,4. | % m.43
  es,2.\mf~ es,4. | % m.44
  e,2.~ e,4. | % m.45
  \time 7/8 ges,2.. | % m.46
  g,2.. | % m.47
  \time 5/8 a,2~ a,8 | % m.48
  bes,2~ bes,8 | % m.49
  \time 4/8 a,2\ff | % m.50
  \time 3/8 b,4.\fff | % m.51
  \time 2/8 bes,,4 | % m.52
  \time 4/8 b,,2\ffff | % m.53
  des,2 | % m.54
  es,2 | % m.55
  \time 4/4 R1\fermata | % m.56
  \time 7/8 c,2..\mf | % m.57
  \time 9/8 des,2.~ des,4. | % m.58
  \time 7/8 es,2..\mf\> | % m.59
  \time 9/8 e,2.\pppp^"al niente"~ e,4. | % m.60
  \time 7/8 b,,2..\pppp\< | % m.61
  \time 9/8 f,2.~ f,4. | % m.62
  \time 7/8 des,2.. | % m.63
  \time 9/8 es,2.\mf~ es,4. | % m.64
  e,2.~ e,4. | % m.65
  c,2.~ c,4. | % m.66
  \time 7/8 des,2.. | % m.67
  \time 5/8 es,2~ es,8 | % m.68
  \time 4/8 c2\ff | % m.69
  \time 3/8 b,,4.\fff | % m.70
  \time 2/8 des,4 | % m.71
  \time 4/8 es,2\ffff | % m.72
  f,2 | % m.73
  ges,2 | % m.74
  \time 4/4 R1\fermata | % m.75
  \time 7/8 bes2..\mf | % m.76
  \time 9/8 c'2.~ c'4. | % m.77
  \time 7/8 des'2.. | % m.78
  \time 9/8 es'2.\mf\>~ es'4. | % m.79
  \time 7/8 e'2..\pppp^"al niente" | % m.80
  \time 9/8 b,,2.\pppp\<~ b,,4. | % m.81
  b,,2.~ b,,4. | % m.82
  des,2.~ des,4. | % m.83
  \time 7/8 es,2..\mf | % m.84
  \time 5/8 e,2~ e,8 | % m.85
  \time 4/8 c2\ff | % m.86
  \time 3/8 b,,4.\fff | % m.87
  \time 2/8 des,4 | % m.88
  \time 4/8 es,2\ffff | % m.89
  f,2 | % m.90
  g,2 | % m.91
  c,8->\fffff c,8-> c,8-> c,8-> | % m.92
  c,8-> c,8-> c,8-> c,8-> | % m.93
  c,8-> c,8-> c,8-> c,8-> | % m.94
  c,8-> c,8-> c,8-> c,8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Contrabassoon"
    shortInstrumentName = "Cbsn."
    midiInstrument = "bassoon"
  } {
  \clef bass
  \time 7/8 c,,2..\pppp\< | % m.1
  \time 9/8 d,,2.~ d,,4. | % m.2
  \time 7/8 es,,2.. | % m.3
  \time 9/8 f,,2.\mf~ f,,4. | % m.4
  \time 7/8 g,,2.. | % m.5
  \time 9/8 as,,2.~ as,,4. | % m.6
  \time 7/8 a,,2.. | % m.7
  \time 9/8 bes,,2.~ bes,,4. | % m.8
  \time 7/8 c,2.. | % m.9
  \time 9/8 des,2.~ des,4. | % m.10
  \time 7/8 d,2.. | % m.11
  \time 9/8 e,2.~ e,4. | % m.12
  \time 7/8 f,2.. | % m.13
  \time 9/8 ges,2.~ ges,4. | % m.14
  \time 7/8 as,2.. | % m.15
  \time 9/8 a,2.~ a,4. | % m.16
  bes,2.~ bes,4. | % m.17
  b,2.~ b,4. | % m.18
  \time 7/8 des2..\mf\> | % m.19
  d2..\pppp^"al niente" | % m.20
  \time 5/8 des,,2\pppp\<~ des,,8 | % m.21
  des,,2~ des,,8 | % m.22
  \time 4/8 c,,2\ff | % m.23
  es,,2 | % m.24
  \time 3/8 f,,4.\fff | % m.25
  g,,4. | % m.26
  \time 2/8 bes,,4 | % m.27
  \time 4/8 c,2\ffff | % m.28
  es,2 | % m.29
  f,2 | % m.30
  \time 4/4 R1\fermata | % m.31
  \time 7/8 f,2..\mf | % m.32
  \time 9/8 ges,2.~ ges,4. | % m.33
  \time 7/8 g,2.. | % m.34
  \time 9/8 as,2.~ as,4. | % m.35
  \time 7/8 bes,2.. | % m.36
  \time 9/8 b,2.~ b,4. | % m.37
  \time 7/8 c2.. | % m.38
  \time 9/8 d2.\mf\>~ d4. | % m.39
  \time 7/8 es2..\pppp^"al niente" | % m.40
  \time 9/8 des,,2.\pppp\<~ des,,4. | % m.41
  \time 7/8 des,,2.. | % m.42
  \time 9/8 es,,2.~ es,,4. | % m.43
  e,,2.\mf~ e,,4. | % m.44
  ges,,2.~ ges,,4. | % m.45
  \time 7/8 g,,2.. | % m.46
  as,,2.. | % m.47
  \time 5/8 bes,,2~ bes,,8 | % m.48
  b,,2~ b,,8 | % m.49
  \time 4/8 bes,,2\ff | % m.50
  \time 3/8 des,4.\fff | % m.51
  \time 2/8 es,4 | % m.52
  \time 4/8 f,2\ffff | % m.53
  as,2 | % m.54
  bes,2 | % m.55
  \time 4/4 R1\fermata | % m.56
  \time 7/8 f,2..\mf | % m.57
  \time 9/8 c,2.~ c,4. | % m.58
  \time 7/8 des,2..\mf\> | % m.59
  \time 9/8 es,2.\pppp^"al niente"~ es,4. | % m.60
  \time 7/8 des,,2..\pppp\< | % m.61
  \time 9/8 des,2.~ des,4. | % m.62
  \time 7/8 es,2.. | % m.63
  \time 9/8 e,2.\mf~ e,4. | % m.64
  c,2.~ c,4. | % m.65
  des,2.~ des,4. | % m.66
  \time 7/8 d,2.. | % m.67
  \time 5/8 e,2~ e,8 | % m.68
  \time 4/8 es,,2\ff | % m.69
  \time 3/8 f,,4.\fff | % m.70
  \time 2/8 as,,4 | % m.71
  \time 4/8 bes,,2\ffff | % m.72
  des,2 | % m.73
  es,2 | % m.74
  \time 4/4 R1\fermata | % m.75
  \time 7/8 a,2..\mf | % m.76
  \time 9/8 b,2.~ b,4. | % m.77
  \time 7/8 c2.. | % m.78
  \time 9/8 des2.\mf\>~ des4. | % m.79
  \time 7/8 es2..\pppp^"al niente" | % m.80
  \time 9/8 des,,2.\pppp\<~ des,,4. | % m.81
  des,,2.~ des,,4. | % m.82
  es,,2.~ es,,4. | % m.83
  \time 7/8 e,,2..\mf | % m.84
  \time 5/8 ges,,2~ ges,,8 | % m.85
  \time 4/8 f,2\ff | % m.86
  \time 3/8 g,4.\fff | % m.87
  \time 2/8 bes,4 | % m.88
  \time 4/8 c2\ffff | % m.89
  d,,2 | % m.90
  e,,2 | % m.91
  c,,8->\fffff c,,8-> c,,8-> c,,8-> | % m.92
  c,,8-> c,,8-> c,,8-> c,,8-> | % m.93
  c,,8-> c,,8-> c,,8-> c,,8-> | % m.94
  c,,8-> c,,8-> c,,8-> c,,8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Horns in F 1-2"
    shortInstrumentName = "Hn. 1-2"
    midiInstrument = "french horn"
  } {
  \clef treble
  \transposition f
  \time 7/8 e'2..\mf | % m.1
  \time 9/8 fis'2.~ fis'4. | % m.2
  \time 7/8 g'2.. | % m.3
  \time 9/8 a'2.~ a'4. | % m.4
  \time 7/8 b'2.. | % m.5
  \time 9/8 c''2.~ c''4. | % m.6
  \time 7/8 d''2.. | % m.7
  \time 9/8 e''2.~ e''4. | % m.8
  \time 7/8 f''2.. | % m.9
  \time 9/8 g''2.\mf\>~ g''4. | % m.10
  \time 7/8 a''2..\pppp^"al niente" | % m.11
  \time 9/8 cis2.\pppp\<~ cis4. | % m.12
  \time 7/8 cis2.. | % m.13
  \time 9/8 dis2.~ dis4. | % m.14
  \time 7/8 f2..\mf | % m.15
  \time 9/8 g2.~ g4. | % m.16
  a2.~ a4. | % m.17
  ais2.~ ais4. | % m.18
  \time 7/8 c'2.. | % m.19
  cis'2.. | % m.20
  \time 5/8 dis'2~ dis'8 | % m.21
  f'2~ f'8 | % m.22
  \time 4/8 dis2\ff | % m.23
  e2 | % m.24
  \time 3/8 f4.\fff | % m.25
  g4. | % m.26
  \time 2/8 c4 | % m.27
  \time 4/8 d2\ffff | % m.28
  dis2 | % m.29
  f2 | % m.30
  \time 4/4 R1\fermata | % m.31
  \time 7/8 c'''2..\mf\> | % m.32
  \time 9/8 b''2.\pppp^"al niente"~ b''4. | % m.33
  \time 7/8 cis2..\pppp\< | % m.34
  \time 9/8 cis2.~ cis4. | % m.35
  \time 7/8 dis2.. | % m.36
  \time 9/8 f2.\mf~ f4. | % m.37
  \time 7/8 g2.. | % m.38
  \time 9/8 a2.~ a4. | % m.39
  \time 7/8 ais2.. | % m.40
  \time 9/8 c'2.~ c'4. | % m.41
  \time 7/8 cis'2.. | % m.42
  \time 9/8 dis'2.~ dis'4. | % m.43
  f'2.~ f'4. | % m.44
  fis'2.~ fis'4. | % m.45
  \time 7/8 gis'2.. | % m.46
  ais'2.. | % m.47
  \time 5/8 b'2~ b'8 | % m.48
  cis''2~ cis''8 | % m.49
  \time 4/8 g2\ff | % m.50
  \time 3/8 cis4.\fff | % m.51
  \time 2/8 d4 | % m.52
  \time 4/8 dis2\ffff | % m.53
  f2 | % m.54
  g2 | % m.55
  \time 4/4 R1\fermata | % m.56
  \time 7/8 c2..\pppp\< | % m.57
  \time 9/8 c2.\mf~ c4. | % m.58
  \time 7/8 c2.. | % m.59
  \time 9/8 c2.~ c4. | % m.60
  \time 7/8 c2.. | % m.61
  \time 9/8 c2.~ c4. | % m.62
  \time 7/8 c2.. | % m.63
  \time 9/8 c2.~ c4. | % m.64
  c2.~ c4. | % m.65
  c2.~ c4. | % m.66
  \time 7/8 c2.. | % m.67
  \time 5/8 c2~ c8 | % m.68
  \time 4/8 d2\ff | % m.69
  \time 3/8 dis4.\fff | % m.70
  \time 2/8 e4 | % m.71
  \time 4/8 fis2\ffff | % m.72
  g2 | % m.73
  cis2 | % m.74
  \time 4/4 R1\fermata | % m.75
  \time 7/8 c2..\pppp\< | % m.76
  \time 9/8 dis2.~ dis4. | % m.77
  \time 7/8 f2.. | % m.78
  \time 9/8 g2.\mf~ g4. | % m.79
  \time 7/8 gis2.. | % m.80
  \time 9/8 ais2.~ ais4. | % m.81
  c'2.~ c'4. | % m.82
  cis'2.~ cis'4. | % m.83
  \time 7/8 dis'2.. | % m.84
  \time 5/8 f'2~ f'8 | % m.85
  \time 4/8 d2\ff | % m.86
  \time 3/8 dis4.\fff | % m.87
  \time 2/8 e4 | % m.88
  \time 4/8 fis2\ffff | % m.89
  g2 | % m.90
  cis2 | % m.91
  g8->\fffff g8-> g8-> g8-> | % m.92
  g8-> g8-> g8-> g8-> | % m.93
  g8-> g8-> g8-> g8-> | % m.94
  g8-> g8-> g8-> g8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Horns in F 3-4"
    shortInstrumentName = "Hn. 3-4"
    midiInstrument = "french horn"
  } {
  \clef treble
  \transposition f
  \time 7/8 e2..\mf | % m.1
  \time 9/8 f2.~ f4. | % m.2
  \time 7/8 g2.. | % m.3
  \time 9/8 gis2.~ gis4. | % m.4
  \time 7/8 a2.. | % m.5
  \time 9/8 ais2.~ ais4. | % m.6
  \time 7/8 c'2.. | % m.7
  \time 9/8 cis'2.~ cis'4. | % m.8
  \time 7/8 d'2.. | % m.9
  \time 9/8 e'2.~ e'4. | % m.10
  \time 7/8 f'2.. | % m.11
  \time 9/8 fis'2.~ fis'4. | % m.12
  \time 7/8 g'2.. | % m.13
  \time 9/8 a'2.~ a'4. | % m.14
  \time 7/8 ais'2.. | % m.15
  \time 9/8 b'2.~ b'4. | % m.16
  c''2.\mf\>~ c''4. | % m.17
  d''2.\pppp^"al niente"~ d''4. | % m.18
  \time 7/8 cis2..\pppp\< | % m.19
  cis2.. | % m.20
  \time 5/8 dis2~ dis8 | % m.21
  e2\mf~ e8 | % m.22
  \time 4/8 c2\ff | % m.23
  d2 | % m.24
  \time 3/8 dis4.\fff | % m.25
  f4. | % m.26
  \time 2/8 fis4 | % m.27
  \time 4/8 g2\ffff | % m.28
  cis2 | % m.29
  d2 | % m.30
  \time 4/4 R1\fermata | % m.31
  \time 7/8 g'2..\mf | % m.32
  \time 9/8 gis'2.~ gis'4. | % m.33
  \time 7/8 a'2.. | % m.34
  \time 9/8 b'2.~ b'4. | % m.35
  \time 7/8 c''2..\mf\> | % m.36
  \time 9/8 cis''2.\pppp^"al niente"~ cis''4. | % m.37
  \time 7/8 cis2..\pppp\< | % m.38
  \time 9/8 cis2.~ cis4. | % m.39
  \time 7/8 dis2.. | % m.40
  \time 9/8 e2.\mf~ e4. | % m.41
  \time 7/8 f2.. | % m.42
  \time 9/8 g2.~ g4. | % m.43
  gis2.~ gis4. | % m.44
  a2.~ a4. | % m.45
  \time 7/8 ais2.. | % m.46
  c'2.. | % m.47
  \time 5/8 cis'2~ cis'8 | % m.48
  d'2~ d'8 | % m.49
  \time 4/8 fis2\ff | % m.50
  \time 3/8 g4.\fff | % m.51
  \time 2/8 cis4 | % m.52
  \time 4/8 d2\ffff | % m.53
  e2 | % m.54
  f2 | % m.55
  \time 4/4 R1\fermata | % m.56
  \time 7/8 c2..\mf\> | % m.57
  \time 9/8 c2.\pppp^"al niente"~ c4. | % m.58
  \time 7/8 cis2..\pppp\< | % m.59
  \time 9/8 c2.~ c4. | % m.60
  \time 7/8 c2.. | % m.61
  \time 9/8 c2.\mf~ c4. | % m.62
  \time 7/8 c2.. | % m.63
  \time 9/8 c2.~ c4. | % m.64
  c2.~ c4. | % m.65
  c2.~ c4. | % m.66
  \time 7/8 c2.. | % m.67
  \time 5/8 c2~ c8 | % m.68
  \time 4/8 c2\ff | % m.69
  \time 3/8 d4.\fff | % m.70
  \time 2/8 dis4 | % m.71
  \time 4/8 f2\ffff | % m.72
  fis2 | % m.73
  g2 | % m.74
  \time 4/4 R1\fermata | % m.75
  \time 7/8 b'2..\mf | % m.76
  \time 9/8 c''2.\mf\>~ c''4. | % m.77
  \time 7/8 d''2..\pppp^"al niente" | % m.78
  \time 9/8 cis2.\pppp\<~ cis4. | % m.79
  \time 7/8 cis2.. | % m.80
  \time 9/8 dis2.~ dis4. | % m.81
  e2.\mf~ e4. | % m.82
  f2.~ f4. | % m.83
  \time 7/8 g2.. | % m.84
  \time 5/8 gis2~ gis8 | % m.85
  \time 4/8 c2\ff | % m.86
  \time 3/8 d4.\fff | % m.87
  \time 2/8 dis4 | % m.88
  \time 4/8 f2\ffff | % m.89
  fis2 | % m.90
  g2 | % m.91
  g8->\fffff g8-> g8-> g8-> | % m.92
  g8-> g8-> g8-> g8-> | % m.93
  g8-> g8-> g8-> g8-> | % m.94
  g8-> g8-> g8-> g8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Trombones 1-3"
    shortInstrumentName = "Tbn. 1-3"
    midiInstrument = "trombone"
  } {
  \clef bass
  \time 7/8 r2.. | % m.1
  \time 9/8 r2. r4. | % m.2
  \time 7/8 r2.. | % m.3
  \time 9/8 r2. r4. | % m.4
  \time 7/8 r2.. | % m.5
  \time 9/8 r2. r4. | % m.6
  \time 7/8 r2.. | % m.7
  \time 9/8 r2. r4. | % m.8
  \time 7/8 r2.. | % m.9
  \time 9/8 r2. r4. | % m.10
  \time 7/8 r2.. | % m.11
  \time 9/8 r2. r4. | % m.12
  \time 7/8 r2.. | % m.13
  \time 9/8 r2. r4. | % m.14
  \time 7/8 r2.. | % m.15
  \time 9/8 r2. r4. | % m.16
  r2. r4. | % m.17
  r2. r4. | % m.18
  \time 7/8 r2.. | % m.19
  r2.. | % m.20
  \time 5/8 r2 r8 | % m.21
  r2 r8 | % m.22
  \time 4/8 r2 | % m.23
  r2 | % m.24
  \time 3/8 r4. | % m.25
  r4. | % m.26
  \time 2/8 r4 | % m.27
  \time 4/8 r2 | % m.28
  r2 | % m.29
  r2 | % m.30
  \time 4/4 <des e g>2\ff\>\laissezVibrer~ <des e g>2\mp\fermata | % m.31
  \time 7/8 r2.. | % m.32
  \time 9/8 r2. r4. | % m.33
  \time 7/8 r2.. | % m.34
  \time 9/8 r2. r4. | % m.35
  \time 7/8 r2.. | % m.36
  \time 9/8 r2. r4. | % m.37
  \time 7/8 r2.. | % m.38
  \time 9/8 r2. r4. | % m.39
  \time 7/8 r2.. | % m.40
  \time 9/8 r2. r4. | % m.41
  \time 7/8 r2.. | % m.42
  \time 9/8 r2. r4. | % m.43
  r2. r4. | % m.44
  r2. r4. | % m.45
  \time 7/8 r2.. | % m.46
  r2.. | % m.47
  \time 5/8 r2 r8 | % m.48
  r2 r8 | % m.49
  \time 4/8 r2 | % m.50
  \time 3/8 r4. | % m.51
  \time 2/8 r4 | % m.52
  \time 4/8 r2 | % m.53
  r2 | % m.54
  r2 | % m.55
  \time 4/4 <des e g>2\ff\>\laissezVibrer~ <des e g>2\mp\fermata | % m.56
  \time 7/8 r2.. | % m.57
  \time 9/8 r2. r4. | % m.58
  \time 7/8 r2.. | % m.59
  \time 9/8 r2. r4. | % m.60
  \time 7/8 r2.. | % m.61
  \time 9/8 r2. r4. | % m.62
  \time 7/8 r2.. | % m.63
  \time 9/8 r2. r4. | % m.64
  r2. r4. | % m.65
  r2. r4. | % m.66
  \time 7/8 r2.. | % m.67
  \time 5/8 r2 r8 | % m.68
  \time 4/8 r2 | % m.69
  \time 3/8 r4. | % m.70
  \time 2/8 r4 | % m.71
  \time 4/8 r2 | % m.72
  r2 | % m.73
  r2 | % m.74
  \time 4/4 <des e g>2\ff\>\laissezVibrer~ <des e g>2\mp\fermata | % m.75
  \time 7/8 r2.. | % m.76
  \time 9/8 r2. r4. | % m.77
  \time 7/8 r2.. | % m.78
  \time 9/8 r2. r4. | % m.79
  \time 7/8 r2.. | % m.80
  \time 9/8 r2. r4. | % m.81
  r2. r4. | % m.82
  r2. r4. | % m.83
  \time 7/8 r2.. | % m.84
  \time 5/8 r2 r8 | % m.85
  \time 4/8 r2 | % m.86
  \time 3/8 r4. | % m.87
  \time 2/8 r4 | % m.88
  \time 4/8 r2 | % m.89
  r2 | % m.90
  r2 | % m.91
  c8->\fffff c8-> c8-> c8-> | % m.92
  c8-> c8-> c8-> c8-> | % m.93
  c8-> c8-> c8-> c8-> | % m.94
  c8-> c8-> c8-> c8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Tuba"
    shortInstrumentName = "Tba."
    midiInstrument = "tuba"
  } {
  \clef bass
  \time 7/8 r2.. | % m.1
  \time 9/8 r2. r4. | % m.2
  \time 7/8 r2.. | % m.3
  \time 9/8 r2. r4. | % m.4
  \time 7/8 r2.. | % m.5
  \time 9/8 r2. r4. | % m.6
  \time 7/8 r2.. | % m.7
  \time 9/8 r2. r4. | % m.8
  \time 7/8 r2.. | % m.9
  \time 9/8 r2. r4. | % m.10
  \time 7/8 r2.. | % m.11
  \time 9/8 r2. r4. | % m.12
  \time 7/8 r2.. | % m.13
  \time 9/8 r2. r4. | % m.14
  \time 7/8 r2.. | % m.15
  \time 9/8 r2. r4. | % m.16
  r2. r4. | % m.17
  r2. r4. | % m.18
  \time 7/8 r2.. | % m.19
  r2.. | % m.20
  \time 5/8 r2 r8 | % m.21
  r2 r8 | % m.22
  \time 4/8 r2 | % m.23
  r2 | % m.24
  \time 3/8 r4. | % m.25
  r4. | % m.26
  \time 2/8 r4 | % m.27
  \time 4/8 r2 | % m.28
  r2 | % m.29
  r2 | % m.30
  \time 4/4 <c, ges,>2\ff\>\laissezVibrer~ <c, ges,>2\mp\fermata | % m.31
  \time 7/8 r2.. | % m.32
  \time 9/8 r2. r4. | % m.33
  \time 7/8 r2.. | % m.34
  \time 9/8 r2. r4. | % m.35
  \time 7/8 r2.. | % m.36
  \time 9/8 r2. r4. | % m.37
  \time 7/8 r2.. | % m.38
  \time 9/8 r2. r4. | % m.39
  \time 7/8 r2.. | % m.40
  \time 9/8 r2. r4. | % m.41
  \time 7/8 r2.. | % m.42
  \time 9/8 r2. r4. | % m.43
  r2. r4. | % m.44
  r2. r4. | % m.45
  \time 7/8 r2.. | % m.46
  r2.. | % m.47
  \time 5/8 r2 r8 | % m.48
  r2 r8 | % m.49
  \time 4/8 r2 | % m.50
  \time 3/8 r4. | % m.51
  \time 2/8 r4 | % m.52
  \time 4/8 r2 | % m.53
  r2 | % m.54
  r2 | % m.55
  \time 4/4 <c, ges,>2\ff\>\laissezVibrer~ <c, ges,>2\mp\fermata | % m.56
  \time 7/8 r2.. | % m.57
  \time 9/8 r2. r4. | % m.58
  \time 7/8 r2.. | % m.59
  \time 9/8 r2. r4. | % m.60
  \time 7/8 r2.. | % m.61
  \time 9/8 r2. r4. | % m.62
  \time 7/8 r2.. | % m.63
  \time 9/8 r2. r4. | % m.64
  r2. r4. | % m.65
  r2. r4. | % m.66
  \time 7/8 r2.. | % m.67
  \time 5/8 r2 r8 | % m.68
  \time 4/8 r2 | % m.69
  \time 3/8 r4. | % m.70
  \time 2/8 r4 | % m.71
  \time 4/8 r2 | % m.72
  r2 | % m.73
  r2 | % m.74
  \time 4/4 <c, ges,>2\ff\>\laissezVibrer~ <c, ges,>2\mp\fermata | % m.75
  \time 7/8 r2.. | % m.76
  \time 9/8 r2. r4. | % m.77
  \time 7/8 r2.. | % m.78
  \time 9/8 r2. r4. | % m.79
  \time 7/8 r2.. | % m.80
  \time 9/8 r2. r4. | % m.81
  r2. r4. | % m.82
  r2. r4. | % m.83
  \time 7/8 r2.. | % m.84
  \time 5/8 r2 r8 | % m.85
  \time 4/8 r2 | % m.86
  \time 3/8 r4. | % m.87
  \time 2/8 r4 | % m.88
  \time 4/8 r2 | % m.89
  r2 | % m.90
  r2 | % m.91
  c,,8->\fffff c,,8-> c,,8-> c,,8-> | % m.92
  c,,8-> c,,8-> c,,8-> c,,8-> | % m.93
  c,,8-> c,,8-> c,,8-> c,,8-> | % m.94
  c,,8-> c,,8-> c,,8-> c,,8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Timpani"
    shortInstrumentName = "Timp."
    midiInstrument = "timpani"
  } {
  \clef bass
  \time 7/8 r2.. | % m.1
  \time 9/8 r2. r4. | % m.2
  \time 7/8 r2.. | % m.3
  \time 9/8 r2. r4. | % m.4
  \time 7/8 r2.. | % m.5
  \time 9/8 r2. r4. | % m.6
  \time 7/8 r2.. | % m.7
  \time 9/8 r2. r4. | % m.8
  \time 7/8 r2.. | % m.9
  \time 9/8 r2. r4. | % m.10
  \time 7/8 r2.. | % m.11
  \time 9/8 r2. r4. | % m.12
  \time 7/8 r2.. | % m.13
  \time 9/8 r2. r4. | % m.14
  \time 7/8 r2.. | % m.15
  \time 9/8 r2. r4. | % m.16
  r2. r4. | % m.17
  r2. r4. | % m.18
  \time 7/8 r2.. | % m.19
  r2.. | % m.20
  \time 5/8 r2 r8 | % m.21
  r2 r8 | % m.22
  \time 4/8 r2 | % m.23
  r2 | % m.24
  \time 3/8 r4. | % m.25
  r4. | % m.26
  \time 2/8 r4 | % m.27
  \time 4/8 r2 | % m.28
  r2 | % m.29
  r2 | % m.30
  \time 4/4 <g, des>2\ff\>\laissezVibrer~ <g, des>2\mp\fermata | % m.31
  \time 7/8 r2.. | % m.32
  \time 9/8 r2. r4. | % m.33
  \time 7/8 r2.. | % m.34
  \time 9/8 r2. r4. | % m.35
  \time 7/8 r2.. | % m.36
  \time 9/8 r2. r4. | % m.37
  \time 7/8 r2.. | % m.38
  \time 9/8 r2. r4. | % m.39
  \time 7/8 r2.. | % m.40
  \time 9/8 r2. r4. | % m.41
  \time 7/8 r2.. | % m.42
  \time 9/8 r2. r4. | % m.43
  r2. r4. | % m.44
  r2. r4. | % m.45
  \time 7/8 r2.. | % m.46
  r2.. | % m.47
  \time 5/8 r2 r8 | % m.48
  r2 r8 | % m.49
  \time 4/8 r2 | % m.50
  \time 3/8 r4. | % m.51
  \time 2/8 r4 | % m.52
  \time 4/8 r2 | % m.53
  r2 | % m.54
  r2 | % m.55
  \time 4/4 <g, des>2\ff\>\laissezVibrer~ <g, des>2\mp\fermata | % m.56
  \time 7/8 r2.. | % m.57
  \time 9/8 r2. r4. | % m.58
  \time 7/8 r2.. | % m.59
  \time 9/8 r2. r4. | % m.60
  \time 7/8 r2.. | % m.61
  \time 9/8 r2. r4. | % m.62
  \time 7/8 r2.. | % m.63
  \time 9/8 r2. r4. | % m.64
  r2. r4. | % m.65
  r2. r4. | % m.66
  \time 7/8 r2.. | % m.67
  \time 5/8 r2 r8 | % m.68
  \time 4/8 r2 | % m.69
  \time 3/8 r4. | % m.70
  \time 2/8 r4 | % m.71
  \time 4/8 r2 | % m.72
  r2 | % m.73
  r2 | % m.74
  \time 4/4 <g, des>2\ff\>\laissezVibrer~ <g, des>2\mp\fermata | % m.75
  \time 7/8 r2.. | % m.76
  \time 9/8 r2. r4. | % m.77
  \time 7/8 r2.. | % m.78
  \time 9/8 r2. r4. | % m.79
  \time 7/8 r2.. | % m.80
  \time 9/8 r2. r4. | % m.81
  r2. r4. | % m.82
  r2. r4. | % m.83
  \time 7/8 r2.. | % m.84
  \time 5/8 r2 r8 | % m.85
  \time 4/8 r2 | % m.86
  \time 3/8 r4. | % m.87
  \time 2/8 r4 | % m.88
  \time 4/8 r2 | % m.89
  r2 | % m.90
  r2 | % m.91
  c,8->\fffff c,8-> c,8-> c,8-> | % m.92
  c,8-> c,8-> c,8-> c,8-> | % m.93
  c,8-> c,8-> c,8-> c,8-> | % m.94
  c,8-> c,8-> c,8-> c,8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Xylophone"
    shortInstrumentName = "Xyl."
    midiInstrument = "xylophone"
  } {
  \clef treble
  \time 7/8 ais'8->\sfz ais'8\pp fis'8->\sfz r8 fis'8-> fis'8\pp r8 | % m.1
  \time 9/8 fis'8->\sfz fis'8\pp fis'8->\sfz r8 fis'8-> fis'8\pp fis'8->\sfz r8 r8 | % m.2
  \time 7/8 gis'8-> gis'8\pp ais'8->\sfz r8 ais'8-> ais'8\pp r8 | % m.3
  \time 9/8 ais'8->\sfz ais'8\pp fis'8->\sfz r8 fis'8-> fis'8\pp fis'8->\sfz r8 r8 | % m.4
  \time 7/8 fis'8-> fis'8\pp gis'8->\sfz r8 gis'8-> ais'8\pp r8 | % m.5
  \time 9/8 gis'8->\sfz ais'8\pp ais'8->\sfz r8 ais'8-> ais'8\pp ais'8->\sfz r8 r8 | % m.6
  \time 7/8 fis'8-> fis'8\pp fis'8->\sfz r8 fis'8-> fis'8\pp r8 | % m.7
  \time 9/8 fis'8->\sfz fis'8\pp gis'8->\sfz r8 gis'8-> ais'8\pp ais'8->\sfz r8 r8 | % m.8
  \time 7/8 ais'8-> ais'8\pp fis'8->\sfz r8 fis'8-> fis'8\pp r8 | % m.9
  \time 9/8 fis'8->\sfz fis'8\pp fis'8->\sfz r8 fis'8-> fis'8\pp fis'8->\sfz r8 r8 | % m.10
  \time 7/8 gis'8-> gis'8\pp ais'8->\sfz r8 ais'8-> ais'8\pp r8 | % m.11
  \time 9/8 ais'8->\sfz ais'8\pp fis'8->\sfz r8 fis'8-> fis'8\pp fis'8->\sfz r8 r8 | % m.12
  \time 7/8 fis'8-> fis'8\pp gis'8->\sfz r8 gis'8-> ais'8\pp r8 | % m.13
  \time 9/8 gis'8->\sfz ais'8\pp ais'8->\sfz r8 ais'8-> ais'8\pp ais'8->\sfz r8 r8 | % m.14
  \time 7/8 fis'8-> fis'8\pp fis'8->\sfz r8 fis'8-> fis'8\pp r8 | % m.15
  \time 9/8 fis'8->\sfz fis'8\pp gis'8->\sfz r8 gis'8-> ais'8\pp ais'8->\sfz r8 r8 | % m.16
  ais'8->\mp ais'8 fis'8-> r8 fis'8-> fis'8 fis'8-> r8 fis'8 | % m.17
  fis'8-> r8 fis'8-> fis'8 fis'8-> r8 gis'8-> gis'8 ais'8 | % m.18
  \time 7/8 gis'8->\mf r8 ais'8-> ais'8 ais'8-> r8 ais'8 | % m.19
  ais'8-> r8 fis'8-> fis'8 fis'8-> r8 r8 | % m.20
  \time 5/8 fis'8->\f fis'8 gis'8-> r8 gis'8 | % m.21
  gis'8-> r8 ais'8-> ais'8 ais'8 | % m.22
  \time 4/8 ais'''8->\ff r8 cis'''8-> ais'''8 | % m.23
  cis'''8-> r8 dis'''8-> cis'''8 | % m.24
  \time 3/8 dis'''8->\fff r8 fis'''8 | % m.25
  fis'''8-> r8 r8 | % m.26
  \time 2/8 fis'''8-> gis'''8 | % m.27
  \time 4/8 gis'''8->\ffff ais'''8-> ais'''8-> ais'''8-> | % m.28
  ais'''8-> cis'''8-> dis'''8-> dis'''8-> | % m.29
  dis'''8-> fis'''8-> gis'''8-> fis'''8-> | % m.30
  \time 4/4 R1\fermata | % m.31
  \time 7/8 fis'8->\sfz r8 gis'8-> fis'8\mp ais'8->\sfz r8 gis'8\mp | % m.32
  \time 9/8 ais'8->\sfz r8 cis''8-> ais'8\mp cis''8->\sfz r8 cis''8-> dis''8\mp dis''8 | % m.33
  \time 7/8 dis''8->\sfz r8 fis'8-> dis''8\mp fis'8->\sfz r8 fis'8\mp | % m.34
  \time 9/8 fis'8->\sfz r8 ais'8-> gis'8\mp ais'8->\sfz r8 ais'8-> ais'8\mp cis''8 | % m.35
  \time 7/8 ais'8->\sfz r8 dis''8-> cis''8\mp dis''8->\sfz r8 dis''8\mp | % m.36
  \time 9/8 dis''8->\sfz r8 fis'8-> dis''8\mp fis'8->\sfz r8 gis'8-> gis'8\mp ais'8 | % m.37
  \time 7/8 gis'8->\sfz r8 ais'8-> ais'8\mp cis''8->\sfz r8 ais'8\mp | % m.38
  \time 9/8 cis''8->\sfz r8 dis''8-> cis''8\mp dis''8->\sfz r8 dis''8-> fis'8\mp fis'8 | % m.39
  \time 7/8 fis'8->\sfz r8 gis'8-> fis'8\mp ais'8->\sfz r8 gis'8\mp | % m.40
  \time 9/8 ais'8->\sfz r8 cis''8-> ais'8\mp cis''8->\sfz r8 cis''8-> dis''8\mp dis''8 | % m.41
  \time 7/8 dis''8->\sfz r8 fis'8-> dis''8\mp fis'8->\sfz r8 fis'8\mp | % m.42
  \time 9/8 fis'8->\sfz r8 ais'8-> gis'8\mp ais'8->\sfz r8 ais'8-> ais'8\mp cis''8 | % m.43
  ais'8-> r8 dis''8-> cis''8 dis''8-> r8 dis''8-> dis''8 r8 | % m.44
  dis''8-> fis'8 gis'8-> r8 gis'8-> gis'8 gis'8-> r8 r8 | % m.45
  \time 7/8 ais'8->\mf ais'8 cis''8-> r8 cis''8-> dis''8 r8 | % m.46
  cis''8-> dis''8 dis''8-> r8 fis'8-> fis'8 dis''8 | % m.47
  \time 5/8 fis'8->\f r8 ais'8-> gis'8 r8 | % m.48
  gis'8-> ais'8 cis''8-> r8 r8 | % m.49
  \time 4/8 ais'''8->\ff cis'''8 dis'''8-> r8 | % m.50
  \time 3/8 dis'''8->\fff dis'''8 r8 | % m.51
  \time 2/8 dis'''8-> dis'''8 | % m.52
  \time 4/8 dis'''8->\ffff fis'''8-> gis'''8-> gis'''8-> | % m.53
  gis'''8-> ais'''8-> cis'''8-> ais'''8-> | % m.54
  cis'''8-> dis'''8-> dis'''8-> dis'''8-> | % m.55
  \time 4/4 R1\fermata | % m.56
  \time 7/8 dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 r8 | % m.57
  \time 9/8 dis'''8-> fis'''8\mf gis'''8->\sfz r8 gis'''8-> gis'''8\mf gis'''8->\sfz r8 dis'''8\mf | % m.58
  \time 7/8 gis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 r8 | % m.59
  \time 9/8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8-> fis'''8\mf fis'''8->\sfz r8 gis'''8\mf | % m.60
  \time 7/8 fis'''8->\sfz r8 gis'''8-> gis'''8\mf dis'''8->\sfz r8 r8 | % m.61
  \time 9/8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8\mf | % m.62
  \time 7/8 dis'''8->\sfz r8 fis'''8-> dis'''8\mf gis'''8->\sfz r8 r8 | % m.63
  \time 9/8 gis'''8-> gis'''8\mf dis'''8->\sfz r8 dis'''8-> dis'''8\mf dis'''8->\sfz r8 dis'''8\mf | % m.64
  dis'''8->\mp r8 dis'''8-> dis'''8 dis'''8-> r8 dis'''8-> fis'''8 fis'''8 | % m.65
  fis'''8-> r8 gis'''8-> fis'''8 gis'''8-> r8 gis'''8-> dis'''8 r8 | % m.66
  \time 7/8 dis'''8->\mf dis'''8 dis'''8-> r8 dis'''8-> dis'''8 dis'''8 | % m.67
  \time 5/8 dis'''8->\f r8 fis'''8-> dis'''8 r8 | % m.68
  \time 4/8 fis'''8->\ff fis'''8 gis'''8-> r8 | % m.69
  \time 3/8 gis'''8->\fff ais'''8 ais'''8 | % m.70
  \time 2/8 ais'''8-> r8 | % m.71
  \time 4/8 ais'''8->\ffff cis'''8-> dis'''8-> cis'''8-> | % m.72
  dis'''8-> dis'''8-> fis'''8-> fis'''8-> | % m.73
  fis'''8-> gis'''8-> ais'''8-> ais'''8-> | % m.74
  \time 4/4 R1\fermata | % m.75
  \time 7/8 dis''8->\sfz dis''8\f fis'8->\sfz r8 fis'8-> gis'8\f r8 | % m.76
  \time 9/8 fis'8->\sfz gis'8\f ais'8->\sfz r8 ais'8-> ais'8\f ais'8->\sfz r8 r8 | % m.77
  \time 7/8 ais'8-> cis''8\f dis''8->\sfz r8 dis''8-> dis''8\f r8 | % m.78
  \time 9/8 dis''8->\sfz dis''8\f fis'8->\sfz r8 fis'8-> gis'8\f gis'8->\sfz r8 r8 | % m.79
  \time 7/8 gis'8-> ais'8\f ais'8->\sfz r8 cis''8-> cis''8\f r8 | % m.80
  \time 9/8 cis''8->\sfz cis''8\f dis''8->\sfz r8 dis''8-> dis''8\f dis''8->\sfz r8 r8 | % m.81
  fis'8->\mp fis'8 gis'8-> r8 gis'8-> ais'8 ais'8-> r8 ais'8 | % m.82
  ais'8-> r8 cis''8-> ais'8 cis''8-> r8 dis''8-> dis''8 dis''8 | % m.83
  \time 7/8 dis''8->\mf r8 fis'8-> dis''8 gis'8-> r8 fis'8 | % m.84
  \time 5/8 gis'8->\f r8 ais'8-> ais'8 ais'8 | % m.85
  \time 4/8 ais'''8->\ff r8 cis'''8-> ais'''8 | % m.86
  \time 3/8 cis'''8->\fff r8 dis'''8 | % m.87
  \time 2/8 dis'''8-> r8 | % m.88
  \time 4/8 dis'''8->\ffff fis'''8-> gis'''8-> fis'''8-> | % m.89
  gis'''8-> ais'''8-> ais'''8-> ais'''8-> | % m.90
  ais'''8-> cis'''8-> dis'''8-> dis'''8-> | % m.91
  c'''''8->\fffff c'''''8-> c'''''8-> c'''''8-> | % m.92
  c'''''8-> c'''''8-> c'''''8-> c'''''8-> | % m.93
  c'''''8-> c'''''8-> c'''''8-> c'''''8-> | % m.94
  c'''''8-> c'''''8-> c'''''8-> c'''''8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Marimba"
    shortInstrumentName = "Mar."
    midiInstrument = "marimba"
  } {
  \clef treble
  \time 7/8 cis'8->\sfz dis'8\pp dis'8->\sfz r8 fis'8-> fis'8\pp r8 | % m.1
  \time 9/8 fis'8->\sfz fis'8\pp gis'8->\sfz r8 gis'8-> ais'8\pp ais'8->\sfz r8 r8 | % m.2
  \time 7/8 ais'8-> ais'8\pp cis'8->\sfz r8 dis'8-> dis'8\pp r8 | % m.3
  \time 9/8 dis'8->\sfz dis'8\pp fis'8->\sfz r8 fis'8-> fis'8\pp fis8->\sfz r8 r8 | % m.4
  \time 7/8 gis8-> gis8\pp ais8->\sfz r8 ais8-> cis'8\pp r8 | % m.5
  \time 9/8 ais8->\sfz cis'8\pp dis'8->\sfz r8 dis'8-> dis'8\pp dis'8->\sfz r8 r8 | % m.6
  \time 7/8 dis'8-> fis'8\pp gis'8->\sfz r8 gis'8-> ais'8\pp r8 | % m.7
  \time 9/8 gis'8->\sfz ais'8\pp ais'8->\sfz r8 ais'8-> ais'8\pp ais'8->\sfz r8 r8 | % m.8
  \time 7/8 cis'8-> dis'8\pp dis'8->\sfz r8 fis'8-> fis'8\pp r8 | % m.9
  \time 9/8 fis'8->\sfz fis'8\pp gis8->\sfz r8 gis8-> ais8\pp ais8->\sfz r8 r8 | % m.10
  \time 7/8 ais8-> ais8\pp cis'8->\sfz r8 dis'8-> dis'8\pp r8 | % m.11
  \time 9/8 dis'8->\sfz dis'8\pp fis'8->\sfz r8 fis'8-> fis'8\pp fis'8->\sfz r8 r8 | % m.12
  \time 7/8 gis'8-> gis'8\pp ais'8->\sfz r8 ais'8-> ais'8\pp r8 | % m.13
  \time 9/8 ais'8->\sfz ais'8\pp dis'8->\sfz r8 dis'8-> dis'8\pp dis'8->\sfz r8 r8 | % m.14
  \time 7/8 dis'8-> fis'8\pp gis'8->\sfz r8 gis8-> ais8\pp r8 | % m.15
  \time 9/8 gis8->\sfz ais8\pp ais8->\sfz r8 ais8-> cis'8\pp cis'8->\sfz r8 r8 | % m.16
  cis'8->\mp dis'8 dis'8-> r8 dis'8-> fis'8 fis'8-> r8 gis'8 | % m.17
  fis'8-> r8 ais'8-> gis'8 ais'8-> r8 ais'8-> ais'8 ais'8 | % m.18
  \time 7/8 ais'8->\mf r8 dis'8-> ais'8 dis'8-> r8 dis'8 | % m.19
  dis'8-> r8 fis'8-> dis'8 gis8-> r8 r8 | % m.20
  \time 5/8 gis8->\f gis8 ais8-> r8 ais8 | % m.21
  ais8-> r8 dis'8-> cis'8 cis'8 | % m.22
  \time 4/8 cis,8->\ff r8 dis,8-> dis,8 | % m.23
  dis,8-> r8 fis,8-> dis,8 | % m.24
  \time 3/8 fis,8->\fff r8 gis,8 | % m.25
  gis,8-> r8 r8 | % m.26
  \time 2/8 ais,8-> ais,8 | % m.27
  \time 4/8 ais,8->\ffff ais,8-> dis,8-> cis,8-> | % m.28
  dis,8-> dis,8-> fis,8-> fis,8-> | % m.29
  fis,8-> gis,8-> ais,8-> ais,8-> | % m.30
  \time 4/4 R1\fermata | % m.31
  \time 7/8 gis8->\sfz r8 ais8-> ais8\mp cis'8->\sfz r8 ais8\mp | % m.32
  \time 9/8 cis'8->\sfz r8 dis'8-> cis'8\mp dis'8->\sfz r8 dis'8-> fis'8\mp fis'8 | % m.33
  \time 7/8 fis'8->\sfz r8 gis'8-> fis'8\mp ais'8->\sfz r8 gis'8\mp | % m.34
  \time 9/8 ais'8->\sfz r8 cis''8-> ais'8\mp cis''8->\sfz r8 cis''8-> dis''8\mp dis''8 | % m.35
  \time 7/8 dis''8->\sfz r8 fis''8-> dis''8\mp fis''8->\sfz r8 fis''8\mp | % m.36
  \time 9/8 fis8->\sfz r8 ais8-> gis8\mp ais8->\sfz r8 ais8-> ais8\mp cis'8 | % m.37
  \time 7/8 ais8->\sfz r8 dis'8-> cis'8\mp dis'8->\sfz r8 dis'8\mp | % m.38
  \time 9/8 dis'8->\sfz r8 fis'8-> dis'8\mp fis'8->\sfz r8 gis'8-> gis'8\mp ais'8 | % m.39
  \time 7/8 gis'8->\sfz r8 ais'8-> ais'8\mp cis''8->\sfz r8 ais'8\mp | % m.40
  \time 9/8 cis''8->\sfz r8 dis''8-> cis''8\mp dis''8->\sfz r8 dis''8-> fis''8\mp fis''8 | % m.41
  \time 7/8 fis''8->\sfz r8 gis8-> fis8\mp ais8->\sfz r8 gis8\mp | % m.42
  \time 9/8 ais8->\sfz r8 cis'8-> ais8\mp cis'8->\sfz r8 cis'8-> dis'8\mp dis'8 | % m.43
  dis'8-> r8 fis'8-> dis'8 fis'8-> r8 fis'8-> gis'8 r8 | % m.44
  gis'8-> gis'8 ais'8-> r8 ais'8-> ais'8 ais'8-> r8 r8 | % m.45
  \time 7/8 cis''8->\mf cis''8 dis''8-> r8 dis''8-> fis''8 r8 | % m.46
  dis''8-> fis''8 fis''8-> r8 gis8-> ais8 gis8 | % m.47
  \time 5/8 gis8->\f r8 cis'8-> ais8 r8 | % m.48
  ais8-> cis'8 dis'8-> r8 r8 | % m.49
  \time 4/8 dis,8->\ff dis,8 fis,8-> r8 | % m.50
  \time 3/8 fis,8->\fff fis,8 r8 | % m.51
  \time 2/8 fis,8-> gis,8 | % m.52
  \time 4/8 gis,8->\ffff ais,8-> ais,8-> ais,8-> | % m.53
  ais,8-> cis,8-> dis,8-> dis,8-> | % m.54
  dis,8-> fis,8-> gis,8-> fis,8-> | % m.55
  \time 4/4 R1\fermata | % m.56
  \time 7/8 dis,8->\sfz r8 cis,8-> dis,8\mf cis,8->\sfz r8 r8 | % m.57
  \time 9/8 cis,8-> cis,8\mf cis,8->\sfz r8 cis,8-> cis,8\mf cis,8->\sfz r8 cis,8\mf | % m.58
  \time 7/8 cis,8->\sfz r8 dis,8-> cis,8\mf dis,8->\sfz r8 r8 | % m.59
  \time 9/8 dis,8-> dis,8\mf cis,8->\sfz r8 cis,8-> cis,8\mf cis,8->\sfz r8 cis,8\mf | % m.60
  \time 7/8 cis,8->\sfz r8 cis,8-> cis,8\mf cis,8->\sfz r8 r8 | % m.61
  \time 9/8 cis,8-> dis,8\mf dis,8->\sfz r8 dis,8-> dis,8\mf dis,8->\sfz r8 cis,8\mf | % m.62
  \time 7/8 cis,8->\sfz r8 cis,8-> cis,8\mf cis,8->\sfz r8 r8 | % m.63
  \time 9/8 cis,8-> cis,8\mf cis,8->\sfz r8 cis,8-> dis,8\mf dis,8->\sfz r8 dis,8\mf | % m.64
  dis,8->\mp r8 cis,8-> dis,8 cis,8-> r8 cis,8-> cis,8 cis,8 | % m.65
  cis,8-> r8 cis,8-> cis,8 cis,8-> r8 cis,8-> cis,8 r8 | % m.66
  \time 7/8 cis,8->\mf dis,8 dis,8-> r8 dis,8-> cis,8 dis,8 | % m.67
  \time 5/8 dis,8->\f r8 cis,8-> cis,8 r8 | % m.68
  \time 4/8 gis,8->\ff ais,8 ais,8-> r8 | % m.69
  \time 3/8 ais,8->\fff ais,8 cis,8 | % m.70
  \time 2/8 ais,8-> r8 | % m.71
  \time 4/8 cis,8->\ffff dis,8-> fis,8-> dis,8-> | % m.72
  fis,8-> gis,8-> ais,8-> gis,8-> | % m.73
  ais,8-> ais,8-> cis,8-> ais,8-> | % m.74
  \time 4/4 R1\fermata | % m.75
  \time 7/8 fis'8->\sfz fis'8\f gis'8->\sfz r8 ais'8-> ais'8\f r8 | % m.76
  \time 9/8 ais'8->\sfz ais'8\f cis''8->\sfz r8 cis''8-> cis''8\f cis''8->\sfz r8 r8 | % m.77
  \time 7/8 dis''8-> dis''8\f fis''8->\sfz r8 fis''8-> gis''8\f r8 | % m.78
  \time 9/8 fis8->\sfz gis8\f ais8->\sfz r8 ais8-> ais8\f ais8->\sfz r8 r8 | % m.79
  \time 7/8 ais8-> cis'8\f dis'8->\sfz r8 dis'8-> dis'8\f r8 | % m.80
  \time 9/8 dis'8->\sfz dis'8\f fis'8->\sfz r8 fis'8-> gis'8\f gis'8->\sfz r8 r8 | % m.81
  gis'8->\mp ais'8 ais'8-> r8 ais'8-> cis''8 cis''8-> r8 dis''8 | % m.82
  cis''8-> r8 dis''8-> dis''8 dis''8-> r8 fis''8-> fis''8 gis''8 | % m.83
  \time 7/8 fis8->\mf r8 ais8-> gis8 ais8-> r8 ais8 | % m.84
  \time 5/8 ais8->\f r8 dis'8-> cis'8 cis'8 | % m.85
  \time 4/8 cis,8->\ff r8 dis,8-> dis,8 | % m.86
  \time 3/8 dis,8->\fff r8 fis,8 | % m.87
  \time 2/8 fis,8-> r8 | % m.88
  \time 4/8 fis,8->\ffff gis,8-> ais,8-> ais,8-> | % m.89
  ais,8-> ais,8-> dis,8-> cis,8-> | % m.90
  dis,8-> dis,8-> fis,8-> fis,8-> | % m.91
  c,8->\fffff c,8-> c,8-> c,8-> | % m.92
  c,8-> c,8-> c,8-> c,8-> | % m.93
  c,8-> c,8-> c,8-> c,8-> | % m.94
  c,8-> c,8-> c,8-> c,8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Tubular Bells"
    shortInstrumentName = "Tub. B."
    midiInstrument = "tubular bells"
  } {
  \clef treble
  \time 7/8 r2.. | % m.1
  \time 9/8 r2. r4. | % m.2
  \time 7/8 r2.. | % m.3
  \time 9/8 r2. r4. | % m.4
  \time 7/8 r2.. | % m.5
  \time 9/8 r2. r4. | % m.6
  \time 7/8 r2.. | % m.7
  \time 9/8 r2. r4. | % m.8
  \time 7/8 r2.. | % m.9
  \time 9/8 r2. r4. | % m.10
  \time 7/8 r2.. | % m.11
  \time 9/8 r2. r4. | % m.12
  \time 7/8 r2.. | % m.13
  \time 9/8 r2. r4. | % m.14
  \time 7/8 r2.. | % m.15
  \time 9/8 r2. r4. | % m.16
  r2. r4. | % m.17
  r2. r4. | % m.18
  \time 7/8 r2.. | % m.19
  r2.. | % m.20
  \time 5/8 r2 r8 | % m.21
  r2 r8 | % m.22
  \time 4/8 r2 | % m.23
  r2 | % m.24
  \time 3/8 r4. | % m.25
  r4. | % m.26
  \time 2/8 r4 | % m.27
  \time 4/8 r2 | % m.28
  r2 | % m.29
  r2 | % m.30
  \time 4/4 <cis' fis' gis' c'' e'' g'' b''>2\ff\>\laissezVibrer~ <cis' fis' gis' c'' e'' g'' b''>2\mp\fermata | % m.31
  \time 7/8 r2.. | % m.32
  \time 9/8 r2. r4. | % m.33
  \time 7/8 r2.. | % m.34
  \time 9/8 r2. r4. | % m.35
  \time 7/8 r2.. | % m.36
  \time 9/8 r2. r4. | % m.37
  \time 7/8 r2.. | % m.38
  \time 9/8 r2. r4. | % m.39
  \time 7/8 r2.. | % m.40
  \time 9/8 r2. r4. | % m.41
  \time 7/8 r2.. | % m.42
  \time 9/8 r2. r4. | % m.43
  r2. r4. | % m.44
  r2. r4. | % m.45
  \time 7/8 r2.. | % m.46
  r2.. | % m.47
  \time 5/8 r2 r8 | % m.48
  r2 r8 | % m.49
  \time 4/8 r2 | % m.50
  \time 3/8 r4. | % m.51
  \time 2/8 r4 | % m.52
  \time 4/8 r2 | % m.53
  r2 | % m.54
  r2 | % m.55
  \time 4/4 <cis' fis' gis' c'' e'' g'' b''>2\ff\>\laissezVibrer~ <cis' fis' gis' c'' e'' g'' b''>2\mp\fermata | % m.56
  \time 7/8 r2.. | % m.57
  \time 9/8 r2. r4. | % m.58
  \time 7/8 r2.. | % m.59
  \time 9/8 r2. r4. | % m.60
  \time 7/8 r2.. | % m.61
  \time 9/8 r2. r4. | % m.62
  \time 7/8 r2.. | % m.63
  \time 9/8 r2. r4. | % m.64
  r2. r4. | % m.65
  r2. r4. | % m.66
  \time 7/8 r2.. | % m.67
  \time 5/8 r2 r8 | % m.68
  \time 4/8 r2 | % m.69
  \time 3/8 r4. | % m.70
  \time 2/8 r4 | % m.71
  \time 4/8 r2 | % m.72
  r2 | % m.73
  r2 | % m.74
  \time 4/4 <cis' fis' gis' c'' e'' g'' b''>2\ff\>\laissezVibrer~ <cis' fis' gis' c'' e'' g'' b''>2\mp\fermata | % m.75
  \time 7/8 r2.. | % m.76
  \time 9/8 r2. r4. | % m.77
  \time 7/8 r2.. | % m.78
  \time 9/8 r2. r4. | % m.79
  \time 7/8 r2.. | % m.80
  \time 9/8 r2. r4. | % m.81
  r2. r4. | % m.82
  r2. r4. | % m.83
  \time 7/8 r2.. | % m.84
  \time 5/8 r2 r8 | % m.85
  \time 4/8 r2 | % m.86
  \time 3/8 r4. | % m.87
  \time 2/8 r4 | % m.88
  \time 4/8 r2 | % m.89
  r2 | % m.90
  r2 | % m.91
  c'''8->\fffff c'''8-> c'''8-> c'''8-> | % m.92
  c'''8-> c'''8-> c'''8-> c'''8-> | % m.93
  c'''8-> c'''8-> c'''8-> c'''8-> | % m.94
  c'''8-> c'''8-> c'''8-> c'''8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new DrumStaff \with {
    instrumentName = "Tam-tam"
    shortInstrumentName = "T-tam"
  } {
  \drummode {
    \time 7/8 r2.. | % m.1
    \time 9/8 r2. r4. | % m.2
    \time 7/8 r2.. | % m.3
    \time 9/8 r2. r4. | % m.4
    \time 7/8 r2.. | % m.5
    \time 9/8 r2. r4. | % m.6
    \time 7/8 r2.. | % m.7
    \time 9/8 r2. r4. | % m.8
    \time 7/8 r2.. | % m.9
    \time 9/8 r2. r4. | % m.10
    \time 7/8 r2.. | % m.11
    \time 9/8 r2. r4. | % m.12
    \time 7/8 r2.. | % m.13
    \time 9/8 r2. r4. | % m.14
    \time 7/8 r2.. | % m.15
    \time 9/8 r2. r4. | % m.16
    r2. r4. | % m.17
    r2. r4. | % m.18
    \time 7/8 r2.. | % m.19
    r2.. | % m.20
    \time 5/8 r2 r8 | % m.21
    r2 r8 | % m.22
    \time 4/8 r2 | % m.23
    r2 | % m.24
    \time 3/8 r4. | % m.25
    r4. | % m.26
    \time 2/8 r4 | % m.27
    \time 4/8 r2 | % m.28
    r2 | % m.29
    r2 | % m.30
    \time 4/4 cymc1\ff\laissezVibrer\fermata | % m.31
    \time 7/8 r2.. | % m.32
    \time 9/8 r2. r4. | % m.33
    \time 7/8 r2.. | % m.34
    \time 9/8 r2. r4. | % m.35
    \time 7/8 r2.. | % m.36
    \time 9/8 r2. r4. | % m.37
    \time 7/8 r2.. | % m.38
    \time 9/8 r2. r4. | % m.39
    \time 7/8 r2.. | % m.40
    \time 9/8 r2. r4. | % m.41
    \time 7/8 r2.. | % m.42
    \time 9/8 r2. r4. | % m.43
    r2. r4. | % m.44
    r2. r4. | % m.45
    \time 7/8 r2.. | % m.46
    r2.. | % m.47
    \time 5/8 r2 r8 | % m.48
    r2 r8 | % m.49
    \time 4/8 r2 | % m.50
    \time 3/8 r4. | % m.51
    \time 2/8 r4 | % m.52
    \time 4/8 r2 | % m.53
    r2 | % m.54
    r2 | % m.55
    \time 4/4 cymc1\ff\laissezVibrer\fermata | % m.56
    \time 7/8 r2.. | % m.57
    \time 9/8 r2. r4. | % m.58
    \time 7/8 r2.. | % m.59
    \time 9/8 r2. r4. | % m.60
    \time 7/8 r2.. | % m.61
    \time 9/8 r2. r4. | % m.62
    \time 7/8 r2.. | % m.63
    \time 9/8 r2. r4. | % m.64
    r2. r4. | % m.65
    r2. r4. | % m.66
    \time 7/8 r2.. | % m.67
    \time 5/8 r2 r8 | % m.68
    \time 4/8 r2 | % m.69
    \time 3/8 r4. | % m.70
    \time 2/8 r4 | % m.71
    \time 4/8 r2 | % m.72
    r2 | % m.73
    r2 | % m.74
    \time 4/4 cymc1\ff\laissezVibrer\fermata | % m.75
    \time 7/8 r2.. | % m.76
    \time 9/8 r2. r4. | % m.77
    \time 7/8 r2.. | % m.78
    \time 9/8 r2. r4. | % m.79
    \time 7/8 r2.. | % m.80
    \time 9/8 r2. r4. | % m.81
    r2. r4. | % m.82
    r2. r4. | % m.83
    \time 7/8 r2.. | % m.84
    \time 5/8 r2 r8 | % m.85
    \time 4/8 r2 | % m.86
    \time 3/8 r4. | % m.87
    \time 2/8 r4 | % m.88
    \time 4/8 r2 | % m.89
    r2 | % m.90
    r2 | % m.91
    cymc8->\fffff cymc8-> cymc8-> cymc8-> | % m.92
    cymc8-> cymc8-> cymc8-> cymc8-> | % m.93
    cymc8-> cymc8-> cymc8-> cymc8-> | % m.94
    cymc8-> cymc8-> cymc8-> cymc8-. | % m.95
    \time 2/8 r4 \bar "||" | % m.96
  }
  }
    \new Staff \with {
    instrumentName = "Harp"
    shortInstrumentName = "Hp."
    midiInstrument = "orchestral harp"
  } {
  \clef treble
  \time 7/8 g8->\sfz r8 b8-> a8\pp b8->\sfz r8 b8\pp | % m.1
  \time 9/8 b8->\sfz r8 d'8-> c'8\pp d'8->\sfz r8 e'8-> e'8\pp f'8 | % m.2
  \time 7/8 e'8->\sfz r8 g'8-> f'8\pp a'8->\sfz r8 g'8\pp | % m.3
  \time 9/8 a'8->\sfz r8 b'8-> a'8\pp b'8->\sfz r8 c8-> d8\pp d8 | % m.4
  \time 7/8 d8->\sfz r8 e8-> d8\pp f8->\sfz r8 e8\pp | % m.5
  \time 9/8 f8->\sfz r8 a8-> g8\pp a8->\sfz r8 a8-> b8\pp b8 | % m.6
  \time 7/8 b8->\sfz r8 d'8-> b8\pp d'8->\sfz r8 d'8\pp | % m.7
  \time 9/8 d'8->\sfz r8 f'8-> e'8\pp f'8->\sfz r8 g'8-> g'8\pp a'8 | % m.8
  \time 7/8 g'8->\sfz r8 b'8-> a'8\pp b'8->\sfz r8 b'8\pp | % m.9
  \time 9/8 b'8->\sfz r8 d8-> c8\pp d8->\sfz r8 e8-> e8\pp f8 | % m.10
  \time 7/8 e8->\sfz r8 g8-> f8\pp a8->\sfz r8 g8\pp | % m.11
  \time 9/8 a8->\sfz r8 b8-> a8\pp b8->\sfz r8 c'8-> d'8\pp d'8 | % m.12
  \time 7/8 d'8->\sfz r8 e'8-> d'8\pp f'8->\sfz r8 e'8\pp | % m.13
  \time 9/8 f'8->\sfz r8 a'8-> g'8\pp a'8->\sfz r8 a'8-> b'8\pp b'8 | % m.14
  \time 7/8 b'8->\sfz r8 d'8-> b'8\pp d8->\sfz r8 d8\pp | % m.15
  \time 9/8 d8->\sfz r8 f8-> e8\pp f8->\sfz r8 g8-> g8\pp a8 | % m.16
  g8->\mp r8 b8-> a8 b8-> r8 b8-> c'8 r8 | % m.17
  c'8-> d'8 e'8-> r8 e'8-> e'8 e'8-> r8 r8 | % m.18
  \time 7/8 f'8->\mf g'8 a'8-> r8 a'8-> b'8 r8 | % m.19
  a'8-> b'8 c''8-> r8 d8-> d8 c8 | % m.20
  \time 5/8 d8->\f r8 f8-> e8 r8 | % m.21
  e8-> f8 a8-> r8 r8 | % m.22
  \time 4/8 g,8->\ff gis,8 ais,8-> r8 | % m.23
  a,8-> ais,8 c8-> r8 | % m.24
  \time 3/8 c8->\fff cis,8 r8 | % m.25
  d,8-> dis,8 e,8 | % m.26
  \time 2/8 dis,8-> r8 | % m.27
  \time 4/8 e,8->\ffff fis,8-> gis,8-> g,8-> | % m.28
  gis,8-> ais,8-> c8-> b,8-> | % m.29
  c8-> d,8-> e,8-> dis,8-> | % m.30
  \time 4/4 R1\fermata | % m.31
  \time 7/8 d8->\sfz e8\mp f8->\sfz r8 g8-> g8\mp r8 | % m.32
  \time 9/8 g8->\sfz g8\mp a8->\sfz r8 a8-> b8\mp b8->\sfz r8 r8 | % m.33
  \time 7/8 b8-> c'8\mp d'8->\sfz r8 e'8-> e'8\mp r8 | % m.34
  \time 9/8 e'8->\sfz e'8\mp g'8->\sfz r8 g'8-> g'8\mp g'8->\sfz r8 r8 | % m.35
  \time 7/8 a'8-> a'8\mp b'8->\sfz r8 c''8-> d''8\mp r8 | % m.36
  \time 9/8 c8->\sfz d8\mp e8->\sfz r8 e8-> e8\mp e8->\sfz r8 r8 | % m.37
  \time 7/8 f8-> g8\mp a8->\sfz r8 a8-> b8\mp r8 | % m.38
  \time 9/8 a8->\sfz b8\mp c'8->\sfz r8 c'8-> d'8\mp d'8->\sfz r8 r8 | % m.39
  \time 7/8 d'8-> e'8\mp f'8->\sfz r8 g'8-> g'8\mp r8 | % m.40
  \time 9/8 g'8->\sfz g'8\mp a'8->\sfz r8 a'8-> b'8\mp b'8->\sfz r8 r8 | % m.41
  \time 7/8 b'8-> c''8\mp d8->\sfz r8 e8-> e8\mp r8 | % m.42
  \time 9/8 e8->\sfz e8\mp g8->\sfz r8 g8-> g8\mp g8->\sfz r8 r8 | % m.43
  a8->\mp a8 b8-> r8 b8-> c'8 c'8-> r8 d'8 | % m.44
  d'8-> r8 e'8-> d'8 e'8-> r8 f'8-> g'8 g'8 | % m.45
  \time 7/8 g'8->\mf r8 a'8-> g'8 b'8-> r8 a'8 | % m.46
  b'8-> r8 d''8-> b'8 d8-> r8 r8 | % m.47
  \time 5/8 d8->\f e8 g8-> r8 f8 | % m.48
  f8-> r8 a8-> g8 a8 | % m.49
  \time 4/8 gis,8->\ff r8 b,8-> a,8 | % m.50
  \time 3/8 b,8->\fff r8 cis,8 | % m.51
  \time 2/8 c8-> r8 | % m.52
  \time 4/8 cis,8->\ffff dis,8-> f,8-> e,8-> | % m.53
  f,8-> g,8-> a,8-> gis,8-> | % m.54
  a,8-> b,8-> cis,8-> c8-> | % m.55
  \time 4/4 R1\fermata | % m.56
  \time 7/8 c,8->\sfz c,8\mf c,8->\sfz r8 cis,8-> d,8\mf c,8 | % m.57
  \time 9/8 cis,8->\sfz r8 e,8-> d,8\mf e,8->\sfz r8 f,8-> c,8\mf r8 | % m.58
  \time 7/8 c,8->\sfz c,8\mf c,8->\sfz r8 c,8-> c,8\mf c,8 | % m.59
  \time 9/8 c,8->\sfz r8 cis,8-> c,8\mf cis,8->\sfz r8 d,8-> dis,8\mf r8 | % m.60
  \time 7/8 dis,8->\sfz e,8\mf c,8->\sfz r8 c,8-> c,8\mf c,8 | % m.61
  \time 9/8 c,8->\sfz r8 c,8-> c,8\mf c,8->\sfz r8 c,8-> c,8\mf r8 | % m.62
  \time 7/8 c,8->\sfz cis,8\mf dis,8->\sfz r8 e,8-> f,8\mf dis,8 | % m.63
  \time 9/8 e,8->\sfz r8 c,8-> f,8\mf c,8->\sfz r8 c,8-> c,8\mf r8 | % m.64
  c,8->\mp c,8 c,8-> r8 c,8-> cis,8 cis,8-> r8 r8 | % m.65
  d,8-> dis,8 f,8-> r8 f,8-> c,8 c,8-> r8 c,8 | % m.66
  \time 7/8 c,8->\mf r8 c,8-> c,8 c,8-> r8 r8 | % m.67
  \time 5/8 c,8->\f c,8 dis,8-> r8 d,8 | % m.68
  \time 4/8 d,8->\ff r8 f,8-> dis,8 | % m.69
  \time 3/8 f,8->\fff r8 r8 | % m.70
  \time 2/8 fis,8-> g,8 | % m.71
  \time 4/8 g,8->\ffff a,8-> b,8-> ais,8-> | % m.72
  b,8-> cis,8-> dis,8-> d,8-> | % m.73
  dis,8-> f,8-> g,8-> fis,8-> | % m.74
  \time 4/4 R1\fermata | % m.75
  \time 7/8 b8->\sfz r8 d'8-> c'8\f dis'8->\sfz r8 d'8\f | % m.76
  \time 9/8 dis'8->\sfz r8 fis'8-> e'8\f fis'8->\sfz r8 g'8-> gis'8\f a'8 | % m.77
  \time 7/8 gis'8->\sfz r8 b'8-> a'8\f c''8->\sfz r8 b'8\f | % m.78
  \time 9/8 c8->\sfz r8 dis8-> cis8\f dis8->\sfz r8 e8-> f8\f fis8 | % m.79
  \time 7/8 f8->\sfz r8 gis8-> fis8\f a8->\sfz r8 gis8\f | % m.80
  \time 9/8 a8->\sfz r8 c'8-> ais8\f c'8->\sfz r8 cis'8-> d'8\f dis'8 | % m.81
  d'8->\mp r8 f'8-> dis'8 f'8-> r8 fis'8-> g'8 r8 | % m.82
  g'8-> gis'8 ais'8-> r8 ais'8-> b'8 b'8-> r8 r8 | % m.83
  \time 7/8 c8->\mf cis8 dis8-> r8 e8-> f8 r8 | % m.84
  \time 5/8 e8->\f f8 gis8-> r8 r8 | % m.85
  \time 4/8 g,8->\ff gis,8 ais,8-> r8 | % m.86
  \time 3/8 ais,8->\fff b,8 r8 | % m.87
  \time 2/8 b,8-> c8 | % m.88
  \time 4/8 c8->\ffff d,8-> e,8-> dis,8-> | % m.89
  e,8-> fis,8-> gis,8-> g,8-> | % m.90
  gis,8-> ais,8-> c8-> b,8-> | % m.91
  c,8->\fffff c,8-> c,8-> c,8-> | % m.92
  c,8-> c,8-> c,8-> c,8-> | % m.93
  c,8-> c,8-> c,8-> c,8-> | % m.94
  c,8-> c,8-> c,8-> c,8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Strings (Pizz.)"
    shortInstrumentName = "Str. Pizz."
    midiInstrument = "pizzicato strings"
  } {
  \clef treble
  \time 7/8 b8\snappizzicato\sfz r8 d'8\snappizzicato b8\pp d'8\snappizzicato\sfz r8 d'8\pp | % m.1
  \time 9/8 d'8\snappizzicato\sfz r8 f'8\snappizzicato e'8\pp f'8\snappizzicato\sfz r8 g'8\snappizzicato g'8\pp a'8 | % m.2
  \time 7/8 g'8\snappizzicato\sfz r8 b'8\snappizzicato a'8\pp b'8\snappizzicato\sfz r8 b'8\pp | % m.3
  \time 9/8 b'8\snappizzicato\sfz r8 d'8\snappizzicato c''8\pp d'8\snappizzicato\sfz r8 e8\snappizzicato e8\pp f8 | % m.4
  \time 7/8 e8\snappizzicato\sfz r8 g8\snappizzicato f8\pp a8\snappizzicato\sfz r8 g8\pp | % m.5
  \time 9/8 a8\snappizzicato\sfz r8 b8\snappizzicato a8\pp b8\snappizzicato\sfz r8 c'8\snappizzicato d'8\pp d'8 | % m.6
  \time 7/8 d'8\snappizzicato\sfz r8 e'8\snappizzicato d'8\pp f'8\snappizzicato\sfz r8 e'8\pp | % m.7
  \time 9/8 f'8\snappizzicato\sfz r8 a'8\snappizzicato g'8\pp a'8\snappizzicato\sfz r8 a'8\snappizzicato b'8\pp b'8 | % m.8
  \time 7/8 b'8\snappizzicato\sfz r8 d'8\snappizzicato b'8\pp d'8\snappizzicato\sfz r8 d'8\pp | % m.9
  \time 9/8 d'8\snappizzicato\sfz r8 f8\snappizzicato e8\pp f8\snappizzicato\sfz r8 g8\snappizzicato g8\pp a8 | % m.10
  \time 7/8 g8\snappizzicato\sfz r8 b8\snappizzicato a8\pp b8\snappizzicato\sfz r8 b8\pp | % m.11
  \time 9/8 b8\snappizzicato\sfz r8 d'8\snappizzicato c'8\pp d'8\snappizzicato\sfz r8 e'8\snappizzicato e'8\pp f'8 | % m.12
  \time 7/8 e'8\snappizzicato\sfz r8 g'8\snappizzicato f'8\pp a'8\snappizzicato\sfz r8 g'8\pp | % m.13
  \time 9/8 a'8\snappizzicato\sfz r8 b'8\snappizzicato a'8\pp b'8\snappizzicato\sfz r8 c''8\snappizzicato d'8\pp d'8 | % m.14
  \time 7/8 d'8\snappizzicato\sfz r8 e'8\snappizzicato d'8\pp f8\snappizzicato\sfz r8 e8\pp | % m.15
  \time 9/8 f8\snappizzicato\sfz r8 a8\snappizzicato g8\pp a8\snappizzicato\sfz r8 a8\snappizzicato b8\pp b8 | % m.16
  b8\snappizzicato\mp r8 d'8\snappizzicato b8 d'8\snappizzicato r8 d'8\snappizzicato e'8 r8 | % m.17
  e'8\snappizzicato e'8 g'8\snappizzicato r8 g'8\snappizzicato g'8 g'8\snappizzicato r8 r8 | % m.18
  \time 7/8 a'8\snappizzicato\mf a'8 b'8\snappizzicato r8 c''8\snappizzicato d'8 r8 | % m.19
  c''8\snappizzicato d'8 e'8\snappizzicato r8 e8\snappizzicato f8 e8 | % m.20
  \time 5/8 e8\snappizzicato\f r8 a8\snappizzicato g8 r8 | % m.21
  g8\snappizzicato a8 b8\snappizzicato r8 r8 | % m.22
  \time 4/8 ais'''8\snappizzicato\ff b'''8 cis'''8\snappizzicato r8 | % m.23
  c'''8\snappizzicato cis'''8 dis'''8\snappizzicato r8 | % m.24
  \time 3/8 dis'''8\snappizzicato\fff e'''8 r8 | % m.25
  f'''8\snappizzicato fis'''8 g'''8 | % m.26
  \time 2/8 fis'''8\snappizzicato r8 | % m.27
  \time 4/8 g'''8\snappizzicato\ffff a'''8\snappizzicato b'''8\snappizzicato ais'''8\snappizzicato | % m.28
  b'''8\snappizzicato cis'''8\snappizzicato dis'''8\snappizzicato d'''8\snappizzicato | % m.29
  dis'''8\snappizzicato f'''8\snappizzicato g'''8\snappizzicato fis'''8\snappizzicato | % m.30
  \time 4/4 R1\fermata | % m.31
  \time 7/8 f8\snappizzicato\sfz g8\mp a8\snappizzicato\sfz r8 a8\snappizzicato b8\mp r8 | % m.32
  \time 9/8 a8\snappizzicato\sfz b8\mp c'8\snappizzicato\sfz r8 c'8\snappizzicato d'8\mp d'8\snappizzicato\sfz r8 r8 | % m.33
  \time 7/8 d'8\snappizzicato e'8\mp f'8\snappizzicato\sfz r8 g'8\snappizzicato g'8\mp r8 | % m.34
  \time 9/8 g'8\snappizzicato\sfz g'8\mp a'8\snappizzicato\sfz r8 a'8\snappizzicato b'8\mp b'8\snappizzicato\sfz r8 r8 | % m.35
  \time 7/8 b'8\snappizzicato c''8\mp d''8\snappizzicato\sfz r8 e''8\snappizzicato e''8\mp r8 | % m.36
  \time 9/8 e8\snappizzicato\sfz e8\mp g8\snappizzicato\sfz r8 g8\snappizzicato g8\mp g8\snappizzicato\sfz r8 r8 | % m.37
  \time 7/8 a8\snappizzicato a8\mp b8\snappizzicato\sfz r8 c'8\snappizzicato d'8\mp r8 | % m.38
  \time 9/8 c'8\snappizzicato\sfz d'8\mp e'8\snappizzicato\sfz r8 e'8\snappizzicato e'8\mp e'8\snappizzicato\sfz r8 r8 | % m.39
  \time 7/8 f'8\snappizzicato g'8\mp a'8\snappizzicato\sfz r8 a'8\snappizzicato b'8\mp r8 | % m.40
  \time 9/8 a'8\snappizzicato\sfz b'8\mp c''8\snappizzicato\sfz r8 c''8\snappizzicato d''8\mp d''8\snappizzicato\sfz r8 r8 | % m.41
  \time 7/8 d''8\snappizzicato e''8\mp f8\snappizzicato\sfz r8 g8\snappizzicato g8\mp r8 | % m.42
  \time 9/8 g8\snappizzicato\sfz g8\mp a8\snappizzicato\sfz r8 a8\snappizzicato b8\mp b8\snappizzicato\sfz r8 r8 | % m.43
  b8\snappizzicato\mp c'8 d'8\snappizzicato r8 d'8\snappizzicato e'8 e'8\snappizzicato r8 f'8 | % m.44
  e'8\snappizzicato r8 g'8\snappizzicato f'8 g'8\snappizzicato r8 a'8\snappizzicato a'8 b'8 | % m.45
  \time 7/8 a'8\snappizzicato\mf r8 c''8\snappizzicato b'8 d''8\snappizzicato r8 c''8 | % m.46
  d''8\snappizzicato r8 e''8\snappizzicato d''8 f8\snappizzicato r8 r8 | % m.47
  \time 5/8 f8\snappizzicato\f g8 a8\snappizzicato r8 a8 | % m.48
  a8\snappizzicato r8 c'8\snappizzicato b8 b8 | % m.49
  \time 4/8 b'''8\snappizzicato\ff r8 d'''8\snappizzicato c'''8 | % m.50
  \time 3/8 d'''8\snappizzicato\fff r8 e'''8 | % m.51
  \time 2/8 dis'''8\snappizzicato r8 | % m.52
  \time 4/8 e'''8\snappizzicato\ffff fis'''8\snappizzicato gis'''8\snappizzicato g'''8\snappizzicato | % m.53
  gis'''8\snappizzicato ais'''8\snappizzicato c'''8\snappizzicato b'''8\snappizzicato | % m.54
  c'''8\snappizzicato d'''8\snappizzicato e'''8\snappizzicato dis'''8\snappizzicato | % m.55
  \time 4/4 R1\fermata | % m.56
  \time 7/8 d'''8\snappizzicato\sfz d'''8\mf dis'''8\snappizzicato\sfz r8 e'''8\snappizzicato f'''8\mf dis'''8 | % m.57
  \time 9/8 e'''8\snappizzicato\sfz r8 g'''8\snappizzicato f'''8\mf g'''8\snappizzicato\sfz r8 gis'''8\snappizzicato a'''8\mf r8 | % m.58
  \time 7/8 a'''8\snappizzicato\sfz d'''8\mf d'''8\snappizzicato\sfz r8 d'''8\snappizzicato d'''8\mf d'''8 | % m.59
  \time 9/8 d'''8\snappizzicato\sfz r8 e'''8\snappizzicato d'''8\mf e'''8\snappizzicato\sfz r8 f'''8\snappizzicato fis'''8\mf r8 | % m.60
  \time 7/8 fis'''8\snappizzicato\sfz g'''8\mf a'''8\snappizzicato\sfz r8 d'''8\snappizzicato d'''8\mf a'''8 | % m.61
  \time 9/8 d'''8\snappizzicato\sfz r8 d'''8\snappizzicato d'''8\mf d'''8\snappizzicato\sfz r8 d'''8\snappizzicato dis'''8\mf r8 | % m.62
  \time 7/8 dis'''8\snappizzicato\sfz e'''8\mf fis'''8\snappizzicato\sfz r8 g'''8\snappizzicato gis'''8\mf fis'''8 | % m.63
  \time 9/8 g'''8\snappizzicato\sfz r8 d'''8\snappizzicato gis'''8\mf d'''8\snappizzicato\sfz r8 d'''8\snappizzicato d'''8\mf r8 | % m.64
  d'''8\snappizzicato\mp d'''8 dis'''8\snappizzicato r8 dis'''8\snappizzicato e'''8 e'''8\snappizzicato r8 r8 | % m.65
  f'''8\snappizzicato fis'''8 gis'''8\snappizzicato r8 gis'''8\snappizzicato a'''8 a'''8\snappizzicato r8 d'''8 | % m.66
  \time 7/8 d'''8\snappizzicato\mf r8 d'''8\snappizzicato d'''8 d'''8\snappizzicato r8 r8 | % m.67
  \time 5/8 d'''8\snappizzicato\f dis'''8 fis'''8\snappizzicato r8 f'''8 | % m.68
  \time 4/8 f'''8\snappizzicato\ff r8 gis'''8\snappizzicato fis'''8 | % m.69
  \time 3/8 gis'''8\snappizzicato\fff r8 r8 | % m.70
  \time 2/8 a'''8\snappizzicato ais'''8 | % m.71
  \time 4/8 ais'''8\snappizzicato\ffff c'''8\snappizzicato d'''8\snappizzicato cis'''8\snappizzicato | % m.72
  d'''8\snappizzicato e'''8\snappizzicato fis'''8\snappizzicato f'''8\snappizzicato | % m.73
  fis'''8\snappizzicato gis'''8\snappizzicato ais'''8\snappizzicato a'''8\snappizzicato | % m.74
  \time 4/4 R1\fermata | % m.75
  \time 7/8 d'8\snappizzicato\sfz r8 f'8\snappizzicato dis'8\f fis'8\snappizzicato\sfz r8 f'8\f | % m.76
  \time 9/8 fis'8\snappizzicato\sfz r8 a'8\snappizzicato g'8\f a'8\snappizzicato\sfz r8 ais'8\snappizzicato b'8\f c''8 | % m.77
  \time 7/8 b'8\snappizzicato\sfz r8 d''8\snappizzicato c''8\f dis''8\snappizzicato\sfz r8 d''8\f | % m.78
  \time 9/8 dis8\snappizzicato\sfz r8 fis8\snappizzicato e8\f fis8\snappizzicato\sfz r8 g8\snappizzicato gis8\f a8 | % m.79
  \time 7/8 gis8\snappizzicato\sfz r8 b8\snappizzicato a8\f c'8\snappizzicato\sfz r8 b8\f | % m.80
  \time 9/8 c'8\snappizzicato\sfz r8 dis'8\snappizzicato cis'8\f dis'8\snappizzicato\sfz r8 e'8\snappizzicato f'8\f fis'8 | % m.81
  f'8\snappizzicato\mp r8 gis'8\snappizzicato fis'8 gis'8\snappizzicato r8 a'8\snappizzicato ais'8 r8 | % m.82
  ais'8\snappizzicato b'8 cis''8\snappizzicato r8 cis''8\snappizzicato d''8 d''8\snappizzicato r8 r8 | % m.83
  \time 7/8 dis8\snappizzicato\mf e8 fis8\snappizzicato r8 g8\snappizzicato gis8 r8 | % m.84
  \time 5/8 g8\snappizzicato\f gis8 b8\snappizzicato r8 r8 | % m.85
  \time 4/8 ais'''8\snappizzicato\ff b'''8 cis'''8\snappizzicato r8 | % m.86
  \time 3/8 cis'''8\snappizzicato\fff d'''8 r8 | % m.87
  \time 2/8 d'''8\snappizzicato dis'''8 | % m.88
  \time 4/8 dis'''8\snappizzicato\ffff f'''8\snappizzicato g'''8\snappizzicato fis'''8\snappizzicato | % m.89
  g'''8\snappizzicato a'''8\snappizzicato b'''8\snappizzicato ais'''8\snappizzicato | % m.90
  b'''8\snappizzicato cis'''8\snappizzicato dis'''8\snappizzicato d'''8\snappizzicato | % m.91
  c''''8->\fffff c''''8-> c''''8-> c''''8-> | % m.92
  c''''8-> c''''8-> c''''8-> c''''8-> | % m.93
  c''''8-> c''''8-> c''''8-> c''''8-> | % m.94
  c''''8-> c''''8-> c''''8-> c''''8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Violins I (Arco)"
    shortInstrumentName = "Vln. I"
    midiInstrument = "string ensemble 1"
  } {
  \clef treble
  \time 7/8 gis'2..\mf | % m.1
  \time 9/8 b'2.~ b'4. | % m.2
  \time 7/8 cis''2.. | % m.3
  \time 9/8 dis''2.~ dis''4. | % m.4
  \time 7/8 fis''2.. | % m.5
  \time 9/8 gis''2.~ gis''4. | % m.6
  \time 7/8 b''2.. | % m.7
  \time 9/8 cis'''2.~ cis'''4. | % m.8
  \time 7/8 dis'''2.. | % m.9
  \time 9/8 fis'''2.~ fis'''4. | % m.10
  \time 7/8 gis'''2.. | % m.11
  \time 9/8 ais'''2.~ ais'''4. | % m.12
  \time 7/8 cis''''2.. | % m.13
  \time 9/8 dis''''2.~ dis''''4. | % m.14
  \time 7/8 fis''''2..\mf\> | % m.15
  \time 9/8 gis''''2.\pppp^"al niente"~ gis''''4. | % m.16
  a2.\pppp\<~ a4. | % m.17
  a2.~ a4. | % m.18
  \time 7/8 c'2.. | % m.19
  dis'2..\mf | % m.20
  \time 5/8 f'2~ f'8 | % m.21
  gis'2~ gis'8 | % m.22
  \time 4/8 f'''2\ff | % m.23
  g'''2 | % m.24
  \time 3/8 ais'''4.\fff | % m.25
  c''''4. | % m.26
  \time 2/8 dis''''4 | % m.27
  \time 4/8 f''''2\ffff | % m.28
  g''''2 | % m.29
  ais''''2 | % m.30
  \time 4/4 R1\fermata | % m.31
  \time 7/8 c''''2..\mf | % m.32
  \time 9/8 d''''2.~ d''''4. | % m.33
  \time 7/8 e''''2..\mf\> | % m.34
  \time 9/8 g''''2.\pppp^"al niente"~ g''''4. | % m.35
  \time 7/8 a2..\pppp\< | % m.36
  \time 9/8 a2.~ a4. | % m.37
  \time 7/8 c'2.. | % m.38
  \time 9/8 dis'2.\mf~ dis'4. | % m.39
  \time 7/8 f'2.. | % m.40
  \time 9/8 gis'2.~ gis'4. | % m.41
  \time 7/8 ais'2.. | % m.42
  \time 9/8 c''2.~ c''4. | % m.43
  dis''2.~ dis''4. | % m.44
  f''2.~ f''4. | % m.45
  \time 7/8 gis''2.. | % m.46
  ais''2.. | % m.47
  \time 5/8 c'''2~ c'''8 | % m.48
  dis'''2~ dis'''8 | % m.49
  \time 4/8 dis''''2\ff | % m.50
  \time 3/8 fis''''4.\fff | % m.51
  \time 2/8 gis''''4 | % m.52
  \time 4/8 b''''2\ffff | % m.53
  c'''2 | % m.54
  dis'''2 | % m.55
  \time 4/4 R1\fermata | % m.56
  \time 7/8 dis'''2..\pppp\< | % m.57
  \time 9/8 fis'''2.~ fis'''4. | % m.58
  \time 7/8 d'''2.. | % m.59
  \time 9/8 f'''2.\mf~ f'''4. | % m.60
  \time 7/8 g'''2.. | % m.61
  \time 9/8 d'''2.~ d'''4. | % m.62
  \time 7/8 e'''2.. | % m.63
  \time 9/8 fis'''2.~ fis'''4. | % m.64
  a'''2.~ a'''4. | % m.65
  dis'''2.~ dis'''4. | % m.66
  \time 7/8 fis'''2.. | % m.67
  \time 5/8 gis'''2~ gis'''8 | % m.68
  \time 4/8 gis'''2\ff | % m.69
  \time 3/8 b'''4.\fff | % m.70
  \time 2/8 cis''''4 | % m.71
  \time 4/8 dis''''2\ffff | % m.72
  fis''''2 | % m.73
  gis''''2 | % m.74
  \time 4/4 R1\fermata | % m.75
  \time 7/8 a''''2..\mf\> | % m.76
  \time 9/8 b''''2.\pppp^"al niente"~ b''''4. | % m.77
  \time 7/8 a2..\pppp\< | % m.78
  \time 9/8 a2.~ a4. | % m.79
  \time 7/8 c'2.. | % m.80
  \time 9/8 dis'2.\mf~ dis'4. | % m.81
  f'2.~ f'4. | % m.82
  gis'2.~ gis'4. | % m.83
  \time 7/8 ais'2.. | % m.84
  \time 5/8 c''2~ c''8 | % m.85
  \time 4/8 gis''''2\ff | % m.86
  \time 3/8 ais''''4.\fff | % m.87
  \time 2/8 c'''4 | % m.88
  \time 4/8 d'''2\ffff | % m.89
  f'''2 | % m.90
  g'''2 | % m.91
  c'''''8->\fffff c'''''8-> c'''''8-> c'''''8-> | % m.92
  c'''''8-> c'''''8-> c'''''8-> c'''''8-> | % m.93
  c'''''8-> c'''''8-> c'''''8-> c'''''8-> | % m.94
  c'''''8-> c'''''8-> c'''''8-> c'''''8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Violins II (Arco)"
    shortInstrumentName = "Vln. II"
    midiInstrument = "string ensemble 1"
  } {
  \clef treble
  \time 7/8 dis''2..\mf | % m.1
  \time 9/8 f''2.~ f''4. | % m.2
  \time 7/8 g''2.. | % m.3
  \time 9/8 a''2.~ a''4. | % m.4
  \time 7/8 b''2.. | % m.5
  \time 9/8 cis'''2.~ cis'''4. | % m.6
  \time 7/8 dis'''2.. | % m.7
  \time 9/8 e'''2.~ e'''4. | % m.8
  \time 7/8 fis'''2..\mf\> | % m.9
  \time 9/8 gis'''2.\pppp^"al niente"~ gis'''4. | % m.10
  \time 7/8 gis2..\pppp\< | % m.11
  \time 9/8 gis2.~ gis4. | % m.12
  \time 7/8 b2.. | % m.13
  \time 9/8 cis'2.\mf~ cis'4. | % m.14
  \time 7/8 dis'2.. | % m.15
  \time 9/8 f'2.~ f'4. | % m.16
  g'2.~ g'4. | % m.17
  a'2.~ a'4. | % m.18
  \time 7/8 ais'2.. | % m.19
  c''2.. | % m.20
  \time 5/8 d''2~ d''8 | % m.21
  e''2~ e''8 | % m.22
  \time 4/8 e'''2\ff | % m.23
  f'''2 | % m.24
  \time 3/8 g'''4.\fff | % m.25
  a'''4. | % m.26
  \time 2/8 b'''4 | % m.27
  \time 4/8 c''''2\ffff | % m.28
  cis'''2 | % m.29
  dis'''2 | % m.30
  \time 4/4 R1\fermata | % m.31
  \time 7/8 gis2..\pppp\< | % m.32
  \time 9/8 b2.~ b4. | % m.33
  \time 7/8 cis'2..\mf | % m.34
  \time 9/8 dis'2.~ dis'4. | % m.35
  \time 7/8 f'2.. | % m.36
  \time 9/8 g'2.~ g'4. | % m.37
  \time 7/8 a'2.. | % m.38
  \time 9/8 b'2.~ b'4. | % m.39
  \time 7/8 c''2.. | % m.40
  \time 9/8 d''2.~ d''4. | % m.41
  \time 7/8 e''2.. | % m.42
  \time 9/8 fis''2.~ fis''4. | % m.43
  gis''2.~ gis''4. | % m.44
  ais''2.~ ais''4. | % m.45
  \time 7/8 b''2.. | % m.46
  cis'''2.. | % m.47
  \time 5/8 dis'''2~ dis'''8 | % m.48
  f'''2~ f'''8 | % m.49
  \time 4/8 a'''2\ff | % m.50
  \time 3/8 ais'''4.\fff | % m.51
  \time 2/8 c''''4 | % m.52
  \time 4/8 d'''2\ffff | % m.53
  dis'''2 | % m.54
  f'''2 | % m.55
  \time 4/4 R1\fermata | % m.56
  \time 7/8 f'''2..\mf | % m.57
  \time 9/8 fis'''2.~ fis'''4. | % m.58
  \time 7/8 gis'''2.. | % m.59
  \time 9/8 d'''2.~ d'''4. | % m.60
  \time 7/8 e'''2.. | % m.61
  \time 9/8 fis'''2.~ fis'''4. | % m.62
  \time 7/8 gis'''2.. | % m.63
  \time 9/8 d'''2.~ d'''4. | % m.64
  dis'''2.~ dis'''4. | % m.65
  f'''2.~ f'''4. | % m.66
  \time 7/8 g'''2.. | % m.67
  \time 5/8 a'''2~ a'''8 | % m.68
  \time 4/8 c'''2\ff | % m.69
  \time 3/8 d'''4.\fff | % m.70
  \time 2/8 e'''4 | % m.71
  \time 4/8 f'''2\ffff | % m.72
  gis'''2 | % m.73
  ais'''2 | % m.74
  \time 4/4 R1\fermata | % m.75
  \time 7/8 cis'2..\pppp\< | % m.76
  \time 9/8 dis'2.\mf~ dis'4. | % m.77
  \time 7/8 f'2.. | % m.78
  \time 9/8 g'2.~ g'4. | % m.79
  \time 7/8 a'2.. | % m.80
  \time 9/8 ais'2.~ ais'4. | % m.81
  c''2.~ c''4. | % m.82
  d''2.~ d''4. | % m.83
  \time 7/8 e''2.. | % m.84
  \time 5/8 fis''2~ fis''8 | % m.85
  \time 4/8 d'''2\ff | % m.86
  \time 3/8 e'''4.\fff | % m.87
  \time 2/8 fis'''4 | % m.88
  \time 4/8 g'''2\ffff | % m.89
  a'''2 | % m.90
  b'''2 | % m.91
  c''''8->\fffff c''''8-> c''''8-> c''''8-> | % m.92
  c''''8-> c''''8-> c''''8-> c''''8-> | % m.93
  c''''8-> c''''8-> c''''8-> c''''8-> | % m.94
  c''''8-> c''''8-> c''''8-> c''''8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Violas (Arco)"
    shortInstrumentName = "Vla."
    midiInstrument = "string ensemble 1"
  } {
  \clef alto
  \time 7/8 dis''2..\mf | % m.1
  \time 9/8 f''2.~ f''4. | % m.2
  \time 7/8 fis''2.. | % m.3
  \time 9/8 gis''2.\mf\>~ gis''4. | % m.4
  \time 7/8 ais''2..\pppp^"al niente" | % m.5
  \time 9/8 cis2.\pppp\<~ cis4. | % m.6
  \time 7/8 cis2.. | % m.7
  \time 9/8 dis2.~ dis4. | % m.8
  \time 7/8 f2..\mf | % m.9
  \time 9/8 g2.~ g4. | % m.10
  \time 7/8 a2.. | % m.11
  \time 9/8 ais2.~ ais4. | % m.12
  \time 7/8 c'2.. | % m.13
  \time 9/8 cis'2.~ cis'4. | % m.14
  \time 7/8 dis'2.. | % m.15
  \time 9/8 f'2.~ f'4. | % m.16
  fis'2.~ fis'4. | % m.17
  gis'2.~ gis'4. | % m.18
  \time 7/8 ais'2.. | % m.19
  b'2.. | % m.20
  \time 5/8 cis''2~ cis''8 | % m.21
  d''2~ d''8 | % m.22
  \time 4/8 c'''2\ff | % m.23
  c'''2 | % m.24
  \time 3/8 c'''4.\fff | % m.25
  c'''4. | % m.26
  \time 2/8 c'''4 | % m.27
  \time 4/8 c'''2\ffff | % m.28
  c'''2 | % m.29
  c'''2 | % m.30
  \time 4/4 R1\fermata | % m.31
  \time 7/8 a2..\mf | % m.32
  \time 9/8 b2.~ b4. | % m.33
  \time 7/8 cis'2.. | % m.34
  \time 9/8 d'2.~ d'4. | % m.35
  \time 7/8 e'2.. | % m.36
  \time 9/8 f'2.~ f'4. | % m.37
  \time 7/8 g'2.. | % m.38
  \time 9/8 a'2.~ a'4. | % m.39
  \time 7/8 ais'2.. | % m.40
  \time 9/8 c''2.~ c''4. | % m.41
  \time 7/8 d''2.. | % m.42
  \time 9/8 dis''2.~ dis''4. | % m.43
  f''2.~ f''4. | % m.44
  fis''2.~ fis''4. | % m.45
  \time 7/8 gis''2..\mf\> | % m.46
  ais''2..\pppp^"al niente" | % m.47
  \time 5/8 cis2\pppp\<~ cis8 | % m.48
  cis2~ cis8 | % m.49
  \time 4/8 c'''2\ff | % m.50
  \time 3/8 c'''4.\fff | % m.51
  \time 2/8 c'''4 | % m.52
  \time 4/8 c'''2\ffff | % m.53
  c'''2 | % m.54
  c'''2 | % m.55
  \time 4/4 R1\fermata | % m.56
  \time 7/8 dis2..\mf | % m.57
  \time 9/8 f2.~ f4. | % m.58
  \time 7/8 fis2.. | % m.59
  \time 9/8 gis2.~ gis4. | % m.60
  \time 7/8 ais2.. | % m.61
  \time 9/8 b2.~ b4. | % m.62
  \time 7/8 c2.. | % m.63
  \time 9/8 d2.~ d4. | % m.64
  dis2.~ dis4. | % m.65
  f2.\mf\>~ f4. | % m.66
  \time 7/8 g2..\pppp^"al niente" | % m.67
  \time 5/8 cis2\pppp\<~ cis8 | % m.68
  \time 4/8 c'''2\ff | % m.69
  \time 3/8 c'''4.\fff | % m.70
  \time 2/8 c'''4 | % m.71
  \time 4/8 c'''2\ffff | % m.72
  c'''2 | % m.73
  c'''2 | % m.74
  \time 4/4 R1\fermata | % m.75
  \time 7/8 d'2..\mf | % m.76
  \time 9/8 e'2.~ e'4. | % m.77
  \time 7/8 f'2.. | % m.78
  \time 9/8 g'2.~ g'4. | % m.79
  \time 7/8 a'2.. | % m.80
  \time 9/8 ais'2.~ ais'4. | % m.81
  c''2.~ c''4. | % m.82
  cis''2.~ cis''4. | % m.83
  \time 7/8 dis''2.. | % m.84
  \time 5/8 f''2~ f''8 | % m.85
  \time 4/8 c'''2\ff | % m.86
  \time 3/8 c'''4.\fff | % m.87
  \time 2/8 c'''4 | % m.88
  \time 4/8 c'''2\ffff | % m.89
  c'''2 | % m.90
  c'''2 | % m.91
  c'''8->\fffff c'''8-> c'''8-> c'''8-> | % m.92
  c'''8-> c'''8-> c'''8-> c'''8-> | % m.93
  c'''8-> c'''8-> c'''8-> c'''8-> | % m.94
  c'''8-> c'''8-> c'''8-> c'''8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Violoncellos (Arco)"
    shortInstrumentName = "Vc."
    midiInstrument = "string ensemble 1"
  } {
  \clef bass
  \time 7/8 c,2..\pppp\< | % m.1
  \time 9/8 d,2.~ d,4. | % m.2
  \time 7/8 e,2.. | % m.3
  \time 9/8 fis,2.\mf~ fis,4. | % m.4
  \time 7/8 gis,2.. | % m.5
  \time 9/8 ais,2.~ ais,4. | % m.6
  \time 7/8 b,2.. | % m.7
  \time 9/8 cis2.~ cis4. | % m.8
  \time 7/8 dis2.. | % m.9
  \time 9/8 e2.~ e4. | % m.10
  \time 7/8 fis2.. | % m.11
  \time 9/8 g2.~ g4. | % m.12
  \time 7/8 a2.. | % m.13
  \time 9/8 b2.~ b4. | % m.14
  \time 7/8 c'2.. | % m.15
  \time 9/8 d'2.~ d'4. | % m.16
  e'2.~ e'4. | % m.17
  f'2.~ f'4. | % m.18
  \time 7/8 g'2..\mf\> | % m.19
  a'2..\pppp^"al niente" | % m.20
  \time 5/8 cis,2\pppp\<~ cis,8 | % m.21
  cis,2~ cis,8 | % m.22
  \time 4/8 b,2\ff | % m.23
  c,2 | % m.24
  \time 3/8 d,4.\fff | % m.25
  dis,4. | % m.26
  \time 2/8 f,4 | % m.27
  \time 4/8 g,2\ffff | % m.28
  gis,2 | % m.29
  ais,2 | % m.30
  \time 4/4 R1\fermata | % m.31
  \time 7/8 a2..\mf | % m.32
  \time 9/8 ais2.~ ais4. | % m.33
  \time 7/8 c'2.. | % m.34
  \time 9/8 cis'2.~ cis'4. | % m.35
  \time 7/8 dis'2.. | % m.36
  \time 9/8 f'2.~ f'4. | % m.37
  \time 7/8 fis'2.. | % m.38
  \time 9/8 gis'2.\mf\>~ gis'4. | % m.39
  \time 7/8 ais'2..\pppp^"al niente" | % m.40
  \time 9/8 cis,2.\pppp\<~ cis,4. | % m.41
  \time 7/8 cis,2.. | % m.42
  \time 9/8 dis,2.~ dis,4. | % m.43
  f,2.\mf~ f,4. | % m.44
  g,2.~ g,4. | % m.45
  \time 7/8 a,2.. | % m.46
  ais,2.. | % m.47
  \time 5/8 c2~ c8 | % m.48
  cis2~ cis8 | % m.49
  \time 4/8 dis,2\ff | % m.50
  \time 3/8 f,4.\fff | % m.51
  \time 2/8 fis,4 | % m.52
  \time 4/8 gis,2\ffff | % m.53
  ais,2 | % m.54
  c2 | % m.55
  \time 4/4 R1\fermata | % m.56
  \time 7/8 e,2..\mf | % m.57
  \time 9/8 c,2.~ c,4. | % m.58
  \time 7/8 cis,2..\mf\> | % m.59
  \time 9/8 dis,2.\pppp^"al niente"~ dis,4. | % m.60
  \time 7/8 cis,2..\pppp\< | % m.61
  \time 9/8 cis,2.~ cis,4. | % m.62
  \time 7/8 dis,2.. | % m.63
  \time 9/8 f,2.\mf~ f,4. | % m.64
  cis,2.~ cis,4. | % m.65
  dis,2.~ dis,4. | % m.66
  \time 7/8 e,2.. | % m.67
  \time 5/8 c,2~ c,8 | % m.68
  \time 4/8 gis,2\ff | % m.69
  \time 3/8 ais,4.\fff | % m.70
  \time 2/8 c4 | % m.71
  \time 4/8 cis,2\ffff | % m.72
  d,2 | % m.73
  e,2 | % m.74
  \time 4/4 R1\fermata | % m.75
  \time 7/8 d'2..\mf | % m.76
  \time 9/8 e'2.~ e'4. | % m.77
  \time 7/8 fis'2.. | % m.78
  \time 9/8 g'2.\mf\>~ g'4. | % m.79
  \time 7/8 a'2..\pppp^"al niente" | % m.80
  \time 9/8 cis,2.\pppp\<~ cis,4. | % m.81
  cis,2.~ cis,4. | % m.82
  dis,2.~ dis,4. | % m.83
  \time 7/8 f,2..\mf | % m.84
  \time 5/8 g,2~ g,8 | % m.85
  \time 4/8 b,2\ff | % m.86
  \time 3/8 c,4.\fff | % m.87
  \time 2/8 cis,4 | % m.88
  \time 4/8 dis,2\ffff | % m.89
  f,2 | % m.90
  fis,2 | % m.91
  c,8->\fffff c,8-> c,8-> c,8-> | % m.92
  c,8-> c,8-> c,8-> c,8-> | % m.93
  c,8-> c,8-> c,8-> c,8-> | % m.94
  c,8-> c,8-> c,8-> c,8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
    \new Staff \with {
    instrumentName = "Contrabasses (Arco)"
    shortInstrumentName = "Cb."
    midiInstrument = "string ensemble 1"
  } {
  \clef bass
  \time 7/8 d,,2..\pppp\< | % m.1
  \time 9/8 e,,2.~ e,,4. | % m.2
  \time 7/8 fis,,2..\mf | % m.3
  \time 9/8 gis,,2.~ gis,,4. | % m.4
  \time 7/8 a,,2.. | % m.5
  \time 9/8 ais,,2.~ ais,,4. | % m.6
  \time 7/8 c,2.. | % m.7
  \time 9/8 cis,2.~ cis,4. | % m.8
  \time 7/8 dis,2.. | % m.9
  \time 9/8 e,2.~ e,4. | % m.10
  \time 7/8 f,2.. | % m.11
  \time 9/8 g,2.~ g,4. | % m.12
  \time 7/8 gis,2.. | % m.13
  \time 9/8 ais,2.~ ais,4. | % m.14
  \time 7/8 b,2.. | % m.15
  \time 9/8 c2.~ c4. | % m.16
  d2.~ d4. | % m.17
  dis2.\mf\>~ dis4. | % m.18
  \time 7/8 f2..\pppp^"al niente" | % m.19
  cis,,2..\pppp\< | % m.20
  \time 5/8 cis,,2~ cis,,8 | % m.21
  dis,,2~ dis,,8 | % m.22
  \time 4/8 d,,2\ff | % m.23
  e,,2 | % m.24
  \time 3/8 fis,,4.\fff | % m.25
  a,,4. | % m.26
  \time 2/8 b,,4 | % m.27
  \time 4/8 d,2\ffff | % m.28
  e,2 | % m.29
  g,2 | % m.30
  \time 4/4 R1\fermata | % m.31
  \time 7/8 gis,2..\mf | % m.32
  \time 9/8 a,2.~ a,4. | % m.33
  \time 7/8 ais,2.. | % m.34
  \time 9/8 c2.~ c4. | % m.35
  \time 7/8 cis2.. | % m.36
  \time 9/8 dis2.\mf\>~ dis4. | % m.37
  \time 7/8 e2..\pppp^"al niente" | % m.38
  \time 9/8 cis,,2.\pppp\<~ cis,,4. | % m.39
  \time 7/8 cis,,2.. | % m.40
  \time 9/8 dis,,2.~ dis,,4. | % m.41
  \time 7/8 f,,2..\mf | % m.42
  \time 9/8 fis,,2.~ fis,,4. | % m.43
  g,,2.~ g,,4. | % m.44
  a,,2.~ a,,4. | % m.45
  \time 7/8 ais,,2.. | % m.46
  c,2.. | % m.47
  \time 5/8 cis,2~ cis,8 | % m.48
  d,2~ d,8 | % m.49
  \time 4/8 c,2\ff | % m.50
  \time 3/8 dis,4.\fff | % m.51
  \time 2/8 f,4 | % m.52
  \time 4/8 gis,2\ffff | % m.53
  ais,2 | % m.54
  c2 | % m.55
  \time 4/4 R1\fermata | % m.56
  \time 7/8 dis,2..\mf\> | % m.57
  \time 9/8 f,2.\pppp^"al niente"~ f,4. | % m.58
  \time 7/8 cis,,2..\pppp\< | % m.59
  \time 9/8 cis,2.~ cis,4. | % m.60
  \time 7/8 dis,2.. | % m.61
  \time 9/8 f,2.\mf~ f,4. | % m.62
  \time 7/8 c,2.. | % m.63
  \time 9/8 cis,2.~ cis,4. | % m.64
  dis,2.~ dis,4. | % m.65
  e,2.~ e,4. | % m.66
  \time 7/8 c,2.. | % m.67
  \time 5/8 cis,2~ cis,8 | % m.68
  \time 4/8 f,,2\ff | % m.69
  \time 3/8 gis,,4.\fff | % m.70
  \time 2/8 ais,,4 | % m.71
  \time 4/8 c,2\ffff | % m.72
  dis,2 | % m.73
  f,2 | % m.74
  \time 4/4 R1\fermata | % m.75
  \time 7/8 d2..\mf | % m.76
  \time 9/8 dis2.\mf\>~ dis4. | % m.77
  \time 7/8 f2..\pppp^"al niente" | % m.78
  \time 9/8 cis,,2.\pppp\<~ cis,,4. | % m.79
  \time 7/8 cis,,2.. | % m.80
  \time 9/8 dis,,2.~ dis,,4. | % m.81
  f,,2.\mf~ f,,4. | % m.82
  fis,,2.~ fis,,4. | % m.83
  \time 7/8 g,,2.. | % m.84
  \time 5/8 a,,2~ a,,8 | % m.85
  \time 4/8 g,2\ff | % m.86
  \time 3/8 a,4.\fff | % m.87
  \time 2/8 c4 | % m.88
  \time 4/8 cis,,2\ffff | % m.89
  e,,2 | % m.90
  fis,,2 | % m.91
  c,,8->\fffff c,,8-> c,,8-> c,,8-> | % m.92
  c,,8-> c,,8-> c,,8-> c,,8-> | % m.93
  c,,8-> c,,8-> c,,8-> c,,8-> | % m.94
  c,,8-> c,,8-> c,,8-> c,,8-. | % m.95
  \time 2/8 r4 \bar "||" | % m.96
  }
  >>
  >>
  \layout {
}
  \midi {
    \context {
      \Score
      midiChannelMapping = #'instrument
    }
  }
}
