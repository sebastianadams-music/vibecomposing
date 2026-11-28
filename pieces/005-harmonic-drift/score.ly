\version "2.24.4"

\header {
  title = "Harmonic Drift"
  subtitle = "Algorithmic Study for Flute, Oboe, Clarinet in Bb, and Bassoon"
  instrument = "Flute, Oboe, Clarinet in Bb, Bassoon"
  composer = "Sebastian Adams (2026-11-28, gemini-2.5-pro)"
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
  \tempo "Allegro" 4 = 120
  \time 4/4
  e''16(\mp\< a''16 cis'''16)\! r8 c'''16-.\mf bih''16.-. b''16.-. aisih''8-. ais''16-. aih''16.-. a''16.-. gisih''16-. | % m.1
  fis''16(\p\> f''16 e''16 dis''16 f''16 e''16 d''16 cis''16 dis''16 d''8)\! r16 e'''16-.\mf\> e''16-. b''16( e''16)\! | % m.2
  r16 d'16(\mp\< fis'16 a'16 bih'16 d''16 e''16 fis''16 gih''16 a''16)\! r16 gis''16-.\mf gih''16.-. g''16.-. fisih''16-. | % m.3
  fis''8-. fih''16-. f''16-. eih''16.-. e''16.-. disih''8-. r16 c'''16(\p\> b''16 ais''16 a''16 b''16 ais''16 | % m.4
  gis''8)\! c''16-.\mf\> c'''16-. c''16-. c''16( g'16 c'16)\! r16 g'16(\mp\< ais'16 cih''16 dis''16)\! r16 f''16-.\mf eih''16-. | % m.5
  e''16.-. disih''16.-. dis''8-. dih''16-. d''16.-. cisih''16.-. cis''16-. cis''16(\mp\> c''16 b'8)\! r8 | % m.6
  r16 e'''16-.\f\> e'''16-. e'''16-. e'''16-. e'''16-. gis'''16( e'''16 b''16 e'''16 e''16)\! r16 cis''16(\mf\< disih''16 fis''16)\! fis''16-.\f | % m.7
  fih''16-. f''16.-. eih''16.-. e''8-. disih''16-. r8. d''16(\mp\> cis''16 c''16 b'16 cis''16 c''16 | % m.8
  ais'16 a'8)\! gis''16-.\f\> gis'16-. gis''16-. gis'16-. dis''16( c''16 gis'16 dis'16)\! r8. cih''16(\mf\< dis''16 | % m.9
  f''16 g''16 gisih''16 ais''16 bih''16 cih'''16 d'''16 dis'''16)\! r16 c''16.-.\f bih'16.-. b'16-. r16 c'''16(\mp\> b''16 | % m.10
  ais''16 a''16 b''16 ais''16 gis''16 g''8)\! r16 e''16-.\f\> e'''16-. e''16-. e'''16-. e''16-. cisih'''16( b''16 gis''16 | % m.11
  e''16)\! r16 a'16(\mf\< b'16 cis''16 dih''16 e''16 fih''16 fisih''16 gis''16 a''16 ais''16)\! r8 dis''16-.\f dih''16-.~ | % m.12
  dih''32 d''16.-. cisih''8-. f''16(\mp\> e''16 dis''16 d''16 e''16 dis''16 cis''16 c''16 d''16 cis''8)\! r16 | % m.13
  fis''16-.\f\> fis'16-. fis'16( disih'16)\! r16 g'16(\mf\< a'16 aisih'16 c''16 cisih''16 dih''16 e''16 f''16 fis''16)\! r16 cis''16-.\f | % m.14
  cih''16.-. c''16.-. bih'16-. b'8-. aisih'16-. ais'16-. aih'16.-. a'16.-. gisih'8-. r16 f''16(\mp\> e''16 | % m.15
  dis''16 d''16 e''16 dis''16 cis''8)\! d''16-.\f\> d'''16-. d''16-. e''16( d''16 bih'16)\! r16 g'16(\mf\< c''16 e''16 | % m.16
  g''16)\! r16 c'''16-.\f bih''16-. b''16.-. aisih''16.-. ais''8-. aih''16-. a''16.-. gisih''16.-. gis''16-. d''16(\mp\> cis''16 | % m.17
  c''8)\! r8. f''16-.\f\> f'''16-. f''16-. f'''16-. f''16-. f'''16-. f''16-. c'''16( f''16 f'16)\! r16 | % m.18
  b'16(\mf\< dis''16 fis''16)\! c''16-.\f bih'16-. b'16.-. aisih'16.-. ais'8-. aih'16-. r8. e''16(\mp\> dis''16 | % m.19
  d''16 cis''16 dis''16 d''16 c''16 b'8)\! fis'''16-.\f\> fis'''16-. fis'''16-. fis'''16-. fis'''16( cis'''16 fis'''16 fis''16)\! r16 | % m.20
  r8 a'16(\mf\< c''16 dih''16 f''16 g''16 a''16 aisih''16 c'''16 cisih'''16 dih'''16)\! r16 d''16.-.\f cisih''16.-. | % m.21
  cis''8-. r8 b''16(\mf\> ais''16 a''16 gis''16 ais''16 a''16 g''16 fis''16 gis''16 g''8)\! fis''16-.\ff\> | % m.22
  ais''16( fis''16)\! r8. ais'16(\f\< cih''16 dis''16 f''16 g''16 gisih''16 ais''16 bih''16 cih'''16)\! cis''16-.\ff cih''16-. | % m.23
  c''16.-. bih'16.-. b'8-. aisih'16-. ais'16.-. aih'16.-. a'16-. r8 c''16(\mf\> b'16 ais'16 a'16 | % m.24
  b'8)\! cis'''16-.\ff\> cis''16-. cis'''16-. cis''16-. cis'''16-. cis''16-. gis''16( f''16 cis''16 gis'16 cis'16)\! r16 dih''16(\f\< f''16 | % m.25
  g''16 a''16 aisih''16)\! r8 gis''16.-.\ff gih''16.-. g''8-. ais''16(\mf\> a''16 gis''16 g''16 a''16 gis''16 | % m.26
  fis''16 f''8)\! r8. dis'''16-.\ff\> dis''16-. dis'''16-. dis''16-. dis'''16-. dis''16-. cih'''16( ais''16 g''16 dis''16 | % m.27
  ais'16)\! r8 fis''16(\f\< gis''16 ais''16 bih''16 cis'''16 dih'''16)\! fis''16.-.\ff fih''16.-. f''16-. fis''16(\mf\> f''16 e''16 | % m.28
  dis''16 f''16 e''16 d''8)\! r8 e'''16-.\ff\> e''16-. e'''16-. e''16-. e''16( cisih''16 b'16 gis'16)\! r16 | % m.29
  r16 e''16(\f\< fis''16 gih''16 a''16 aisih''16 bih''16 cis'''16 d'''16 dis'''16)\! r8. a''16.-.\ff gisih''16.-. | % m.30
  gis''8-. r16 g''16(\mf\> fis''16 f''16 e''16 fis''16 f''16 dis''16 d''16 e''8)\! r8 dis''16-.\ff\> | % m.31
  f''16( dis''16)\! r8 a'16(\f\< d''16 fis''16 a''16 bih''16 d'''16 e'''16 fis'''16)\! r8 c'''16-.\ff bih''16-. | % m.32
  b''16.-. aisih''16.-. ais''8-. aih''16-. a''16.-. gisih''16.-. gis''16-. r16 cis''16(\mf\> c''16 b'16 ais'8)\! | % m.33
  r8 d'''16-.\ff\> d''16-. d'''16-. d''16-. d'''16-. d''16-. d'''16-. d''16-. a''16( d''16 d'16)\! f''16(\f\< a''16 c'''16 | % m.34
  dih'''16)\! fis''16-.\ff fih''16.-. f''16.-. eih''8-. e''16-. disih''16.-. dis''16.-. dih''16-. ais''16(\mf\> a''16 gis''16 g''16 | % m.35
  a''16 gis''16 fis''16 f''16 g''16 fis''8)\! r16 d'''16-.\ff\> d''16-. d''16( a'16)\! r16 g'16(\f\< ais'16 cih''16 | % m.36
  dis''16 f''16 g''16 gisih''16 ais''16 bih''16)\! r16 f''16-.\ff eih''16.-. e''16.-. disih''16-. dis''8-. dih''16-. d''16-. | % m.37
  cisih''16.-. cis''16.-. cih''8-. r16 fis''16(\mf\> f''16 e''16 dis''16 f''16 e''16 d''8)\! f''16-.\ff\> f'''16-. | % m.38
  f''16-. a''16( f''16 c''16)\! r16 b'16(\f\< cisih''16 e''16 fis''16)\! r16 dis''16-.\ff dih''16-. d''16.-. cisih''16.-. cis''16-.~ | % m.39
  cis''16 cih''16-. c''16.-. bih'16.-. b'16-. b''16(\mf\> ais''16 a''8)\! r8. a''16-.\ff\> a'''16-. a''16-. | % m.40
  a'''16-. a''16-. e'''16( cis'''16 a''16 e''16 a'16)\! r16 disih''16(\f\< fis''16 gis''16)\! f''16-.\ff eih''16-. e''16.-. disih''16.-. | % m.41
  dis''8-. dih''16-. r8. d''16(\mf\> cis''16 c''16 b'16 cis''16 c''16 ais'16 a'8)\! cis'''16-.\ff\> | % m.42
  cis''16-. cis'''16-. cis''16-. aisih''16( gis''16 f''16 cis''16)\! r8. c''16(\f\< d''16 e''16 fih''16 g''16 gisih''16 | % m.43
  aih''16 b''16 c'''16 cis'''16)\! r16 cis''16.-.\ff cih''16.-. c''8-. r8 d''16(\mf\> cis''16 c''16 b'16 | % m.44
  cis''16 c''16 ais'16 a'16 b'16 ais'8)\! e''16-.\ff\> e''16( cisih''16)\! r8. g'16(\f\< a'16 aisih'16 | % m.45
  c''16 cisih''16 dih''16 e''16 f''16 fis''16)\! gis''16-.\ff gih''16-. g''16.-. fisih''16.-. fis''8-. fih''16-. f''16.-. eih''32-.~ | % m.46
  eih''16 e''16-. r8 c''16(\mf\> b'16 ais'16 a'16 b'8)\! cis'''16-.\ff\> cis''16-. cis'''16-. cis''16-. cis'''16-. cis''16-. | % m.47
  dis''16( cis''16 aisih'16 gis'16 f'16)\! r16 b'16(\f\< e''16 gis''16 b''16 cisih'''16)\! r8 f''16.-.\ff eih''16.-. | % m.48
  e''8-. f''16(\mf\> e''16 dis''16 d''16 e''16 dis''16 cis''16 c''8)\! r8. fis'''16-.\ff\> fis''16-. | % m.49
  fis'''16-. fis''16-. fis'''16-. fis''16-. fis'''16-. fis''16-. cis'''16( fis''16 fis'16)\! r8 f'16(\f\< a'16 c''16 dih''16 f''16 | % m.50
  g''16)\! f''16.-.\ff eih''16.-. e''16-. e''16(\mf\> dis''16 d''16 cis''16 dis''16 d''16 c''8)\! r8 d'''16-.\ff\> | % m.51
  d'''16-. d'''16-. d'''16-. d'''16( a'''16 d'''16 d''16)\! r8 e'16(\f\< g'16 aih'16 c''16 d''16 e''16 fih''16 | % m.52
  g''16 gisih''16)\! r8. a''16.-.\ff gisih''16.-. gis''8-. r16 g''16(\mf\> fis''16 f''16 e''16 fis''16 | % m.53
  f''16 dis''16 d''16 e''8)\! r8 f''16-.\ff\> a''16( f''16)\! r8 b'16(\f\< cisih''16 e''16 fis''16 | % m.54
  gis''16 aih''16 b''16 cih'''16)\! r8 d''16-.\ff cisih''16-. cis''16.-. cih''16.-. c''8-. bih'16-. b'16.-. aisih'32-.~ | % m.55
  aisih'16 ais'16-. r16 c''16(\mf\> b'16 ais'16 a'8)\! r8 c'''16-.\ff\> c''16-. c'''16-. c''16-. c'''16-. c''16-. | % m.56
  g''16( e''16 c''16 g'16 c'16)\! aih'16(\f\< c''16 d''16 e''16)\! c'''16-.\ff bih''16.-. b''16.-. aisih''8-. ais''16-. | % m.57
  aih''16.-. a''16.-. gisih''16-. cis''16(\mf\> c''16 b'16 ais'16 c''16 b'16 a'16 gis'16 ais'16 a'8)\! r16 | % m.58
  dis'''16-.\ff\> dis''16-. cih'''16( ais''16)\! r16 e''16(\f\< fis''16 gis''16 aih''16 b''16 cih'''16 cisih'''16 dis'''16 e'''16)\! r16 fis''16-.\ff | % m.59
  fih''16.-. f''16.-. eih''16-. e''8-. disih''16-. dis''16-. dih''16.-. d''16.-. cisih''8-. r16 a''16(\mf\> gis''16 | % m.60
  g''16 fis''16 gis''16 g''16 f''8)\! b'16-.\ff\> b''16-. b'16-. b'16( gisih'16 fis'16)\! r16 d''16(\f\< e''16 fih''16 | % m.61
  g''16)\! r16 cis''16-.\ff cih''16-. c''16.-. bih'16.-. b'8-. aisih'16-. ais'16.-. aih'16.-. a'16-. dis''16(\mf\> d''16 | % m.62
  cis''8)\! r8. e''16-.\f\> e'''16-. e''16-. e'''16-. e''16-. fis''16( e''16 cisih''16 b'16 gis'16)\! r16 | % m.63
  c''16(\mf\< f''16 a''16)\! f''16-.\f eih''16-. e''16.-. disih''16.-. dis''8-. dih''16-. r8. fis''16(\mp\> f''16 | % m.64
  e''16 dis''16 f''16 e''16 d''16 cis''8)\! fis''16-.\f\> fis'''16-. fis''16-. fis'''16-. fis''16-. cis'''16( fis''16 fis'16)\! r16 | % m.65
  r8 fis'16(\mf\< ais'16 cis''16 disih''16 fis''16 gis''16 ais''16 bih''16 cis'''16 dih'''16)\! r16 f''16.-.\f eih''16.-. | % m.66
  e''8-. r8 e''16(\mp\> dis''16 d''16 cis''16 dis''16 d''16 c''16 b'16 cis''16 c''8)\! d''16-.\f\> | % m.67
  d''16( a'16)\! r8. f'16(\mf\< gis'16 aisih'16 cis''16 dis''16 f''16 fisih''16 gis''16 aih''16)\! c'''16-.\f bih''16-. | % m.68
  b''16.-. aisih''16.-. ais''8-. aih''16-. a''16.-. gisih''16.-. gis''16-. r8 a''16(\mp\> gis''16 g''16 fis''16 | % m.69
  gis''8)\! gis'''16-.\f\> gis'''16-. gis'''16-. gis'''16-. gis'''16-. gis'''16-. c'''16( gis'''16 dis'''16 gis''16 gis'16)\! r16 cis''16(\mf\< disih''16 | % m.70
  fis''16 gis''16 ais''16)\! r8 f''16.-.\f eih''16.-. e''8-. e''16(\mp\> dis''16 d''16 cis''16 dis''16 d''16 | % m.71
  c''16 b'8)\! r8. dis'''16-.\f\> dis''16-. dis'''16-. dis''16-. dis'''16-. dis''16-. ais''16( g''16 dis''16 ais'16 | % m.72
  dis'16)\! r8 aisih'16(\mf\< cis''16 dis''16 f''16 fisih''16 gis''16)\! cis''16.-.\f cih''16.-. c''16-. cis''16(\mp\> c''16 b'16 | % m.73
  ais'16 c''16 b'16 a'8)\! r8 c'''16-.\f\> c''16-. c'''16-. c''16-. aih''16( g''16 e''16 c''16)\! r16 | % m.74
  r16 c''16(\mf\< d''16 e''16 fih''16 g''16 gisih''16 aih''16 b''16 c'''16)\! r8. c''16.-.\f bih'16.-. | % m.75
  b'8-. r16 c'''16(\mp\> b''16 ais''16 a''16 b''16 ais''16 gis''16 g''16 a''8)\! r8 cis''16-.\f\> | % m.76
  cis''16( aisih'16)\! r8 e''16(\mf\< fis''16 gih''16 a''16 aisih''16 bih''16 cis'''16 d'''16)\! r8 dis''16-.\f dih''16-. | % m.77
  d''16.-. cisih''16.-. cis''8-. cih''16-. c''16.-. bih'16.-. b'16-. r16 e''16(\mp\> dis''16 d''16 cis''8)\! | % m.78
  r8 f'''16-.\f\> f''16-. f'''16-. f''16-. f'''16-. f''16-. g''16( f''16 dih''16 c''16 a'16)\! d''16(\mp\< g''16 b''16 | % m.79
  d'''16)\! g''16-.\mf fisih''16.-. fis''16.-. fih''8-. f''16-. eih''16.-. e''16.-. disih''16-. a''16(\p\> gis''16 g''16 fis''16 | % m.80
  gis''16 g''16 f''16 e''16 fis''16 f''8)\! r16 ais''16-.\mf\> ais'16-. f''16( ais'16)\! r16 b'16(\mp\< dis''16 fis''16 | % m.81
  gisih''16 b''16 cis'''16 dis'''16 eih'''16 fis'''16)\! r16 c'''16-.\mf bih''16.-. b''16.-. aisih''16-. ais''8-. aih''16-. a''16-. | % m.82
  gisih''16.-. gis''16.-. gih''8-. r16 d''16(\p\> cis''16 c''16 b'16 cis''16 c''16 ais'8)\! dis''16-.\mf\> dis'''16-. | % m.83
  dis''16-. dis''16( ais'16 dis'16)\! r16 gis'16(\mp\< b'16 cisih''16 e''16)\! r16 e''16-.\mf disih''16-. dis''16.-. dih''16.-. d''16-.~ | % m.84
  d''16 cisih''16-. cis''16.-. cih''16.-. c''16-. f''16(\p\> e''16 dis''8)\! r8. f'''16-.\mf\> f'''16-. f'''16-. | % m.85
  f'''16-. f'''16-. a'''16( f'''16 c'''16 f'''16 f''16)\! r16 cis''16(\mp\< disih''16 fis''16)\! fis''16-.\mf fih''16-. f''16.-. eih''16.-. | % m.86
  e''8-. disih''16-. r8. fis''16(\p\> f''16 e''16 dis''16 f''16 e''16 d''16 cis''8)\! fis'''16-.\mf\> | % m.87
  fis''16-. fis'''16-. fis''16-. cis'''16( ais''16 fis''16 cis''16)\! r8. disih'16(\mp\< fis'16 gis'16 ais'16 bih'16 cis''16 | % m.88
  dih''16 disih''16 f''16 fis''16)\! r16 f''16.-.\mf eih''16.-. e''8-. r8 f''16(\p\> e''16 dis''16 d''16 | % m.89
  e''16 dis''16 cis''16 c''16 d''16 cis''8)\! e''16-.\mf\> cisih'''16( b''16)\! r8. e''16(\mp\< fis''16 gis''16)\! \bar "||" | % m.90
  }
    \new Staff \with {
    instrumentName = "Oboe"
    shortInstrumentName = "Ob."
    midiInstrument = "oboe"
  } {
  \clef treble
  \time 4/4
  r16 f'16(\mp\< ais'16 d''16 f''16)\! c''16-.\mf bih'16.-. b'16.-. aisih'8-. ais'16-. aih'16.-. a'16.-. gisih'16-. | % m.1
  fis''16(\p\> f''16 e''16 dis''16 f''16 e''16 d''16 cis''16 dis''16 d''8)\! r16 e''16-.\mp\> e'16-. b'16( e'16)\! | % m.2
  r16 d'16(\mp\< fis'16 a'16 bih'16 d''16 e''16 fis''16 gih''16 a''16)\! r16 gis''16-.\mf gih''16.-. g''16.-. fisih''16-. | % m.3
  fis''8-. fih''16-. f''16-. eih''16.-. e''16.-. disih''8-. r16 c''16(\p\> b'16 ais'16 a'16 b'16 ais'16 | % m.4
  gis'8)\! c''16-.\mp\> c'''16-. c''16-. c''16( g'16 c'16)\! r16 g'16(\mp\< ais'16 cih''16 dis''16)\! r16 f''16-.\mf eih''16-. | % m.5
  e''16.-. disih''16.-. dis''8-. dih''16-. d''16.-. cisih''16.-. cis''16-. cis''16(\mp\> c''16 b'8)\! r8 | % m.6
  r16 e'''16-.\mf\> e'''16-. e'''16-. e'''16-. e'''16-. gis''16( e'''16 b''16 e'''16 e''16)\! r16 cis''16(\mf\< disih''16 fis''16)\! fis''16-.\f | % m.7
  fih''16-. f''16.-. eih''16.-. e''8-. disih''16-. r8. d''16(\mp\> cis''16 c''16 b'16 cis''16 c''16 | % m.8
  ais'16 a'8)\! gis''16-.\mf\> gis'16-. gis''16-. gis'16-. dis''16( c''16 gis'16 dis'16)\! r8. cih'16(\mf\< dis'16 | % m.9
  f'16 g'16 gisih'16 ais'16 bih'16 cih''16 d''16 dis''16)\! r16 c''16.-.\f bih'16.-. b'16-. r16 c''16(\mp\> b'16 | % m.10
  ais'16 a'16 b'16 ais'16 gis'16 g'8)\! r16 e'16-.\mf\> e''16-. e'16-. e''16-. e'16-. cisih''16( b'16 gis'16 | % m.11
  e'16)\! r16 a'16(\mf\< b'16 cis''16 dih''16 e''16 fih''16 fisih''16 gis''16 a''16 ais''16)\! r8 dis''16-.\f dih''16-.~ | % m.12
  dih''32 d''16.-. cisih''8-. f''16(\mp\> e''16 dis''16 d''16 e''16 dis''16 cis''16 c''16 d''16 cis''8)\! r16 | % m.13
  fis''16-.\mf\> fis'16-. fis'16( disih'16)\! r16 g'16(\mf\< a'16 aisih'16 c''16 cisih''16 dih''16 e''16 f''16 fis''16)\! r16 cis''16-.\f | % m.14
  cih''16.-. c''16.-. bih'16-. b'8-. aisih'16-. ais'16-. aih'16.-. a'16.-. gisih'8-. r16 f''16(\mp\> e''16 | % m.15
  dis''16 d''16 e''16 dis''16 cis''8)\! d''16-.\mf\> d'''16-. d''16-. e''16( d''16 bih'16)\! r16 g'16(\mf\< c''16 e''16 | % m.16
  g''16)\! r16 c''16-.\f bih'16-. b'16.-. aisih'16.-. ais'8-. aih'16-. a'16.-. gisih'16.-. gis'16-. d''16(\mp\> cis''16 | % m.17
  c''8)\! r8. f''16-.\mf\> f''16-. f''16-. f''16-. f''16-. f''16-. f''16-. c'''16( f''16 f'16)\! r16 | % m.18
  b'16(\mf\< dis''16 fis''16)\! c''16-.\f bih'16-. b'16.-. aisih'16.-. ais'8-. aih'16-. r8. e''16(\mp\> dis''16 | % m.19
  d''16 cis''16 dis''16 d''16 c''16 b'8)\! fis''16-.\mf\> fis''16-. fis''16-. fis''16-. fis''16( cis'''16 fis''16 fis''16)\! r16 | % m.20
  r8 a'16(\mf\< c''16 dih''16 f''16 g''16 a''16 aisih''16 c'''16 cisih'''16 dih'''16)\! r16 d''16.-.\f cisih''16.-. | % m.21
  cis''8-. r8 b'16(\mf\> ais'16 a'16 gis'16 ais'16 a'16 g'16 fis'16 gis'16 g'8)\! fis'16-.\f\> | % m.22
  ais'16( fis'16)\! r8. ais'16(\f\< cih''16 dis''16 f''16 g''16 gisih''16 ais''16 bih''16 cih'''16)\! cis''16-.\ff cih''16-. | % m.23
  c''16.-. bih'16.-. b'8-. aisih'16-. ais'16.-. aih'16.-. a'16-. r8 c''16(\mf\> b'16 ais'16 a'16 | % m.24
  b'8)\! cis'''16-.\f\> cis''16-. cis'''16-. cis''16-. cis'''16-. cis''16-. gis''16( f''16 cis''16 gis'16 cis'16)\! r16 dih''16(\f\< f''16 | % m.25
  g''16 a''16 aisih''16)\! r8 gis'16.-.\ff gih'16.-. g'8-. ais'16(\mf\> a'16 gis'16 g'16 a'16 gis'16 | % m.26
  fis'16 f'8)\! r8. dis'''16-.\f\> dis''16-. dis'''16-. dis''16-. dis'''16-. dis''16-. cih'''16( ais''16 g''16 dis''16 | % m.27
  ais'16)\! r8 fis'16(\f\< gis'16 ais'16 bih'16 cis''16 dih''16)\! fis''16.-.\ff fih''16.-. f''16-. fis''16(\mf\> f''16 e''16 | % m.28
  dis''16 f''16 e''16 d''8)\! r8 e'''16-.\f\> e''16-. e'''16-. e''16-. e''16( cisih''16 b'16 gis'16)\! r16 | % m.29
  r16 e'16(\f\< fis'16 gih'16 a'16 aisih'16 bih'16 cis''16 d''16 dis''16)\! r8. a'16.-.\ff gisih'16.-. | % m.30
  gis'8-. r16 g''16(\mf\> fis''16 f''16 e''16 fis''16 f''16 dis''16 d''16 e''8)\! r8 dis''16-.\f\> | % m.31
  f''16( dis''16)\! r8 a''16(\f\< d'''16 fis''16 a''16 bih''16 d'''16 e'''16 fis''16)\! r8 c''16-.\ff bih'16-. | % m.32
  b'16.-. aisih'16.-. ais'8-. aih'16-. a'16.-. gisih'16.-. gis'16-. r16 cis''16(\mf\> c''16 b'16 ais'8)\! | % m.33
  r8 d'''16-.\f\> d''16-. d'''16-. d''16-. d'''16-. d''16-. d'''16-. d''16-. a''16( d''16 d'16)\! f'16(\f\< a'16 c''16 | % m.34
  dih''16)\! fis''16-.\ff fih''16.-. f''16.-. eih''8-. e''16-. disih''16.-. dis''16.-. dih''16-. ais'16(\mf\> a'16 gis'16 g'16 | % m.35
  a'16 gis'16 fis'16 f'16 g'16 fis'8)\! r16 d'''16-.\f\> d''16-. d''16( a'16)\! r16 g'16(\f\< ais'16 cih''16 | % m.36
  dis''16 f''16 g''16 gisih''16 ais''16 bih''16)\! r16 f''16-.\ff eih''16.-. e''16.-. disih''16-. dis''8-. dih''16-. d''16-. | % m.37
  cisih''16.-. cis''16.-. cih''8-. r16 fis''16(\mf\> f''16 e''16 dis''16 f''16 e''16 d''8)\! f'16-.\f\> f''16-. | % m.38
  f'16-. a'16( f'16 c'16)\! r16 b'16(\f\< cisih''16 e''16 fis''16)\! r16 dis''16-.\ff dih''16-. d''16.-. cisih''16.-. cis''16-.~ | % m.39
  cis''16 cih''16-. c''16.-. bih'16.-. b'16-. b'16(\mf\> ais'16 a'8)\! r8. a''16-.\f\> a''16-. a''16-. | % m.40
  a''16-. a''16-. e'''16( cis'''16 a''16 e'''16 a''16)\! r16 disih''16(\f\< fis''16 gis''16)\! f''16-.\ff eih''16-. e''16.-. disih''16.-. | % m.41
  dis''8-. dih''16-. r8. d''16(\mf\> cis''16 c''16 b'16 cis''16 c''16 ais'16 a'8)\! cis''16-.\f\> | % m.42
  cis'16-. cis''16-. cis'16-. aisih'16( gis'16 f'16 cis'16)\! r8. c''16(\f\< d''16 e''16 fih''16 g''16 gisih''16 | % m.43
  aih''16 b''16 c'''16 cis'''16)\! r16 cis''16.-.\ff cih''16.-. c''8-. r8 d''16(\mf\> cis''16 c''16 b'16 | % m.44
  cis''16 c''16 ais'16 a'16 b'16 ais'8)\! e''16-.\f\> e''16( cisih''16)\! r8. g'16(\f\< a'16 aisih'16 | % m.45
  c''16 cisih''16 dih''16 e''16 f''16 fis''16)\! gis''16-.\ff gih''16-. g''16.-. fisih''16.-. fis''8-. fih''16-. f''16.-. eih''32-.~ | % m.46
  eih''16 e''16-. r8 c''16(\mf\> b'16 ais'16 a'16 b'8)\! cis'''16-.\f\> cis''16-. cis'''16-. cis''16-. cis'''16-. cis''16-. | % m.47
  dis''16( cis''16 aisih'16 gis'16 f'16)\! r16 b'16(\f\< e''16 gis''16 b''16 cisih'''16)\! r8 f''16.-.\ff eih''16.-. | % m.48
  e''8-. f''16(\mf\> e''16 dis''16 d''16 e''16 dis''16 cis''16 c''8)\! r8. fis''16-.\f\> fis''16-. | % m.49
  fis''16-. fis''16-. fis''16-. fis''16-. fis''16-. fis''16-. cis'''16( fis''16 fis''16)\! r8 f'16(\f\< a'16 c''16 dih''16 f''16 | % m.50
  g''16)\! f''16.-.\ff eih''16.-. e''16-. e''16(\mf\> dis''16 d''16 cis''16 dis''16 d''16 c''8)\! r8 d'''16-.\f\> | % m.51
  d'''16-. d'''16-. d'''16-. d'''16( a''16 d'''16 d''16)\! r8 e'16(\f\< g'16 aih'16 c''16 d''16 e''16 fih''16 | % m.52
  g''16 gisih''16)\! r8. a'16.-.\ff gisih'16.-. gis'8-. r16 g''16(\mf\> fis''16 f''16 e''16 fis''16 | % m.53
  f''16 dis''16 d''16 e''8)\! r8 f'16-.\f\> a'16( f'16)\! r8 b'16(\f\< cisih''16 e''16 fis''16 | % m.54
  gis''16 aih''16 b''16 cih'''16)\! r8 d''16-.\ff cisih''16-. cis''16.-. cih''16.-. c''8-. bih'16-. b'16.-. aisih'32-.~ | % m.55
  aisih'16 ais'16-. r16 c''16(\mf\> b'16 ais'16 a'8)\! r8 c'''16-.\f\> c''16-. c'''16-. c''16-. c'''16-. c''16-. | % m.56
  g''16( e''16 c''16 g'16 c'16)\! aih'16(\f\< c''16 d''16 e''16)\! c''16-.\ff bih'16.-. b'16.-. aisih'8-. ais'16-. | % m.57
  aih'16.-. a'16.-. gisih'16-. cis''16(\mf\> c''16 b'16 ais'16 c''16 b'16 a'16 gis'16 ais'16 a'8)\! r16 | % m.58
  dis''16-.\f\> dis'16-. cih''16( ais'16)\! r16 e'16(\f\< fis'16 gis'16 aih'16 b'16 cih''16 cisih''16 dis''16 e''16)\! r16 fis''16-.\ff | % m.59
  fih''16.-. f''16.-. eih''16-. e''8-. disih''16-. dis''16-. dih''16.-. d''16.-. cisih''8-. r16 a'16(\mf\> gis'16 | % m.60
  g'16 fis'16 gis'16 g'16 f'8)\! b'16-.\f\> b''16-. b'16-. b'16( gisih'16 fis'16)\! r16 d''16(\f\< e''16 fih''16 | % m.61
  g''16)\! r16 cis''16-.\ff cih''16-. c''16.-. bih'16.-. b'8-. aisih'16-. ais'16.-. aih'16.-. a'16-. dis''16(\mf\> d''16 | % m.62
  cis''8)\! r8. e''16-.\mf\> e'''16-. e''16-. e'''16-. e''16-. fis''16( e''16 cisih''16 b'16 gis'16)\! r16 | % m.63
  c''16(\mf\< f''16 a''16)\! f''16-.\f eih''16-. e''16.-. disih''16.-. dis''8-. dih''16-. r8. fis''16(\mp\> f''16 | % m.64
  e''16 dis''16 f''16 e''16 d''16 cis''8)\! fis''16-.\mf\> fis''16-. fis''16-. fis''16-. fis''16-. cis'''16( fis''16 fis''16)\! r16 | % m.65
  r8 fis'16(\mf\< ais'16 cis''16 disih''16 fis''16 gis''16 ais''16 bih''16 cis'''16 dih'''16)\! r16 f''16.-.\f eih''16.-. | % m.66
  e''8-. r8 e''16(\mp\> dis''16 d''16 cis''16 dis''16 d''16 c''16 b'16 cis''16 c''8)\! d''16-.\mf\> | % m.67
  d''16( a'16)\! r8. f'16(\mf\< gis'16 aisih'16 cis''16 dis''16 f''16 fisih''16 gis''16 aih''16)\! c''16-.\f bih'16-. | % m.68
  b'16.-. aisih'16.-. ais'8-. aih'16-. a'16.-. gisih'16.-. gis'16-. r8 a'16(\mp\> gis'16 g'16 fis'16 | % m.69
  gis'8)\! gis''16-.\mf\> gis''16-. gis''16-. gis''16-. gis''16-. gis''16-. c'''16( gis''16 dis'''16 gis''16 gis'16)\! r16 cis''16(\mf\< disih''16 | % m.70
  fis''16 gis''16 ais''16)\! r8 f''16.-.\f eih''16.-. e''8-. e''16(\mp\> dis''16 d''16 cis''16 dis''16 d''16 | % m.71
  c''16 b'8)\! r8. dis'''16-.\mf\> dis''16-. dis'''16-. dis''16-. dis'''16-. dis''16-. ais''16( g''16 dis''16 ais'16 | % m.72
  dis'16)\! r8 aisih'16(\mf\< cis''16 dis''16 f''16 fisih''16 gis''16)\! cis''16.-.\f cih''16.-. c''16-. cis''16(\mp\> c''16 b'16 | % m.73
  ais'16 c''16 b'16 a'8)\! r8 c'''16-.\mf\> c''16-. c'''16-. c''16-. aih''16( g''16 e''16 c''16)\! r16 | % m.74
  r16 c''16(\mf\< d''16 e''16 fih''16 g''16 gisih''16 aih''16 b''16 c'''16)\! r8. c''16.-.\f bih'16.-. | % m.75
  b'8-. r16 c''16(\mp\> b'16 ais'16 a'16 b'16 ais'16 gis'16 g'16 a'8)\! r8 cis''16-.\mf\> | % m.76
  cis''16( aisih'16)\! r8 e'16(\mf\< fis'16 gih'16 a'16 aisih'16 bih'16 cis''16 d''16)\! r8 dis''16-.\f dih''16-. | % m.77
  d''16.-. cisih''16.-. cis''8-. cih''16-. c''16.-. bih'16.-. b'16-. r16 e''16(\mp\> dis''16 d''16 cis''8)\! | % m.78
  r8 f''16-.\mf\> f''16-. f''16-. f''16-. f''16-. f''16-. g''16( f''16 dih'''16 c'''16 a''16)\! d'16(\mp\< g'16 b'16 | % m.79
  d''16)\! g''16-.\mf fisih''16.-. fis''16.-. fih''8-. f''16-. eih''16.-. e''16.-. disih''16-. a''16(\p\> gis''16 g''16 fis''16 | % m.80
  gis''16 g''16 f''16 e''16 fis''16 f''8)\! r16 ais''16-.\mp\> ais'16-. f''16( ais'16)\! r16 b16(\mp\< dis'16 fis'16 | % m.81
  gisih'16 b'16 cis''16 dis''16 eih''16 fis''16)\! r16 c''16-.\mf bih'16.-. b'16.-. aisih'16-. ais'8-. aih'16-. a'16-. | % m.82
  gisih'16.-. gis'16.-. gih'8-. r16 d''16(\p\> cis''16 c''16 b'16 cis''16 c''16 ais'8)\! dis''16-.\mp\> dis'''16-. | % m.83
  dis''16-. dis''16( ais'16 dis'16)\! r16 gis'16(\mp\< b'16 cisih''16 e''16)\! r16 e''16-.\mf disih''16-. dis''16.-. dih''16.-. d''16-.~ | % m.84
  d''16 cisih''16-. cis''16.-. cih''16.-. c''16-. f''16(\p\> e''16 dis''8)\! r8. f''16-.\mp\> f''16-. f''16-. | % m.85
  f''16-. f''16-. a''16( f''16 c'''16 f''16 f''16)\! r16 cis''16(\mp\< disih''16 fis''16)\! fis''16-.\mf fih''16-. f''16.-. eih''16.-. | % m.86
  e''8-. disih''16-. r8. fis''16(\p\> f''16 e''16 dis''16 f''16 e''16 d''16 cis''8)\! fis''16-.\mp\> | % m.87
  fis'16-. fis''16-. fis'16-. cis''16( ais'16 fis'16 cis'16)\! r8. disih'16(\mp\< fis'16 gis'16 ais'16 bih'16 cis''16 | % m.88
  dih''16 disih''16 f''16 fis''16)\! r16 f''16.-.\mf eih''16.-. e''8-. r8 f''16(\p\> e''16 dis''16 d''16 | % m.89
  e''16 dis''16 cis''16 c''16 d''16 cis''8)\! e'16-.\mp\> cisih''16( b'16)\! r8. e'16(\mp\< fis'16 gis'16)\! \bar "||" | % m.90
  }
    \new Staff \with {
    instrumentName = "Clarinet in Bb"
    shortInstrumentName = "Cl. (Bb)"
    midiInstrument = "clarinet"
  } {
  \clef treble
  \transposition bes
  \time 4/4
  r8 g'16(\mp\< c''16 e''16 g''16 aih''16)\! r16 e''16-.\mf disih''16-. dis''16.-. dih''16.-. d''8-. cisih''16-. | % m.1
  cis''16.-. cih''16.-. c''16-. bih'8-. b'16-. r8 g'16(\p\> fis'16 f'16 e'16 fis'16 f'16 dis'16 | % m.2
  d'16 e'16 dis'8)\! d'16-.\mf\> a'16( d'16)\! r8. ais16(\mp\< d'16 f'16 gih'16 ais'16 c''16 | % m.3
  d''16 disih''16 f''16)\! f''16-.\mf eih''16-. e''16.-. disih''16.-. dis''8-. dih''16-. d''16.-. cisih''16.-. cis''16-. r16 | % m.4
  r16 d''16(\p\> cis''16 c''16 b'16 cis''8)\! e''16-.\mf\> e'''16-. e''16-. e'''16-. e''16-. e'''16-. e''16-. e''16( b'16 | % m.5
  e'16 e16)\! r16 d'16(\mf\< f'16 gih'16 ais'16 c''16)\! r8 dis''16.-.\f dih''16.-. d''16-. r8 | % m.6
  r16 fis''16(\mp\> f''16 e''16 dis''16 f''16 e''16 d''16 cis''16 dis''16 d''8)\! r8 gis'16-.\f\> gis''16-. | % m.7
  gis'16-. c''16( gis'16)\! d'16(\mf\< eih'16 g'16 a'16 b'16 cih''16 d''16 disih''16 eih''16 fis''16)\! d''16-.\f cisih''16-. cis''16-.~ | % m.8
  cis''32 cih''16.-. c''8-. bih'16-. b'16.-. aisih'16.-. ais'16-. aih'8-. a'16-. f''16(\mp\> e''16 dis''16 d''16 | % m.9
  e''16 dis''16 cis''16 c''8)\! r8. d'''16-.\f\> d''16-. d'''16-. d''16-. d'''16-. d''16-. a''16( fis''16 | % m.10
  d''16 a'16 d'16)\! r8 cisih'16(\mf\< e'16 fis'16 gis'16 aih'16 b'16)\! g'16.-.\f fisih'16.-. fis'16-. a'16(\mp\> | % m.11
  gis'16 g'16 fis'16 gis'16 g'16 f'8)\! r8 dis''16-.\f\> dis'16-. dis''16-. dis'16-. cih''16( ais'16 g'16 | % m.12
  dis'16)\! r8 g'16(\mf\< a'16 b'16 cih''16 d''16 disih''16 eih''16 fis''16 g''16)\! r8. gis'16-.\f~ | % m.13
  gis'32 gih'16.-. g'8-. r16 g'16(\mp\> fis'16 f'16 e'16 fis'16 f'16 dis'16 d'16 e'8)\! r16 | % m.14
  r16 d''16-.\f\> d''16( bih'16)\! r8 cis'16(\mf\< dis'16 eih'16 fis'16 gih'16 gisih'16 ais'16 b'16)\! r8 | % m.15
  fis'16-.\f fih'16-. f'16.-. eih'16.-. e'8-. disih'16-. dis'16.-. dih'16.-. d'16-. r16 d''16(\mp\> cis''16 c''16 | % m.16
  b'8)\! r8 d''16-.\f\> d'16-. d''16-. d'16-. d''16-. d'16-. e'16( d'16 bih16 a16 fis16)\! c'16(\mf\< | % m.17
  f'16 a'16 c''16)\! fis'16-.\f fih'16.-. f'16.-. eih'8-. e'16-. disih'16.-. dis'16.-. dih'16-. c''16(\mp\> b'16 | % m.18
  ais'16 a'16 b'16 ais'16 gis'16 g'16 a'16 gis'8)\! r16 f''16-.\f\> f'16-. c''16( f'16)\! r16 g16(\mf\< | % m.19
  b16 d'16 eih'16 g'16 a'16 b'16 cih''16 d''16)\! r16 gis'16-.\f gih'16.-. g'16.-. fisih'16-. fis'8-. | % m.20
  fih'16-. f'16-. eih'16.-. e'16.-. disih'8-. r16 fis'16(\mp\> f'16 e'16 dis'16 f'16 e'16 d'8)\! | % m.21
  dis''16-.\f\> dis'''16-. dis''16-. dis''16( ais'16 dis'16)\! r16 dis'16(\f\< fis'16 gisih'16 b'16)\! r16 a'16-.\ff gisih'16-. gis'16.-. gih'32-.~ | % m.22
  gih'16 g'8-. fisih'16-. fis'16.-. fih'16.-. f'16-. e''16(\mf\> dis''16 d''8)\! r8. dis'''16-.\ff\> | % m.23
  dis'''16-. dis'''16-. dis'''16-. dis'''16-. g''16( dis'''16 ais''16 dis''16 dis'16)\! r16 a'16(\f\< bih'16 d''16)\! d''16-.\ff cisih''16-. cis''16-.~ | % m.24
  cis''32 cih''16.-. c''8-. bih'16-. r8. f''16(\mf\> e''16 dis''16 d''16 e''16 dis''16 cis''16 c''16~ | % m.25
  c''16)\! gis''16-.\ff\> gis'16-. gis''16-. gis'16-. dis''16( c''16 gis'16 dis'16)\! r8. aisih16(\f\< cis'16 dis'16 f'16 | % m.26
  fisih'16 gis'16 aih'16 aisih'16 c''16 cis''16)\! r16 f'16.-.\ff eih'16.-. e'8-. r8 g'16(\mf\> fis'16 | % m.27
  f'16 e'16 fis'16 f'16 dis'16 d'16 e'16 dis'8)\! gis'16-.\ff\> fih''16( dis''16)\! r8. gis'16(\f\< | % m.28
  ais'16 c''16 cisih''16 dis''16 eih''16 fih''16 g''16 gis''16)\! fis'16-.\ff fih'16-. f'16.-. eih'16.-. e'8-. disih'16-. | % m.29
  dis'16.-. dih'16.-. d'16-. r8 d''16(\mf\> cis''16 c''16 b'16 cis''8)\! b''16-.\ff\> b'16-. b''16-. b'16-. | % m.30
  b''16-. b'16-. b'16( gisih'16 fis'16 dis'16 b16)\! r16 a'16(\f\< b'16 cih''16 d''16 disih''16)\! r8 f'16-.\ff~ | % m.31
  f'32 eih'16.-. e'8-. e''16(\mf\> dis''16 d''16 cis''16 dis''16 d''16 c''16 b'8)\! r8. | % m.32
  d''16-.\ff\> d'16-. d''16-. d'16-. d''16-. d'16-. e'16( d'16 bih16 a16 fis16)\! r8 ais16(\f\< dis'16 g'16 | % m.33
  ais'16 cih''16 dis''16)\! e''16.-.\ff disih''16.-. dis''16-. f''16(\mf\> e''16 dis''16 d''16 e''16 dis''16 cis''8)\! r16 | % m.34
  r16 gis'16-.\ff\> gis''16-. gis'16-. gis''16-. gis'16-. dis''16( gis'16 gis16)\! r8 c'16(\f\< e'16 g'16 aih'16 c''16 | % m.35
  d''16 e''16 fih''16 g''16)\! r8. e''16.-.\ff disih''16.-. dis''8-. r16 f''16(\mf\> e''16 dis''16 | % m.36
  d''16 e''16 dis''16 cis''16 c''16 d''8)\! r8 gis'16-.\ff\> gis'16( dis'16)\! r8 c'16(\f\< dis'16 | % m.37
  fih'16 gis'16 ais'16 c''16 cisih''16 dis''16)\! r8 gis'16-.\ff gih'16-. g'16.-. fisih'16.-. fis'8-. fih'16-. | % m.38
  f'16.-. eih'16.-. e'16-. r16 fis'16(\mf\> f'16 e'16 dis'8)\! r8 e'''16-.\ff\> e''16-. e'''16-. e''16-. | % m.39
  e'''16-. e''16-. gis''16( e''16 b'16 e'16 e16)\! gis'16(\f\< aisih'16 cis''16 dis''16)\! c''16-.\ff bih'16.-. b'16.-. aisih'16-.~ | % m.40
  aisih'16 ais'16-. aih'16.-. a'16.-. gisih'16-. gis'16(\mf\> g'16 fis'16 f'16 g'16 fis'16 e'16 dis'16 f'16 e'16~ | % m.41
  e'16)\! r16 f''16-.\ff\> f'16-. c''16( a'16)\! r16 cisih'16(\f\< e'16 fis'16 gis'16 aih'16 b'16 cih''16 cisih''16 dis''16)\! | % m.42
  r16 d''16-.\ff cisih''16.-. cis''16.-. cih''16-. c''8-. bih'16-. b'16-. aisih'16.-. ais'16.-. aih'8-. r16 | % m.43
  d''16(\mf\> cis''16 c''16 b'16 cis''16 c''16 ais'8)\! dis'16-.\ff\> dis''16-. dis'16-. cih''16( ais'16 g'16)\! r16 e'16(\f\< | % m.44
  fis'16 gis'16 aih'16)\! r16 f''16-.\ff eih''16-. e''16.-. disih''16.-. dis''8-. dih''16-. d''16.-. cisih''16.-. cis''16-. | % m.45
  gis'16(\mf\> g'16 fis'8)\! r8. ais'16-.\ff\> ais''16-. ais'16-. ais''16-. ais'16-. ais'16( gih'16 f'16 d'16 | % m.46
  ais16)\! r16 dis'16(\f\< f'16 fisih'16)\! d''16-.\ff cisih''16-. cis''16.-. cih''16.-. c''8-. bih'16-. r8. | % m.47
  f''16(\mf\> e''16 dis''16 d''16 e''16 dis''16 cis''16 c''8)\! fis''16-.\ff\> fis'16-. fis''16-. fis'16-. gis'16( fis'16 disih'16 | % m.48
  cis'16)\! r8. dis'16(\f\< gis'16 c''16 dis''16 fih''16 gis''16 ais''16 c'''16 cisih'''16 dis'''16)\! r16 gis'16-.\ff~ | % m.49
  gis'32 gih'16.-. g'8-. r8 gis'16(\mf\> g'16 fis'16 f'16 g'16 fis'16 e'16 dis'16 f'16 e'16~ | % m.50
  e'16)\! g'16-.\ff\> d''16( g'16)\! r8. fis'16(\f\< ais'16 cis''16 disih''16 fis''16 gis''16 ais''16 bih''16 cis'''16)\! | % m.51
  e''16-.\ff disih''16-. dis''16.-. dih''16.-. d''8-. cisih''16-. cis''16.-. cih''16.-. c''16-. r8 cis''16(\mf\> c''16 | % m.52
  b'16 ais'16 c''8)\! b''16-.\ff\> b''16-. b''16-. b''16-. b''16-. b''16-. b''16-. b''16( fis''16 b''16 b'16)\! r16 | % m.53
  c'16(\f\< dis'16 fih'16 gis'16 ais'16)\! r8 g'16.-.\ff fisih'16.-. fis'8-. fis''16(\mf\> f''16 e''16 dis''16 | % m.54
  f''16 e''16 d''16 cis''8)\! r8. e'''16-.\ff\> e''16-. e'''16-. e''16-. e'''16-. e''16-. gis''16( e''16 | % m.55
  b'16 e'16 e16)\! r8 a'16(\f\< bih'16 d''16 e''16 fis''16 gih''16)\! d''16.-.\ff cisih''16.-. cis''16-. d''16(\mf\> | % m.56
  cis''16 c''16 b'16 cis''16 c''16 ais'8)\! r8 d''16-.\ff\> d'16-. d''16-. d'16-. a'16( fis'16 d'16 | % m.57
  a16)\! r8 cih'16(\f\< dis'16 f'16 g'16 gisih'16 ais'16 bih'16 cih''16 d''16)\! r8. f'16-.\ff~ | % m.58
  f'32 eih'16.-. e'8-. r16 fis''16(\mf\> f''16 e''16 dis''16 f''16 e''16 d''16 cis''16 dis''8)\! r16 | % m.59
  r16 gis'16-.\ff\> fih''16( dis''16)\! r8 a'16(\f\< b'16 cis''16 dih''16 e''16 fih''16 fisih''16 gis''16)\! r8 | % m.60
  b'16-.\ff aisih'16-. ais'16.-. aih'16.-. a'8-. gisih'16-. gis'16.-. gih'16.-. g'16-. r16 d''16(\mf\> cis''16 c''16 | % m.61
  b'8)\! r8 dis'''16-.\ff\> dis''16-. dis'''16-. dis''16-. dis'''16-. dis''16-. dis''16( cih''16 ais'16 g'16 dis'16)\! g'16(\f\< | % m.62
  a'16 aisih'16 c''16)\! fis'16-.\f fih'16.-. f'16.-. eih'8-. e'16-. disih'16.-. dis'16.-. dih'16-. g'16(\mp\> fis'16 | % m.63
  f'16 e'16 fis'16 f'16 dis'16 d'16 e'16 dis'8)\! r16 gis''16-.\f\> gis'16-. ais'16( gis'16)\! r16 dis'16(\mf\< | % m.64
  gis'16 c''16 dis''16 fih''16 gis''16 ais''16 c'''16 cisih'''16)\! r16 gis'16-.\f gih'16.-. g'16.-. fisih'16-. fis'8-. | % m.65
  fih'16-. f'16-. eih'16.-. e'16.-. disih'8-. r16 g'16(\mp\> fis'16 f'16 e'16 fis'16 f'16 dis'8)\! | % m.66
  fis'16-.\f\> fis''16-. fis'16-. cis''16( fis'16 fis16)\! r16 f'16(\mf\< a'16 c''16 dih''16)\! r16 f''16-.\f eih''16-. e''16.-. disih''32-.~ | % m.67
  disih''16 dis''8-. dih''16-. d''16.-. cisih''16.-. cis''16-. dis''16(\mp\> d''16 cis''8)\! r8. d'''16-.\f\> | % m.68
  d'''16-. d'''16-. d'''16-. d'''16-. d'''16-. d'''16( a''16 d'''16 d''16)\! r16 e'16(\mf\< g'16 aih'16)\! b'16-.\f aisih'16-. ais'16-.~ | % m.69
  ais'32 aih'16.-. a'8-. gisih'16-. r8. a'16(\mp\> gis'16 g'16 fis'16 gis'16 g'16 f'16 e'16~ | % m.70
  e'16)\! gis''16-.\f\> gis'16-. gis''16-. gis'16-. c''16( gis'16 dis'16 gis16)\! r8. cis'16(\mf\< disih'16 fis'16 gis'16 | % m.71
  ais'16 bih'16 cis''16 dih''16 disih''16 f''16)\! r16 f'16.-.\f eih'16.-. e'8-. r8 e''16(\mp\> dis''16 | % m.72
  d''16 cis''16 dis''16 d''16 c''16 b'16 cis''16 c''8)\! dis'16-.\f\> ais'16( g'16)\! r8. bih16(\mf\< | % m.73
  d'16 e'16 fis'16 gih'16 a'16 aisih'16 bih'16 cis''16)\! d''16-.\f cisih''16-. cis''16.-. cih''16.-. c''8-. bih'16-. | % m.74
  b'16.-. aisih'16.-. ais'16-. r8 d''16(\mp\> cis''16 c''16 b'16 cis''8)\! d''16-.\f\> d'16-. d''16-. d'16-. | % m.75
  d''16-. d'16-. bih'16( a'16 fis'16 d'16 a16)\! r16 dis'16(\mf\< f'16 g'16 gisih'16 ais'16)\! r8 dis''16-.\f~ | % m.76
  dis''32 dih''16.-. d''8-. e''16(\mp\> dis''16 d''16 cis''16 dis''16 d''16 c''16 b'8)\! r8. | % m.77
  f''16-.\f\> f'16-. f''16-. f'16-. f''16-. f'16-. f'16( dih'16 c'16 a16 f16)\! r8 gis'16(\mf\< ais'16 bih'16 | % m.78
  cis''16 dih''16 disih''16)\! g'16.-.\f fisih'16.-. fis'16-. gis'16(\p\> g'16 fis'16 f'16 g'16 fis'16 e'8)\! r16 | % m.79
  r16 a''16-.\mf\> a'16-. a''16-. a'16-. b'16( a'16 fisih'16 e'16)\! r8 fis16(\mp\< b16 dis'16 fis'16 gisih'16 | % m.80
  b'16 cis''16 dis''16 eih''16)\! r8. c''16.-.\mf bih'16.-. b'8-. r16 cis''16(\p\> c''16 b'16 | % m.81
  ais'16 c''16 b'16 a'16 gis'16 ais'8)\! r8 dis'16-.\mf\> ais'16( dis'16)\! r8 dis'16(\mp\< g'16 | % m.82
  ais'16 cih''16 dis''16 f''16 g''16 gisih''16)\! r8 e''16-.\mf disih''16-. dis''16.-. dih''16.-. d''8-. cisih''16-. | % m.83
  cis''16.-. cih''16.-. c''16-. r16 fis'16(\p\> f'16 e'16 dis'8)\! r8 fis''16-.\mf\> fis''16-. fis''16-. fis''16-. | % m.84
  fis''16-. fis''16-. fis''16-. fis''16( cis'''16 fis''16 fis''16)\! b'16(\mp\< d''16 eih''16 g''16)\! g'16-.\mf fisih'16.-. fis'16.-. fih'16-.~ | % m.85
  fih'16 f'16-. eih'16.-. e'16.-. disih'16-. gis'16(\p\> g'16 fis'16 f'16 g'16 fis'16 e'16 dis'16 f'16 e'16~ | % m.86
  e'16)\! r16 gis''16-.\mf\> gis'16-. c''16( gis'16)\! r16 dis'16(\mp\< fih'16 gis'16 ais'16 c''16 cisih''16 dis''16 eih''16 fih''16)\! | % m.87
  r16 gis'16-.\mf gih'16.-. g'16.-. fisih'16-. fis'8-. fih'16-. f'16-. eih'16.-. e'16.-. disih'8-. r16 | % m.88
  g'16(\p\> fis'16 f'16 e'16 fis'16 f'16 dis'8)\! g'16-.\mf\> g''16-. g'16-. d''16( b'16 g'16)\! r16 eih'16(\mp\< | % m.89
  g'16 a'16 b'16)\! r16 fis'16-.\mf fih'16-. f'16.-. eih'16.-. e'8-. disih'16-. dis'16.-. dih'16.-. d'16-. \bar "||" | % m.90
  }
    \new Staff \with {
    instrumentName = "Bassoon"
    shortInstrumentName = "Bsn."
    midiInstrument = "bassoon"
  } {
  \clef bass
  \time 4/4
  r8. ges,16(\mp\< b,16 es16 ges16 aeh16 b16)\! r8. e16-.\mf eeh16-. es16.-. dih32-.~ | % m.1
  dih16 d8-. deh16-. ges16(\p\> f16 e16 es16 f8)\! f'16-.\mp\> f16-. f'16-. f16-. f'16-. f16-. | % m.2
  f'16-. f16-. c'16( f16 f,16)\! r16 b,16(\mp\< es16 ges16 aeh16 b16)\! r8 ges16.-.\mf fih16.-. | % m.3
  f8-. es16(\p\> d16 des16 c16 d16 des16 b,16 bes,8)\! r8. c'16-.\mp\> c'16-. | % m.4
  c'16-. c'16-. c'16-. c'16-. c'16-. c'16( g'16 c'16 c'16)\! r8 as,16(\mp\< b,16 deh16 e16 ges16 | % m.5
  as16)\! g16.-.\mf geh16.-. ges16-. bes16(\mp\> a16 as16 g16 a16 as16 ges8)\! r8 es'16-.\mf\> | % m.6
  es16-. es'16-. es16-. g16( es16 bes,16 es,16)\! r8 des16(\mf\< eeh16 ges16 as16 bes16 bih16 des'16 | % m.7
  dih'16 eeh'16)\! r8. e16.-.\f eeh16.-. es8-. r16 des16(\mp\> c16 b,16 bes,16 c16 | % m.8
  b,16 a,16 as,16 bes,8)\! r8 ges16-.\mf\> des'16( bes16)\! r8 cih16(\mf\< es16 f16 g16 | % m.9
  aeh16 bes16 bih16 cih'16)\! r8 c16-.\f bih,16-. b,16.-. beh,16.-. bes,8-. aih,16-. a,16.-. aeh,32-.~ | % m.10
  aeh,16 as,16-. r16 d16(\mp\> des16 c16 b,8)\! r8 e'16-.\mf\> e16-. e'16-. e16-. e'16-. e16-. | % m.11
  deh'16( b16 as16 e16 b,16)\! b,16(\mf\< des16 es16 eih16)\! des16-.\f cih16.-. c16.-. bih,8-. b,16-. | % m.12
  beh,16.-. bes,16.-. aih,16-. f16(\mp\> e16 es16 d16 e16 es16 des16 c16 d16 des8)\! r16 | % m.13
  ges16-.\mf\> ges,16-. ges,16( eeh,16)\! r16 g,16(\mf\< a,16 beh,16 c16 deh16 dih16 e16 f16 ges16)\! r16 des16-.\f | % m.14
  cih16.-. c16.-. bih,16-. b,8-. beh,16-. bes,16-. aih,16.-. a,16.-. aeh,8-. r16 f16(\mp\> e16 | % m.15
  es16 d16 e16 es16 des8)\! d16-.\mf\> d'16-. d16-. e16( d16 bih,16)\! r16 g,16(\mf\< c16 e16 | % m.16
  g16)\! r16 c16-.\f bih,16-. b,16.-. beh,16.-. bes,8-. aih,16-. a,16.-. aeh,16.-. as,16-. d16(\mp\> des16 | % m.17
  c8)\! r8. f16-.\mf\> f'16-. f16-. f'16-. f16-. f'16-. f16-. c'16( f16 f,16)\! r16 | % m.18
  b,16(\mf\< es16 ges16)\! c16-.\f bih,16-. b,16.-. beh,16.-. bes,8-. aih,16-. r8. e16(\mp\> es16 | % m.19
  d16 des16 es16 d16 c16 b,8)\! ges'16-.\mf\> ges'16-. ges'16-. ges'16-. ges'16( des'16 ges'16 ges'16)\! r16 | % m.20
  r8 a,16(\mf\< c16 dih16 f16 g16 a16 beh16 c'16 deh'16 dih'16)\! r16 d16.-.\f deh16.-. | % m.21
  des8-. r8 b16(\mf\> bes16 a16 as16 bes16 a16 g16 ges16 as16 g8)\! ges16-.\f\> | % m.22
  bes16( ges16)\! r8. bes,16(\f\< cih16 es16 f16 g16 aeh16 bes16 bih16 cih'16)\! des16-.\ff cih16-. | % m.23
  c16.-. bih,16.-. b,8-. beh,16-. bes,16.-. aih,16.-. a,16-. r8 c16(\mf\> b,16 bes,16 a,16 | % m.24
  b,8)\! des'16-.\f\> des16-. des'16-. des16-. des'16-. des16-. as16( f16 des16 as,16 des,16)\! r16 dih16(\f\< f16 | % m.25
  g16 a16 beh16)\! r8 as16.-.\ff gih16.-. g8-. bes16(\mf\> a16 as16 g16 a16 as16 | % m.26
  ges16 f8)\! r8. es'16-.\f\> es16-. es'16-. es16-. es'16-. es16-. cih'16( bes16 g16 es16 | % m.27
  bes,16)\! r8 ges,16(\f\< as,16 bes,16 bih,16 des16 dih16)\! ges16.-.\ff fih16.-. f16-. ges16(\mf\> f16 e16 | % m.28
  es16 f16 e16 d8)\! r8 e'16-.\f\> e16-. e'16-. e16-. e16( deh16 b,16 as,16)\! r16 | % m.29
  r16 e16(\f\< ges16 gih16 a16 beh16 bih16 des'16 d'16 es'16)\! r8. a16.-.\ff aeh16.-. | % m.30
  as8-. r16 g16(\mf\> ges16 f16 e16 ges16 f16 es16 d16 e8)\! r8 es16-.\f\> | % m.31
  f16( es16)\! r8 a,16(\f\< d16 ges16 a16 bih16 d'16 e'16 ges'16)\! r8 c16-.\ff bih,16-. | % m.32
  b,16.-. beh,16.-. bes,8-. aih,16-. a,16.-. aeh,16.-. as,16-. r16 des16(\mf\> c16 b,16 bes,8)\! | % m.33
  r8 d'16-.\f\> d16-. d'16-. d16-. d'16-. d16-. d'16-. d16-. a16( d16 d,16)\! f16(\f\< a16 c'16 | % m.34
  dih'16)\! ges16-.\ff fih16.-. f16.-. eih8-. e16-. eeh16.-. es16.-. dih16-. bes16(\mf\> a16 as16 g16 | % m.35
  a16 as16 ges16 f16 g16 ges8)\! r16 d'16-.\f\> d16-. d16( a,16)\! r16 g,16(\f\< bes,16 cih16 | % m.36
  es16 f16 g16 aeh16 bes16 bih16)\! r16 f16-.\ff eih16.-. e16.-. eeh16-. es8-. dih16-. d16-. | % m.37
  deh16.-. des16.-. cih8-. r16 ges16(\mf\> f16 e16 es16 f16 e16 d8)\! f16-.\f\> f'16-. | % m.38
  f16-. a16( f16 c16)\! r16 b,16(\f\< deh16 e16 ges16)\! r16 es16-.\ff dih16-. d16.-. deh16.-. des16-.~ | % m.39
  des16 cih16-. c16.-. bih,16.-. b,16-. b,16(\mf\> bes,16 a,8)\! r8. a16-.\f\> a'16-. a16-. | % m.40
  a'16-. a16-. e'16( des'16 a16 e16 a,16)\! r16 eeh16(\f\< ges16 as16)\! f16-.\ff eih16-. e16.-. eeh16.-. | % m.41
  es8-. dih16-. r8. d16(\mf\> des16 c16 b,16 des16 c16 bes,16 a,8)\! des'16-.\f\> | % m.42
  des16-. des'16-. des16-. beh16( as16 f16 des16)\! r8. c16(\f\< d16 e16 fih16 g16 aeh16 | % m.43
  aih16 b16 c'16 des'16)\! r16 des16.-.\ff cih16.-. c8-. r8 d16(\mf\> des16 c16 b,16 | % m.44
  des16 c16 bes,16 a,16 b,16 bes,8)\! e16-.\f\> e16( deh16)\! r8. g,16(\f\< a,16 beh,16 | % m.45
  c16 deh16 dih16 e16 f16 ges16)\! as16-.\ff gih16-. g16.-. geh16.-. ges8-. fih16-. f16.-. eih32-.~ | % m.46
  eih16 e16-. r8 c16(\mf\> b,16 bes,16 a,16 b,8)\! des'16-.\f\> des16-. des'16-. des16-. des'16-. des16-. | % m.47
  es16( des16 beh,16 as,16 f,16)\! r16 b,16(\f\< e16 as16 b16 deh'16)\! r8 f16.-.\ff eih16.-. | % m.48
  e8-. f16(\mf\> e16 es16 d16 e16 es16 des16 c8)\! r8. ges'16-.\f\> ges16-. | % m.49
  ges'16-. ges16-. ges'16-. ges16-. ges'16-. ges16-. des'16( ges16 ges,16)\! r8 f,16(\f\< a,16 c16 dih16 f16 | % m.50
  g16)\! f16.-.\ff eih16.-. e16-. e16(\mf\> es16 d16 des16 es16 d16 c8)\! r8 d'16-.\f\> | % m.51
  d'16-. d'16-. d'16-. d'16( a'16 d'16 d'16)\! r8 e,16(\f\< g,16 aih,16 c16 d16 e16 fih16 | % m.52
  g16 aeh16)\! r8. a16.-.\ff aeh16.-. as8-. r16 g16(\mf\> ges16 f16 e16 ges16 | % m.53
  f16 es16 d16 e8)\! r8 f16-.\f\> a16( f16)\! r8 b,16(\f\< deh16 e16 ges16 | % m.54
  as16 aih16 b16 cih'16)\! r8 d16-.\ff deh16-. des16.-. cih16.-. c8-. bih,16-. b,16.-. beh,32-.~ | % m.55
  beh,16 bes,16-. r16 c16(\mf\> b,16 bes,16 a,8)\! r8 c'16-.\f\> c16-. c'16-. c16-. c'16-. c16-. | % m.56
  g16( e16 c16 g,16 c,16)\! aih,16(\f\< c16 d16 e16)\! c16-.\ff bih,16.-. b,16.-. beh,8-. bes,16-. | % m.57
  aih,16.-. a,16.-. aeh,16-. des16(\mf\> c16 b,16 bes,16 c16 b,16 a,16 as,16 bes,16 a,8)\! r16 | % m.58
  es'16-.\f\> es16-. cih'16( bes16)\! r16 e,16(\f\< ges,16 as,16 aih,16 b,16 cih16 deh16 es16 e16)\! r16 ges16-.\ff | % m.59
  fih16.-. f16.-. eih16-. e8-. eeh16-. es16-. dih16.-. d16.-. deh8-. r16 a16(\mf\> as16 | % m.60
  g16 ges16 as16 g16 f8)\! b,16-.\f\> b16-. b,16-. b,16( aeh,16 ges,16)\! r16 d16(\f\< e16 fih16 | % m.61
  g16)\! r16 des16-.\ff cih16-. c16.-. bih,16.-. b,8-. beh,16-. bes,16.-. aih,16.-. a,16-. es16(\mf\> d16 | % m.62
  des8)\! r8. e16-.\mf\> e'16-. e16-. e'16-. e16-. ges16( e16 deh16 b,16 as,16)\! r16 | % m.63
  c16(\mf\< f16 a16)\! f16-.\f eih16-. e16.-. eeh16.-. es8-. dih16-. r8. ges16(\mp\> f16 | % m.64
  e16 es16 f16 e16 d16 des8)\! ges16-.\mf\> ges'16-. ges16-. ges'16-. ges16-. des'16( ges16 ges,16)\! r16 | % m.65
  r8 ges,16(\mf\< bes,16 des16 eeh16 ges16 as16 bes16 bih16 des'16 dih'16)\! r16 f16.-.\f eih16.-. | % m.66
  e8-. r8 e16(\mp\> es16 d16 des16 es16 d16 c16 b,16 des16 c8)\! d16-.\mf\> | % m.67
  d16( a,16)\! r8. f,16(\mf\< as,16 beh,16 des16 es16 f16 geh16 as16 aih16)\! c16-.\f bih,16-. | % m.68
  b,16.-. beh,16.-. bes,8-. aih,16-. a,16.-. aeh,16.-. as,16-. r8 a16(\mp\> as16 g16 ges16 | % m.69
  as8)\! as'16-.\mf\> as'16-. as'16-. as'16-. as'16-. as'16-. c'16( as'16 es'16 as'16 as'16)\! r16 des16(\mf\< eeh16 | % m.70
  ges16 as16 bes16)\! r8 f16.-.\f eih16.-. e8-. e16(\mp\> es16 d16 des16 es16 d16 | % m.71
  c16 b,8)\! r8. es'16-.\mf\> es16-. es'16-. es16-. es'16-. es16-. bes16( g16 es16 bes,16 | % m.72
  es,16)\! r8 beh,16(\mf\< des16 es16 f16 geh16 as16)\! des16.-.\f cih16.-. c16-. des16(\mp\> c16 b,16 | % m.73
  bes,16 c16 b,16 a,8)\! r8 c'16-.\mf\> c16-. c'16-. c16-. aih16( g16 e16 c16)\! r16 | % m.74
  r16 c16(\mf\< d16 e16 fih16 g16 aeh16 aih16 b16 c'16)\! r8. c16.-.\f bih,16.-. | % m.75
  b,8-. r16 c'16(\mp\> b16 bes16 a16 b16 bes16 as16 g16 a8)\! r8 des16-.\mf\> | % m.76
  des16( beh,16)\! r8 e16(\mf\< ges16 gih16 a16 beh16 bih16 des'16 d'16)\! r8 es16-.\f dih16-. | % m.77
  d16.-. deh16.-. des8-. cih16-. c16.-. bih,16.-. b,16-. r16 e16(\mp\> es16 d16 des8)\! | % m.78
  r8 f'16-.\mf\> f16-. f'16-. f16-. f'16-. f16-. g16( f16 dih16 c16 a,16)\! d16(\mp\< g16 b16 | % m.79
  d'16)\! g16-.\mf geh16.-. ges16.-. fih8-. f16-. eih16.-. e16.-. eeh16-. a16(\p\> as16 g16 ges16 | % m.80
  as16 g16 f16 e16 ges16 f8)\! r16 bes16-.\mp\> bes,16-. f16( bes,16)\! r16 b,16(\mp\< es16 ges16 | % m.81
  aeh16 b16 des'16 es'16 eih'16 ges'16)\! r16 c'16-.\mf bih16.-. b16.-. beh16-. bes8-. aih16-. a16-. | % m.82
  aeh16.-. as16.-. gih8-. r16 d16(\p\> des16 c16 b,16 des16 c16 bes,8)\! es16-.\mp\> es'16-. | % m.83
  es16-. es16( bes,16 es,16)\! r16 as,16(\mp\< b,16 deh16 e16)\! r16 e16-.\mf eeh16-. es16.-. dih16.-. d16-.~ | % m.84
  d16 deh16-. des16.-. cih16.-. c16-. f16(\p\> e16 es8)\! r8. f'16-.\mp\> f'16-. f'16-. | % m.85
  f'16-. f'16-. a'16( f'16 c'16 f'16 f'16)\! r16 des16(\mp\< eeh16 ges16)\! ges16-.\mf fih16-. f16.-. eih16.-. | % m.86
  e8-. eeh16-. r8. ges16(\p\> f16 e16 es16 f16 e16 d16 des8)\! ges'16-.\mp\> | % m.87
  ges16-. ges'16-. ges16-. des'16( bes16 ges16 des16)\! r8. eeh,16(\mp\< ges,16 as,16 bes,16 bih,16 des16 | % m.88
  dih16 eeh16 f16 ges16)\! r16 f16.-.\mf eih16.-. e8-. r8 f16(\p\> e16 es16 d16 | % m.89
  e16 es16 des16 c16 d16 des8)\! e16-.\mp\> deh'16( b16)\! r8. e,16(\mp\< ges,16 as,16)\! \bar "||" | % m.90
  }
  >>
  >>
  \layout {
}
  \midi { }
}
