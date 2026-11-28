\version "2.24.4"

\header {
  title = "Divergent Harmonics"
  subtitle = "Algorithmic Study II for Flute, Oboe, Clarinet in Bb, and Bassoon"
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
  fis''16(\p\> f''16 e''16 dis''16 f''8)\! r16 fis'16-.\mf\> fis''16-. fis'16-. cis''16( fis'16)\! e''16(\mp\< gis''16 b''16)\! r16 | % m.2
  r16 d''16-.\mf cisih''16.-. cis''16.-. cih''8-. c''16-. bih'16.-. b'16.-. aisih'16-. g''16(\p\> fis''16 f''16 e''16 | % m.3
  fis''8)\! r16 dis''16-.\mf\> dis'''16-. dis''16-. dis''16( ais'16)\! f''16(\mp\< gis''16 aisih''16)\! r8 c'''16-.\mf bih''16.-. b''32-.~ | % m.4
  b''16 aisih''8-. ais''16-. aih''16.-. a''16.-. gisih''16-. d''16(\p\> cis''16 c''16 b'16 cis''8)\! r16 fis'16-.\mf\> | % m.5
  fis''16-. fis'16-. ais'16( fis'16)\! e''16(\mf\< fisih''16 a''16)\! r8 c'''16-.\f bih''16.-. b''16.-. aisih''8-. ais''16-. | % m.6
  aih''16.-. a''16.-. gisih''16-. f''16(\mp\> e''16 dis''16 d''16 e''8)\! r16 fis'16-.\f\> fis''16-. fis'16-. cis''16( ais'16)\! | % m.7
  dih''16(\mf\< f''16 g''16)\! r8 e''16-.\f disih''16.-. dis''16.-. dih''8-. d''16-. cisih''16.-. cis''16.-. cih''16-. | % m.8
  ais''16(\mp\> a''16 gis''16 g''16 a''8)\! r16 fis'16-.\f\> fis''16-. fis'16-. disih''16( cis''16)\! dis''16(\mf\< f''16 g''16)\! r16 | % m.9
  r16 cis''16-.\f cih''16.-. c''16.-. bih'8-. b'16-. aisih'16.-. ais'16.-. aih'16-. c''16(\mp\> b'16 ais'16 a'16 | % m.10
  b'8)\! r16 d''16-.\f\> d'''16-. d''16-. d''16( bih'16)\! fis''16(\mf\< gis''16 aih''16)\! r8 fis''16-.\f fih''16.-. f''32-.~ | % m.11
  f''16 eih''8-. e''16-. disih''16.-. dis''16.-. dih''16-. c''16(\mp\> b'16 ais'16 a'16 b'8)\! r16 dis''16-.\f\> | % m.12
  dis'''16-. dis''16-. f''16( dis''16)\! c''16(\mf\< f''16 a''16)\! r8 fis''16-.\f fih''16.-. f''16.-. eih''8-. e''16-. | % m.13
  disih''16.-. dis''16.-. dih''16-. f''16(\mp\> e''16 dis''16 d''16 e''8)\! r16 d''16-.\f\> d'''16-. d''16-. a''16( d''16)\! | % m.14
  c''16(\mf\< e''16 g''16)\! r8 a''16-.\f gisih''16.-. gis''16.-. gih''8-. g''16-. fisih''16.-. fis''16.-. fih''16-. | % m.15
  e''16(\mp\> dis''16 d''16 cis''16 dis''8)\! r16 cis''16-.\f\> cis'''16-. cis''16-. cis''16( gis'16)\! e''16(\mf\< g''16 aih''16)\! r16 | % m.16
  r16 c'''16-.\f bih''16.-. b''16.-. aisih''8-. ais''16-. aih''16.-. a''16.-. gisih''16-. d''16(\mp\> cis''16 c''16 b'16 | % m.17
  cis''8)\! r16 e''16-.\f\> e'''16-. e''16-. gis''16( e''16)\! d''16(\mf\< eih''16 g''16)\! r8 a''16-.\f gisih''16.-. gis''32-.~ | % m.18
  gis''16 gih''8-. g''16-. fisih''16.-. fis''16.-. fih''16-. d''16(\mp\> cis''16 c''16 b'16 cis''8)\! r16 f'16-.\f\> | % m.19
  f''16-. f'16-. c''16( a'16)\! disih''16(\mf\< fis''16 gis''16)\! r8 fis''16-.\f fih''16.-. f''16.-. eih''8-. e''16-. | % m.20
  disih''16.-. dis''16.-. dih''16-. f''16(\mp\> e''16 dis''16 d''16 e''8)\! r16 dis''16-.\f\> dis'''16-. dis''16-. cih'''16( ais''16)\! | % m.21
  cis''16(\mf\< dis''16 f''16)\! r8 ais''16-.\ff aih''16.-. a''16.-. gisih''8-. gis''16-. gih''16.-. g''16.-. fisih''16-. | % m.22
  f''16(\mf\> e''16 dis''16 d''16 e''8)\! r16 dis''16-.\ff\> dis'''16-. dis''16-. dis''16( cih''16)\! dis''16(\f\< f''16 fisih''16)\! r16 | % m.23
  r16 c'''16-.\ff bih''16.-. b''16.-. aisih''8-. ais''16-. aih''16.-. a''16.-. gisih''16-. c''16(\mf\> b'16 ais'16 a'16 | % m.24
  b'8)\! r16 cis''16-.\ff\> cis'''16-. cis''16-. dis''16( cis''16)\! ais'16(\f\< dis''16 g''16)\! r8 f''16-.\ff eih''16.-. e''32-.~ | % m.25
  e''16 disih''8-. dis''16-. dih''16.-. d''16.-. cisih''16-. a''16(\mf\> gis''16 g''16 fis''16 gis''8)\! r16 c''16-.\ff\> | % m.26
  c'''16-. c''16-. g''16( c''16)\! d''16(\f\< fis''16 a''16)\! r8 dis''16-.\ff dih''16.-. d''16.-. cisih''8-. cis''16-. | % m.27
  cih''16.-. c''16.-. bih'16-. fis''16(\mf\> f''16 e''16 dis''16 f''8)\! r16 fis''16-.\ff\> fis'''16-. fis''16-. fis''16( cis''16)\! | % m.28
  ais'16(\f\< cis''16 disih''16)\! r8 f''16-.\ff eih''16.-. e''16.-. disih''8-. dis''16-. dih''16.-. d''16.-. cisih''16-. | % m.29
  d''16(\mf\> cis''16 c''16 b'16 cis''8)\! r16 b'16-.\ff\> b''16-. b'16-. dis''16( b'16)\! e''16(\f\< fisih''16 a''16)\! r16 | % m.30
  r16 gis''16-.\ff gih''16.-. g''16.-. fisih''8-. fis''16-. fih''16.-. f''16.-. eih''16-. e''16(\mf\> dis''16 d''16 cis''16 | % m.31
  dis''8)\! r16 d''16-.\ff\> d'''16-. d''16-. a''16( fis''16)\! aisih'16(\f\< cis''16 dis''16)\! r8 c'''16-.\ff bih''16.-. b''32-.~ | % m.32
  b''16 aisih''8-. ais''16-. aih''16.-. a''16.-. gisih''16-. c''16(\mf\> b'16 ais'16 a'16 b'8)\! r16 cis''16-.\ff\> | % m.33
  cis'''16-. cis''16-. aisih''16( gis''16)\! d''16(\f\< e''16 fis''16)\! r8 e''16-.\ff disih''16.-. dis''16.-. dih''8-. d''16-. | % m.34
  cisih''16.-. cis''16.-. cih''16-. g''16(\mf\> fis''16 f''16 e''16 fis''8)\! r16 ais'16-.\ff\> ais''16-. ais'16-. ais'16( gih'16)\! | % m.35
  cis''16(\f\< dis''16 eih''16)\! r8 cis''16-.\ff cih''16.-. c''16.-. bih'8-. b'16-. aisih'16.-. ais'16.-. aih'16-. | % m.36
  e''16(\mf\> dis''16 d''16 cis''16 dis''8)\! r16 f'16-.\ff\> f''16-. f'16-. g'16( f'16)\! cis''16(\f\< fis''16 ais''16)\! r16 | % m.37
  r16 fis''16-.\ff fih''16.-. f''16.-. eih''8-. e''16-. disih''16.-. dis''16.-. dih''16-. f''16(\mf\> e''16 dis''16 d''16 | % m.38
  e''8)\! r16 e''16-.\ff\> e'''16-. e''16-. b''16( e''16)\! dis''16(\f\< g''16 ais''16)\! r8 d''16-.\ff cisih''16.-. cis''32-.~ | % m.39
  cis''16 cih''8-. c''16-. bih'16.-. b'16.-. aisih'16-. b''16(\mf\> ais''16 a''16 gis''16 ais''8)\! r16 gis'16-.\ff\> | % m.40
  gis''16-. gis'16-. gis'16( dis'16)\! b'16(\f\< d''16 eih''16)\! r8 f''16-.\ff eih''16.-. e''16.-. disih''8-. dis''16-. | % m.41
  dih''16.-. d''16.-. cisih''16-. d''16(\mf\> cis''16 c''16 b'16 cis''8)\! r16 cis''16-.\ff\> cis'''16-. cis''16-. f''16( cis''16)\! | % m.42
  gis'16(\f\< aisih'16 cis''16)\! r8 c'''16-.\ff bih''16.-. b''16.-. aisih''8-. ais''16-. aih''16.-. a''16.-. gisih''16-. | % m.43
  c''16(\mf\> b'16 ais'16 a'16 b'8)\! r16 cis''16-.\ff\> cis'''16-. cis''16-. gis''16( f''16)\! bih'16(\f\< d''16 e''16)\! r16 | % m.44
  r16 d''16-.\ff cisih''16.-. cis''16.-. cih''8-. c''16-. bih'16.-. b'16.-. aisih'16-. f''16(\mf\> e''16 dis''16 d''16 | % m.45
  e''8)\! r16 g'16-.\ff\> g''16-. g'16-. eih''16( d''16)\! gis''16(\f\< ais''16 c'''16)\! r8 ais''16-.\ff aih''16.-. a''32-.~ | % m.46
  a''16 gisih''8-. gis''16-. gih''16.-. g''16.-. fisih''16-. cis''16(\mf\> c''16 b'16 ais'16 c''8)\! r16 d''16-.\ff\> | % m.47
  d'''16-. d''16-. d''16( bih'16)\! f''16(\f\< g''16 gisih''16)\! r8 e''16-.\ff disih''16.-. dis''16.-. dih''8-. d''16-. | % m.48
  cisih''16.-. cis''16.-. cih''16-. fis''16(\mf\> f''16 e''16 dis''16 f''8)\! r16 fis'16-.\ff\> fis''16-. fis'16-. gis'16( fis'16)\! | % m.49
  cis''16(\f\< fis''16 ais''16)\! r8 fis''16-.\ff fih''16.-. f''16.-. eih''8-. e''16-. disih''16.-. dis''16.-. dih''16-. | % m.50
  f''16(\mf\> e''16 dis''16 d''16 e''8)\! r16 e''16-.\ff\> e'''16-. e''16-. b''16( e''16)\! dis''16(\f\< g''16 ais''16)\! r16 | % m.51
  r16 d''16-.\ff cisih''16.-. cis''16.-. cih''8-. c''16-. bih'16.-. b'16.-. aisih'16-. b''16(\mf\> ais''16 a''16 gis''16 | % m.52
  ais''8)\! r16 a'16-.\ff\> a''16-. a'16-. a'16( e'16)\! c''16(\f\< dis''16 fih''16)\! r8 g''16-.\ff fisih''16.-. fis''32-.~ | % m.53
  fis''16 fih''8-. f''16-. eih''16.-. e''16.-. disih''16-. e''16(\mf\> dis''16 d''16 cis''16 dis''8)\! r16 dis''16-.\ff\> | % m.54
  dis'''16-. dis''16-. g''16( dis''16)\! a'16(\f\< bih'16 d''16)\! r8 cis''16-.\ff cih''16.-. c''16.-. bih'8-. b'16-. | % m.55
  aisih'16.-. ais'16.-. aih'16-. c''16(\mf\> b'16 ais'16 a'16 b'8)\! r16 c''16-.\ff\> c'''16-. c''16-. g''16( e''16)\! | % m.56
  aih'16(\f\< c''16 d''16)\! r8 c'''16-.\ff bih''16.-. b''16.-. aisih''8-. ais''16-. aih''16.-. a''16.-. gisih''16-. | % m.57
  cis''16(\mf\> c''16 b'16 ais'16 c''8)\! r16 d''16-.\ff\> d'''16-. d''16-. bih''16( a''16)\! d''16(\f\< e''16 fis''16)\! r16 | % m.58
  r16 dis''16-.\ff dih''16.-. d''16.-. cisih''8-. cis''16-. cih''16.-. c''16.-. bih'16-. f''16(\mf\> e''16 dis''16 d''16 | % m.59
  e''8)\! r16 g'16-.\ff\> g''16-. g'16-. g'16( eih'16)\! ais'16(\f\< c''16 cisih''16)\! r8 a''16-.\ff gisih''16.-. gis''32-.~ | % m.60
  gis''16 gih''8-. g''16-. fisih''16.-. fis''16.-. fih''16-. b''16(\mf\> ais''16 a''16 gis''16 ais''8)\! r16 c''16-.\ff\> | % m.61
  c'''16-. c''16-. d''16( c''16)\! gis'16(\f\< cis''16 f''16)\! r8 d''16-.\ff cisih''16.-. cis''16.-. cih''8-. c''16-. | % m.62
  bih'16.-. b'16.-. aisih'16-. e''16(\mp\> dis''16 d''16 cis''16 dis''8)\! r16 f'16-.\f\> f''16-. f'16-. c''16( f'16)\! | % m.63
  f''16(\mf\< a''16 c'''16)\! r8 fis''16-.\f fih''16.-. f''16.-. eih''8-. e''16-. disih''16.-. dis''16.-. dih''16-. | % m.64
  fis''16(\mp\> f''16 e''16 dis''16 f''8)\! r16 fis''16-.\f\> fis'''16-. fis''16-. fis''16( cis''16)\! ais'16(\mf\< cis''16 disih''16)\! r16 | % m.65
  r16 fis''16-.\f fih''16.-. f''16.-. eih''8-. e''16-. disih''16.-. dis''16.-. dih''16-. f''16(\mp\> e''16 dis''16 d''16 | % m.66
  e''8)\! r16 e''16-.\f\> e'''16-. e''16-. gis''16( e''16)\! ais'16(\mf\< cih''16 dis''16)\! r8 dis''16-.\f dih''16.-. d''32-.~ | % m.67
  d''16 cisih''8-. cis''16-. cih''16.-. c''16.-. bih'16-. cis''16(\mp\> c''16 b'16 ais'16 c''8)\! r16 c''16-.\f\> | % m.68
  c'''16-. c''16-. g''16( e''16)\! gisih'16(\mf\< b'16 cis''16)\! r8 ais''16-.\f aih''16.-. a''16.-. gisih''8-. gis''16-. | % m.69
  gih''16.-. g''16.-. fisih''16-. gis''16(\mp\> g''16 fis''16 f''16 g''8)\! r16 g'16-.\f\> g''16-. g'16-. eih''16( d''16)\! | % m.70
  fis''16(\mf\< gis''16 ais''16)\! r8 f''16-.\f eih''16.-. e''16.-. disih''8-. dis''16-. dih''16.-. d''16.-. cisih''16-. | % m.71
  e''16(\mp\> dis''16 d''16 cis''16 dis''8)\! r16 dis''16-.\f\> dis'''16-. dis''16-. dis''16( cih''16)\! e''16(\mf\< fis''16 gih''16)\! r16 | % m.72
  r16 d''16-.\f cisih''16.-. cis''16.-. cih''8-. c''16-. bih'16.-. b'16.-. aisih'16-. cis''16(\mp\> c''16 b'16 ais'16 | % m.73
  c''8)\! r16 c''16-.\f\> c'''16-. c''16-. d''16( c''16)\! g'16(\mf\< c''16 e''16)\! r8 c'''16-.\f bih''16.-. b''32-.~ | % m.74
  b''16 aisih''8-. ais''16-. aih''16.-. a''16.-. gisih''16-. c''16(\mp\> b'16 ais'16 a'16 b'8)\! r16 c''16-.\f\> | % m.75
  c'''16-. c''16-. g''16( c''16)\! c''16(\mf\< e''16 g''16)\! r8 cis''16-.\f cih''16.-. c''16.-. bih'8-. b'16-. | % m.76
  aisih'16.-. ais'16.-. aih'16-. d''16(\mp\> cis''16 c''16 b'16 cis''8)\! r16 d''16-.\f\> d'''16-. d''16-. d''16( a'16)\! | % m.77
  g''16(\mf\< ais''16 cih'''16)\! r8 dis''16-.\f dih''16.-. d''16.-. cisih''8-. cis''16-. cih''16.-. c''16.-. bih'16-. | % m.78
  f''16(\mp\> e''16 dis''16 d''16 e''8)\! r16 fis'16-.\mf\> fis''16-. fis'16-. ais'16( fis'16)\! cis''16(\mp\< disih''16 fis''16)\! r16 | % m.79
  r16 g''16-.\mf fisih''16.-. fis''16.-. fih''8-. f''16-. eih''16.-. e''16.-. disih''16-. a''16(\p\> gis''16 g''16 fis''16 | % m.80
  gis''8)\! r16 ais'16-.\mf\> ais''16-. ais'16-. f''16( d''16)\! gih''16(\mp\< ais''16 c'''16)\! r8 b''16-.\mf aisih''16.-. ais''32-.~ | % m.81
  ais''16 aih''8-. a''16-. gisih''16.-. gis''16.-. gih''16-. cis''16(\p\> c''16 b'16 ais'16 c''8)\! r16 cis''16-.\mf\> | % m.82
  cis'''16-. cis''16-. aisih''16( gis''16)\! d''16(\mp\< e''16 fis''16)\! r8 dis''16-.\mf dih''16.-. d''16.-. cisih''8-. cis''16-. | % m.83
  cih''16.-. c''16.-. bih'16-. e''16(\p\> dis''16 d''16 cis''16 dis''8)\! r16 e''16-.\mf\> e'''16-. e''16-. e''16( cisih''16)\! | % m.84
  g''16(\mp\< a''16 aisih''16)\! r8 f''16-.\mf eih''16.-. e''16.-. disih''8-. dis''16-. dih''16.-. d''16.-. cisih''16-. | % m.85
  fis''16(\p\> f''16 e''16 dis''16 f''8)\! r16 fis'16-.\mf\> fis''16-. fis'16-. gis'16( fis'16)\! cis''16(\mp\< fis''16 ais''16)\! r16 | % m.86
  r16 fis''16-.\mf fih''16.-. f''16.-. eih''8-. e''16-. disih''16.-. dis''16.-. dih''16-. fis''16(\p\> f''16 e''16 dis''16 | % m.87
  f''8)\! r16 fis'16-.\mf\> fis''16-. fis'16-. cis''16( fis'16)\! fis''16(\mp\< ais''16 cis'''16)\! r8 fis''16-.\mf fih''16.-. f''32-.~ | % m.88
  f''16 eih''8-. e''16-. disih''16.-. dis''16.-. dih''16-. f''16(\p\> e''16 dis''16 d''16 e''8)\! r16 f''16-.\mf\> | % m.89
  f'''16-. f''16-. f''16( c''16)\! gis'16(\mp\< b'16 cisih''16)\! r8 e''16-.\mf disih''16.-. dis''16.-. dih''8-. d''16-. \bar "||" | % m.90
  }
    \new Staff \with {
    instrumentName = "Oboe"
    shortInstrumentName = "Ob."
    midiInstrument = "oboe"
  } {
  \clef treble
  \time 4/4
  r16 ais'16-.\mf aih'16.-. a'16.-. gisih'8-. r16 d''16(\p\> cis''16 c''8)\! r16 f''16-.\mp\> f''16-. f''16-. | % m.1
  f''16-. a''16( f''16 c'''16 f''16)\! ais'16(\mp\< cis''16 disih''16 fis''16 gis''16 ais''16 bih''16 cis'''16)\! r8. | % m.2
  dis''16.-.\mf dih''16.-. d''8-. r16 b'16(\p\> ais'16 a'16 gis'16 ais'16 a'16 g'16 fis'16 gis'8)\! | % m.3
  r8 dis'16-.\mp\> dis''16-. dis'16-. ais'16( g'16)\! gis'16(\mp\< aisih'16 cis''16 dis''16 f''16 fisih''16 gis''16 aih''16 aisih''16 | % m.4
  c'''16)\! c''16-.\mf bih'16.-. b'16.-. aisih'8-. d''16(\p\> cis''16 c''16 b'16 cis''16 c''16 ais'16 a'16 b'16 | % m.5
  ais'8)\! r16 gis'16-.\mf\> gis''16-. gis'16-. fih''16( dis''16 c''16)\! r8. bih'16(\mf\< d''16 e''16 fis''16 | % m.6
  gih''16 a''16 aisih''16)\! r8. fis''16-.\f fih''16-. f''16.-. eih''16.-. e''8-. disih''16-. dis''16.-. dih''32-.~ | % m.7
  dih''16 d''16-. r8. e''16(\mp\> dis''16 d''16 cis''16 dis''16 d''16 c''16 b'8)\! b'16-.\mf\> b''16-. | % m.8
  b'16-. b''16-. b'16-. b'16( gisih'16 fis'16 dis'16)\! fis'16(\mf\< gis'16 ais'16 bih'16 cis''16 dih''16 disih''16 f''16 fis''16 | % m.9
  g''16)\! cis''16-.\f cih''16.-. c''16.-. bih'8-. c''16(\mp\> b'16 ais'16 a'16 b'16 ais'16 gis'16 g'16 a'16 | % m.10
  gis'8)\! r16 d''16-.\mf\> d'''16-. d''16-. e''16( d''16 bih'16)\! r8. gis'16(\mf\< ais'16 bih'16 cis''16 | % m.11
  dih''16 disih''16 f''16)\! r8. b'16-.\f aisih'16-. ais'16.-. aih'16.-. a'8-. gisih'16-. gis'16.-. gih'32-.~ | % m.12
  gih'16 g'16-. r8. f''16(\mp\> e''16 dis''16 d''16 e''16 dis''16 cis''16 c''8)\! fis''16-.\mf\> fis''16-. | % m.13
  fis''16-. fis''16-. fis''16-. fis''16-. cis'''16( fis''16 fis''16)\! b16(\mf\< e'16 gis'16 b'16 cisih''16 e''16 fis''16 gis''16 aih''16 | % m.14
  b''16)\! c''16-.\f bih'16.-. b'16.-. aisih'8-. gis''16(\mp\> g''16 fis''16 f''16 g''16 fis''16 e''16 dis''16 f''16 | % m.15
  e''8)\! r16 dis''16-.\mf\> dis'''16-. dis''16-. dis''16( ais'16 dis'16)\! r8. c'16(\mf\< e'16 g'16 aih'16 | % m.16
  c''16 d''16 e''16)\! r8. c''16-.\f bih'16-. b'16.-. aisih'16.-. ais'8-. aih'16-. a'16.-. gisih'32-.~ | % m.17
  gisih'16 gis'16-. r8. f''16(\mp\> e''16 dis''16 d''16 e''16 dis''16 cis''16 c''8)\! ais'16-.\mf\> ais''16-. | % m.18
  ais'16-. ais''16-. ais'16-. d''16( ais'16 f'16 ais16)\! fis'16(\mf\< a'16 bih'16 d''16 e''16 fis''16 gih''16 a''16 aisih''16 | % m.19
  bih''16)\! f''16-.\f eih''16.-. e''16.-. disih''8-. fis''16(\mp\> f''16 e''16 dis''16 f''16 e''16 d''16 cis''16 dis''16 | % m.20
  d''8)\! r16 f'16-.\mf\> f''16-. f'16-. c''16( a'16 f'16)\! r8. a'16(\mf\< bih'16 d''16 e''16 | % m.21
  fis''16 gih''16 a''16)\! r8. ais'16-.\ff aih'16-. a'16.-. gisih'16.-. gis'8-. gih'16-. g'16.-. fisih'32-.~ | % m.22
  fisih'16 fis'16-. r8. dis''16(\mf\> d''16 cis''16 c''16 d''16 cis''16 b'16 ais'8)\! cis'16-.\f\> cis''16-. | % m.23
  cis'16-. cis''16-. cis'16-. aisih'16( gis'16 f'16 cis'16)\! aih'16(\f\< c''16 d''16 e''16 fih''16 g''16 gisih''16 aih''16 b''16 | % m.24
  c'''16)\! cis''16-.\ff cih''16.-. c''16.-. bih'8-. dis''16(\mf\> d''16 cis''16 c''16 d''16 cis''16 b'16 ais'16 c''16 | % m.25
  b'8)\! r16 g'16-.\f\> g''16-. g'16-. g'16( eih'16 d'16)\! r8. b'16(\f\< cis''16 dis''16 eih''16 | % m.26
  fis''16 gih''16 gisih''16)\! r8. dis''16-.\ff dih''16-. d''16.-. cisih''16.-. cis''8-. cih''16-. c''16.-. bih'32-.~ | % m.27
  bih'16 b'16-. r8. fis''16(\mf\> f''16 e''16 dis''16 f''16 e''16 d''16 cis''8)\! fis'16-.\f\> fis''16-. | % m.28
  fis'16-. fis''16-. fis'16-. gis'16( fis'16 disih'16 cis'16)\! fis'16(\f\< gis'16 aih'16 b'16 cih''16 cisih''16 dis''16 e''16 f''16 | % m.29
  fis''16)\! d''16-.\ff cisih''16.-. cis''16.-. cih''8-. b'16(\mf\> ais'16 a'16 gis'16 ais'16 a'16 g'16 fis'16 gis'16 | % m.30
  g'8)\! r16 g''16-.\f\> g''16-. g''16-. d'''16( g''16 g'16)\! r8. b16(\f\< e'16 gis'16 b'16 | % m.31
  cisih''16 e''16 fis''16)\! r8. cis''16-.\ff cih''16-. c''16.-. bih'16.-. b'8-. aisih'16-. ais'16.-. aih'32-.~ | % m.32
  aih'16 a'16-. r8. c''16(\mf\> b'16 ais'16 a'16 b'16 ais'16 gis'16 g'8)\! cis'''16-.\f\> cis'''16-. | % m.33
  cis'''16-. cis'''16-. cis'''16-. cis'''16( gis''16 cis''16 cis'16)\! dis'16(\f\< g'16 ais'16 cih''16 dis''16 f''16 g''16 gisih''16 ais''16 | % m.34
  bih''16)\! fis''16-.\ff fih''16.-. f''16.-. eih''8-. gis''16(\mf\> g''16 fis''16 f''16 g''16 fis''16 e''16 dis''16 f''16 | % m.35
  e''8)\! r16 c''16-.\f\> c'''16-. c''16-. e''16( c''16 g'16)\! r8. g'16(\f\< ais'16 cih''16 dis''16 | % m.36
  f''16 g''16 gisih''16)\! r8. f''16-.\ff eih''16-. e''16.-. disih''16.-. dis''8-. dih''16-. d''16.-. cisih''32-.~ | % m.37
  cisih''16 cis''16-. r8. fis''16(\mf\> f''16 e''16 dis''16 f''16 e''16 d''16 cis''8)\! f'16-.\f\> f''16-. | % m.38
  f'16-. f''16-. f'16-. c''16( a'16 f'16 c'16)\! ais'16(\f\< cih''16 dis''16 f''16 g''16 gisih''16 ais''16 bih''16 cih'''16 | % m.39
  d'''16)\! cis''16-.\ff cih''16.-. c''16.-. bih'8-. b'16(\mf\> ais'16 a'16 gis'16 ais'16 a'16 g'16 fis'16 gis'16 | % m.40
  g'8)\! r16 g'16-.\f\> g''16-. g'16-. eih''16( d''16 b'16)\! r8. cisih'16(\f\< e'16 fis'16 gis'16 | % m.41
  aih'16 b'16 cih''16)\! r8. d''16-.\ff cisih''16-. cis''16.-. cih''16.-. c''8-. bih'16-. b'16.-. aisih'32-.~ | % m.42
  aisih'16 ais'16-. r8. c''16(\mf\> b'16 ais'16 a'16 b'16 ais'16 gis'16 g'8)\! c''16-.\f\> c'''16-. | % m.43
  c''16-. c'''16-. c''16-. c''16( aih'16 g'16 e'16)\! cis'16(\f\< dis'16 f'16 fisih'16 gis'16 aih'16 aisih'16 c''16 cis''16 | % m.44
  d''16)\! d''16-.\ff cisih''16.-. cis''16.-. cih''8-. e''16(\mf\> dis''16 d''16 cis''16 dis''16 d''16 c''16 b'16 cis''16 | % m.45
  c''8)\! r16 g'16-.\f\> g''16-. g'16-. a'16( g'16 eih'16)\! r8. b'16(\f\< cis''16 dih''16 e''16 | % m.46
  fih''16 fisih''16 gis''16)\! r8. c''16-.\ff bih'16-. b'16.-. aisih'16.-. ais'8-. aih'16-. a'16.-. gisih'32-.~ | % m.47
  gisih'16 gis'16-. r8. e''16(\mf\> dis''16 d''16 cis''16 dis''16 d''16 c''16 b'8)\! f''16-.\f\> f''16-. | % m.48
  f''16-. f''16-. f''16-. f''16-. c'''16( f''16 f''16)\! cis'16(\f\< fis'16 ais'16 cis''16 disih''16 fis''16 gis''16 ais''16 bih''16 | % m.49
  cis'''16)\! fis''16-.\ff fih''16.-. f''16.-. eih''8-. fis''16(\mf\> f''16 e''16 dis''16 f''16 e''16 d''16 cis''16 dis''16 | % m.50
  d''8)\! r16 e''16-.\f\> e'''16-. e''16-. e''16( b'16 e'16)\! r8. dis'16(\f\< g'16 ais'16 cih''16 | % m.51
  dis''16 f''16 g''16)\! r8. cis''16-.\ff cih''16-. c''16.-. bih'16.-. b'8-. aisih'16-. ais'16.-. aih'32-.~ | % m.52
  aih'16 a'16-. r8. a''16(\mf\> gis''16 g''16 fis''16 gis''16 g''16 f''16 e''8)\! g''16-.\f\> g''16-. | % m.53
  g''16-. g''16-. g''16-. b''16( g''16 d'''16 g''16)\! a'16(\f\< c''16 dih''16 f''16 g''16 a''16 aisih''16 c'''16 cisih'''16 | % m.54
  dih'''16)\! dis''16-.\ff dih''16.-. d''16.-. cisih''8-. d''16(\mf\> cis''16 c''16 b'16 cis''16 c''16 ais'16 a'16 b'16 | % m.55
  ais'8)\! r16 c''16-.\f\> c'''16-. c''16-. g''16( e''16 c''16)\! r8. g'16(\f\< aih'16 c''16 d''16 | % m.56
  e''16 fih''16 g''16)\! r8. c''16-.\ff bih'16-. b'16.-. aisih'16.-. ais'8-. aih'16-. a'16.-. gisih'32-.~ | % m.57
  gisih'16 gis'16-. r8. cis''16(\mf\> c''16 b'16 ais'16 c''16 b'16 a'16 gis'8)\! dis'16-.\f\> dis''16-. | % m.58
  dis'16-. dis''16-. dis'16-. cih''16( ais'16 g'16 dis'16)\! cisih'16(\f\< e'16 fis'16 gis'16 aih'16 b'16 cih''16 cisih''16 dis''16 | % m.59
  e''16)\! fis''16-.\ff fih''16.-. f''16.-. eih''8-. g''16(\mf\> fis''16 f''16 e''16 fis''16 f''16 dis''16 d''16 e''16 | % m.60
  dis''8)\! r16 ais'16-.\f\> ais''16-. ais'16-. ais'16( gih'16 f'16)\! r8. c''16(\f\< d''16 e''16 fih''16 | % m.61
  g''16 gisih''16 aih''16)\! r8. d''16-.\ff cisih''16-. cis''16.-. cih''16.-. c''8-. bih'16-. b'16.-. aisih'32-.~ | % m.62
  aisih'16 ais'16-. r8. e''16(\mp\> dis''16 d''16 cis''16 dis''16 d''16 c''16 b'8)\! f'16-.\mf\> f''16-. | % m.63
  f'16-. f''16-. f'16-. g'16( f'16 dih'16 c'16)\! gis'16(\mf\< ais'16 bih'16 cis''16 dih''16 disih''16 f''16 fis''16 g''16 | % m.64
  gis''16)\! fis''16-.\f fih''16.-. f''16.-. eih''8-. fis''16(\mp\> f''16 e''16 dis''16 f''16 e''16 d''16 cis''16 dis''16 | % m.65
  d''8)\! r16 f''16-.\mf\> f''16-. f''16-. c'''16( f''16 f''16)\! r8. c'16(\mf\< f'16 a'16 c''16 | % m.66
  dih''16 f''16 g''16)\! r8. e''16-.\f disih''16-. dis''16.-. dih''16.-. d''8-. cisih''16-. cis''16.-. cih''32-.~ | % m.67
  cih''16 c''16-. r8. cis''16(\mp\> c''16 b'16 ais'16 c''16 b'16 a'16 gis'8)\! c'''16-.\mf\> c'''16-. | % m.68
  c'''16-. c'''16-. c'''16-. c'''16( g''16 c'''16 c''16)\! ais16(\mf\< d'16 f'16 gih'16 ais'16 c''16 d''16 disih''16 f''16 | % m.69
  fisih''16)\! a'16-.\f gisih'16.-. gis'16.-. gih'8-. g''16(\mp\> fis''16 f''16 e''16 fis''16 f''16 dis''16 d''16 e''16 | % m.70
  dis''8)\! r16 f'16-.\mf\> f''16-. f'16-. a'16( f'16 c'16)\! r8. gis'16(\mf\< b'16 cisih''16 e''16 | % m.71
  fis''16 gis''16 aih''16)\! r8. dis''16-.\f dih''16-. d''16.-. cisih''16.-. cis''8-. cih''16-. c''16.-. bih'32-.~ | % m.72
  bih'16 b'16-. r8. cis''16(\mp\> c''16 b'16 ais'16 c''16 b'16 a'16 gis'8)\! cis''16-.\mf\> cis'''16-. | % m.73
  cis''16-. cis'''16-. cis''16-. gis''16( f''16 cis''16 gis'16)\! g'16(\mf\< aih'16 c''16 d''16 e''16 fih''16 g''16 gisih''16 aih''16 | % m.74
  b''16)\! c''16-.\f bih'16.-. b'16.-. aisih'8-. c''16(\mp\> b'16 ais'16 a'16 b'16 ais'16 gis'16 g'16 a'16 | % m.75
  gis'8)\! r16 c''16-.\mf\> c'''16-. c''16-. aih''16( g''16 e''16)\! r8. aisih'16(\mf\< cis''16 dis''16 f''16 | % m.76
  fisih''16 gis''16 aih''16)\! r8. d''16-.\f cisih''16-. cis''16.-. cih''16.-. c''8-. bih'16-. b'16.-. aisih'32-.~ | % m.77
  aisih'16 ais'16-. r8. dis''16(\mp\> d''16 cis''16 c''16 d''16 cis''16 b'16 ais'8)\! f''16-.\mf\> f''16-. | % m.78
  f''16-. f''16-. f''16-. f''16( dih'''16 c'''16 a''16)\! fis'16(\mp\< gis'16 ais'16 bih'16 cis''16 dih''16 disih''16 f''16 fis''16 | % m.79
  g''16)\! g''16-.\mf fisih''16.-. fis''16.-. fih''8-. gis''16(\p\> g''16 fis''16 f''16 g''16 fis''16 e''16 dis''16 f''16 | % m.80
  e''8)\! r16 ais'16-.\mp\> ais''16-. ais'16-. c''16( ais'16 gih'16)\! r8. cis''16(\mp\< dis''16 eih''16 fis''16 | % m.81
  gih''16 gisih''16 ais''16)\! r8. c''16-.\mf bih'16-. b'16.-. aisih'16.-. ais'8-. aih'16-. a'16.-. gisih'32-.~ | % m.82
  gisih'16 gis'16-. r8. d''16(\p\> cis''16 c''16 b'16 cis''16 c''16 ais'16 a'8)\! dis'''16-.\mp\> dis''16-. | % m.83
  dis'''16-. dis''16-. dis'''16-. dis''16-. ais''16( dis''16 dis'16)\! b16(\mp\< e'16 gis'16 b'16 cisih''16 e''16 fis''16 gis''16 aih''16 | % m.84
  b''16)\! f''16-.\mf eih''16.-. e''16.-. disih''8-. f''16(\p\> e''16 dis''16 d''16 e''16 dis''16 cis''16 c''16 d''16 | % m.85
  cis''8)\! r16 fis''16-.\mp\> fis''16-. fis''16-. fis''16( cis'''16 fis''16)\! r8. fis'16(\mp\< ais'16 cis''16 disih''16 | % m.86
  fis''16 gis''16 ais''16)\! r8. fis''16-.\mf fih''16-. f''16.-. eih''16.-. e''8-. disih''16-. dis''16.-. dih''32-.~ | % m.87
  dih''16 d''16-. r8. fis''16(\p\> f''16 e''16 dis''16 f''16 e''16 d''16 cis''8)\! fis''16-.\mp\> fis''16-. | % m.88
  fis''16-. fis''16-. fis''16-. ais''16( fis''16 cis'''16 fis''16)\! a'16(\mp\< c''16 dih''16 f''16 g''16 a''16 aisih''16 c'''16 cisih'''16 | % m.89
  dih'''16)\! f''16-.\mf eih''16.-. e''16.-. disih''8-. e''16(\p\> dis''16 d''16 cis''16 dis''16 d''16 c''16 b'16 cis''16)\! \bar "||" | % m.90
  }
    \new Staff \with {
    instrumentName = "Clarinet in Bb"
    shortInstrumentName = "Cl. (Bb)"
    midiInstrument = "clarinet"
  } {
  \clef treble
  \transposition bes
  \time 4/4
  r8 c''16(\p\> b'16 ais'16 a'16 b'8)\! r16 f'16-.\mf\> dih''16( c''16)\! disih'16(\mp\< fis'16 gis'16 ais'16 | % m.1
  bih'16 cis''16)\! gis'16.-.\mf gih'16.-. g'16-. r8. g'16(\p\> fis'16 f'16 e'16 fis'16 f'16 dis'16 | % m.2
  d'16 e'16 dis'8)\! d''16-.\mf\> d''16( bih'16)\! r8 b16(\mp\< cis'16 dis'16 eih'16 fis'16 gih'16 gisih'16 | % m.3
  ais'16)\! fis'16-.\mf fih'16.-. f'16.-. eih'16-. e'8-. disih'16-. dis'16-. r8. d''16(\p\> cis''16 c''16 | % m.4
  b'16 cis''16 c''16 ais'16 a'16 b'16 ais'8)\! e'16-.\mf\> fis'16( e'16)\! r8 a'16(\mp\< b'16 cih''16 | % m.5
  d''16 disih''16 eih''16 fis''16 g''16)\! c''16-.\f bih'16.-. b'16.-. aisih'16-. ais'8-. aih'16-. a'16-. r8 | % m.6
  r16 fis''16(\mp\> f''16 e''16 dis''16 f''16 e''16 d''16 cis''16 dis''16 d''8)\! gis'16-.\f\> dis''16( gis'16)\! r16 | % m.7
  r16 d'16(\mf\< g'16 b'16 d''16 eih''16 g''16 a''16 b''16)\! e''16-.\f disih''16.-. dis''16.-. dih''16-. d''8-. | % m.8
  cisih''16-. cis''16-. r8. a'16(\mp\> gis'16 g'16 fis'16 gis'16 g'16 f'16 e'16 fis'16 f'8)\! | % m.9
  e''16-.\f\> e''16( b'16)\! r8 d'16(\mf\< fis'16 a'16 bih'16 d''16 e''16 fis''16 gih''16)\! d''16-.\f cisih''16.-. cis''32-.~ | % m.10
  cis''16 cih''16-. c''8-. bih'16-. b'16-. r8. fis''16(\mp\> f''16 e''16 dis''16 f''16 e''16 d''16 | % m.11
  cis''16 dis''16 d''8)\! c''16-.\f\> e''16( c''16)\! r8 g'16(\mf\< ais'16 cih''16 dis''16 f''16 g''16 gisih''16 | % m.12
  ais''16)\! fis'16-.\f fih'16.-. f'16.-. eih'16-. e'8-. disih'16-. dis'16-. r8. gis'16(\mp\> g'16 fis'16 | % m.13
  f'16 g'16 fis'16 e'16 dis'16 f'16 e'8)\! fis'16-.\f\> cis''16( ais'16)\! r8 ais16(\mf\< cih'16 dis'16 | % m.14
  f'16 g'16 gisih'16 ais'16 bih'16)\! b'16-.\f aisih'16.-. ais'16.-. aih'16-. a'8-. gisih'16-. gis'16-. r8 | % m.15
  r16 fis''16(\mp\> f''16 e''16 dis''16 f''16 e''16 d''16 cis''16 dis''16 d''8)\! d'16-.\f\> bih'16( a'16)\! r16 | % m.16
  r16 bih16(\mf\< d'16 e'16 fis'16 gih'16 a'16 aisih'16 bih'16)\! dis''16-.\f dih''16.-. d''16.-. cisih''16-. cis''8-. | % m.17
  cih''16-. c''16-. r8. g'16(\mp\> fis'16 f'16 e'16 fis'16 f'16 dis'16 d'16 e'16 dis'8)\! | % m.18
  cis''16-.\f\> cis''16( aisih'16)\! r8 dis'16(\mf\< f'16 g'16 gisih'16 ais'16 bih'16 cih''16 d''16)\! fis'16-.\f fih'16.-. f'32-.~ | % m.19
  f'16 eih'16-. e'8-. disih'16-. dis'16-. r8. gis'16(\mp\> g'16 fis'16 f'16 g'16 fis'16 e'16 | % m.20
  dis'16 f'16 e'8)\! g'16-.\f\> a'16( g'16)\! r8 g'16(\mf\< a'16 aisih'16 c''16 cisih''16 dih''16 e''16 | % m.21
  f''16)\! d''16-.\f cisih''16.-. cis''16.-. cih''16-. c''8-. bih'16-. b'16-. r8. a'16(\mf\> gis'16 g'16 | % m.22
  fis'16 gis'16 g'16 f'16 e'16 fis'16 f'8)\! e'16-.\ff\> b'16( e'16)\! r8 ais16(\f\< dis'16 g'16 | % m.23
  ais'16 cih''16 dis''16 f''16 g''16)\! d''16-.\ff cisih''16.-. cis''16.-. cih''16-. c''8-. bih'16-. b'16-. r8 | % m.24
  r16 dis''16(\mf\> d''16 cis''16 c''16 d''16 cis''16 b'16 ais'16 c''16 b'8)\! fis''16-.\ff\> fis''16( cis''16)\! r16 | % m.25
  r16 gis16(\f\< c'16 dis'16 fih'16 gis'16 ais'16 c''16 cisih''16)\! c''16-.\ff bih'16.-. b'16.-. aisih'16-. ais'8-. | % m.26
  aih'16-. a'16-. r8. e''16(\mf\> dis''16 d''16 cis''16 dis''16 d''16 c''16 b'16 cis''16 c''8)\! | % m.27
  g'16-.\ff\> b'16( g'16)\! r8 c'16(\f\< dis'16 fih'16 gis'16 ais'16 c''16 cisih''16 dis''16)\! gis'16-.\ff gih'16.-. g'32-.~ | % m.28
  g'16 fisih'16-. fis'8-. fih'16-. f'16-. r8. fis''16(\mf\> f''16 e''16 dis''16 f''16 e''16 d''16 | % m.29
  cis''16 dis''16 d''8)\! d'16-.\ff\> a'16( fis'16)\! r8 gis'16(\f\< aisih'16 cis''16 dis''16 f''16 fisih''16 gis''16 | % m.30
  aih''16)\! ais'16-.\ff aih'16.-. a'16.-. gisih'16-. gis'8-. gih'16-. g'16-. r8. f''16(\mf\> e''16 dis''16 | % m.31
  d''16 e''16 dis''16 cis''16 c''16 d''16 cis''8)\! dis'16-.\ff\> cih''16( ais'16)\! r8 bih16(\f\< d'16 e'16 | % m.32
  fis'16 gih'16 a'16 aisih'16 bih'16)\! d''16-.\ff cisih''16.-. cis''16.-. cih''16-. c''8-. bih'16-. b'16-. r8 | % m.33
  r16 e''16(\mf\> dis''16 d''16 cis''16 dis''16 d''16 c''16 b'16 cis''16 c''8)\! g'16-.\ff\> g'16( eih'16)\! r16 | % m.34
  r16 gis'16(\f\< ais'16 c''16 cisih''16 dis''16 eih''16 fih''16 g''16)\! b'16-.\ff aisih'16.-. ais'16.-. aih'16-. a'8-. | % m.35
  gisih'16-. gis'16-. r8. dis''16(\mf\> d''16 cis''16 c''16 d''16 cis''16 b'16 ais'16 c''16 b'8)\! | % m.36
  fis'16-.\ff\> gis'16( fis'16)\! r8 a'16(\f\< b'16 cih''16 d''16 disih''16 eih''16 fis''16 g''16)\! gis'16-.\ff gih'16.-. g'32-.~ | % m.37
  g'16 fisih'16-. fis'8-. fih'16-. f'16-. r8. gis'16(\mf\> g'16 fis'16 f'16 g'16 fis'16 e'16 | % m.38
  dis'16 f'16 e'8)\! fis'16-.\ff\> cis''16( fis'16)\! r8 c'16(\f\< f'16 a'16 c''16 dih''16 f''16 g''16 | % m.39
  a''16)\! dis''16-.\ff dih''16.-. d''16.-. cisih''16-. cis''8-. cih''16-. c''16-. r8. b'16(\mf\> ais'16 a'16 | % m.40
  gis'16 ais'16 a'16 g'16 fis'16 gis'16 g'8)\! gis'16-.\ff\> gis'16( dis'16)\! r8 fis'16(\f\< ais'16 cis''16 | % m.41
  disih''16 fis''16 gis''16 ais''16 bih''16)\! e''16-.\ff disih''16.-. dis''16.-. dih''16-. d''8-. cisih''16-. cis''16-. r8 | % m.42
  r16 d''16(\mf\> cis''16 c''16 b'16 cis''16 c''16 ais'16 a'16 b'16 ais'8)\! d'16-.\ff\> fis'16( d'16)\! r16 | % m.43
  r16 fis'16(\f\< a'16 bih'16 d''16 e''16 fis''16 gih''16 a''16)\! dis''16-.\ff dih''16.-. d''16.-. cisih''16-. cis''8-. | % m.44
  cih''16-. c''16-. r8. f''16(\mf\> e''16 dis''16 d''16 e''16 dis''16 cis''16 c''16 d''16 cis''8)\! | % m.45
  gis'16-.\ff\> dis''16( c''16)\! r8 e'16(\f\< fisih'16 a'16 b'16 cis''16 dih''16 e''16 fih''16)\! c''16-.\ff bih'16.-. b'32-.~ | % m.46
  b'16 aisih'16-. ais'8-. aih'16-. a'16-. r8. dis''16(\mf\> d''16 cis''16 c''16 d''16 cis''16 b'16 | % m.47
  ais'16 c''16 b'8)\! f'16-.\ff\> dih''16( c''16)\! r8 disih'16(\f\< fis'16 gis'16 ais'16 bih'16 cis''16 dih''16 | % m.48
  disih''16)\! g'16-.\ff fisih'16.-. fis'16.-. fih'16-. f'8-. eih'16-. e'16-. r8. gis'16(\mf\> g'16 fis'16 | % m.49
  f'16 g'16 fis'16 e'16 dis'16 f'16 e'8)\! gis'16-.\ff\> gis'16( fih'16)\! r8 g'16(\f\< a'16 b'16 | % m.50
  cih''16 d''16 disih''16 eih''16 fis''16)\! fis'16-.\ff fih'16.-. f'16.-. eih'16-. e'8-. disih'16-. dis'16-. r8 | % m.51
  r16 e''16(\mf\> dis''16 d''16 cis''16 dis''16 d''16 c''16 b'16 cis''16 c''8)\! cis''16-.\ff\> dis''16( cis''16)\! r16 | % m.52
  r16 d'16(\f\< e'16 fih'16 g'16 gisih'16 aih'16 b'16 c''16)\! ais'16-.\ff aih'16.-. a'16.-. gisih'16-. gis'8-. | % m.53
  gih'16-. g'16-. r8. g'16(\mf\> fis'16 f'16 e'16 fis'16 f'16 dis'16 d'16 e'16 dis'8)\! | % m.54
  f'16-.\ff\> c''16( f'16)\! r8 b16(\f\< e'16 gis'16 b'16 cisih''16 e''16 fis''16 gis''16)\! dis''16-.\ff dih''16.-. d''32-.~ | % m.55
  d''16 cisih''16-. cis''8-. cih''16-. c''16-. r8. d''16(\mf\> cis''16 c''16 b'16 cis''16 c''16 ais'16 | % m.56
  a'16 b'16 ais'8)\! d''16-.\ff\> d''16( a'16)\! r8 d'16(\f\< fis'16 a'16 bih'16 d''16 e''16 fis''16 | % m.57
  gih''16)\! dis''16-.\ff dih''16.-. d''16.-. cisih''16-. cis''8-. cih''16-. c''16-. r8. e''16(\mf\> dis''16 d''16 | % m.58
  cis''16 dis''16 d''16 c''16 b'16 cis''16 c''8)\! fis'16-.\ff\> ais'16( fis'16)\! r8 b16(\f\< d'16 eih'16 | % m.59
  g'16 a'16 b'16 cih''16 d''16)\! a'16-.\ff gisih'16.-. gis'16.-. gih'16-. g'8-. fisih'16-. fis'16-. r8 | % m.60
  r16 c''16(\mf\> b'16 ais'16 a'16 b'16 ais'16 gis'16 g'16 a'16 gis'8)\! d'16-.\ff\> a'16( fis'16)\! r16 | % m.61
  r16 ais16(\f\< cih'16 dis'16 f'16 g'16 gisih'16 ais'16 bih'16)\! e''16-.\ff disih''16.-. dis''16.-. dih''16-. d''8-. | % m.62
  cisih''16-. cis''16-. r8. fis''16(\mp\> f''16 e''16 dis''16 f''16 e''16 d''16 cis''16 dis''16 d''8)\! | % m.63
  g'16-.\f\> eih''16( d''16)\! r8 fih'16(\mf\< gis'16 ais'16 c''16 cisih''16 dis''16 eih''16 fih''16)\! gis'16-.\f gih'16.-. g'32-.~ | % m.64
  g'16 fisih'16-. fis'8-. fih'16-. f'16-. r8. gis'16(\mp\> g'16 fis'16 f'16 g'16 fis'16 e'16 | % m.65
  dis'16 f'16 e'8)\! g'16-.\f\> g'16( eih'16)\! r8 g'16(\mf\< a'16 b'16 cih''16 d''16 disih''16 eih''16 | % m.66
  fis''16)\! fis'16-.\f fih'16.-. f'16.-. eih'16-. e'8-. disih'16-. dis'16-. r8. f''16(\mp\> e''16 dis''16 | % m.67
  d''16 e''16 dis''16 cis''16 c''16 d''16 cis''8)\! dis'16-.\f\> f'16( dis'16)\! r8 e'16(\mf\< fis'16 gih'16 | % m.68
  a'16 aisih'16 bih'16 cis''16 d''16)\! cis''16-.\f cih''16.-. c''16.-. bih'16-. b'8-. aisih'16-. ais'16-. r8 | % m.69
  r16 b'16(\mp\> ais'16 a'16 gis'16 ais'16 a'16 g'16 fis'16 gis'16 g'8)\! a'16-.\f\> e''16( a'16)\! r16 | % m.70
  r16 dis'16(\mf\< gis'16 c''16 dis''16 fih''16 gis''16 ais''16 c'''16)\! g'16-.\f fisih'16.-. fis'16.-. fih'16-. f'8-. | % m.71
  eih'16-. e'16-. r8. f''16(\mp\> e''16 dis''16 d''16 e''16 dis''16 cis''16 c''16 d''16 cis''8)\! | % m.72
  e''16-.\f\> e''16( b'16)\! r8 dis'16(\mf\< g'16 ais'16 cih''16 dis''16 f''16 g''16 gisih''16)\! dis''16-.\f dih''16.-. d''32-.~ | % m.73
  d''16 cisih''16-. cis''8-. cih''16-. c''16-. r8. d''16(\mp\> cis''16 c''16 b'16 cis''16 c''16 ais'16 | % m.74
  a'16 b'16 ais'8)\! d'16-.\f\> fis'16( d'16)\! r8 fis'16(\mf\< a'16 bih'16 d''16 e''16 fis''16 gih''16 | % m.75
  a''16)\! d''16-.\f cisih''16.-. cis''16.-. cih''16-. c''8-. bih'16-. b'16-. r8. dis''16(\mp\> d''16 cis''16 | % m.76
  c''16 d''16 cis''16 b'16 ais'16 c''16 b'8)\! e'16-.\f\> b'16( gis'16)\! r8 b16(\mf\< cisih'16 e'16 | % m.77
  fis'16 gis'16 aih'16 b'16 cih''16)\! f''16-.\f eih''16.-. e''16.-. disih''16-. dis''8-. dih''16-. d''16-. r8 | % m.78
  r16 g'16(\mp\> fis'16 f'16 e'16 fis'16 f'16 dis'16 d'16 e'16 dis'8)\! gis'16-.\mf\> fih''16( dis''16)\! r16 | % m.79
  r16 fisih'16(\mp\< a'16 b'16 cis''16 dih''16 e''16 fih''16 fisih''16)\! ais'16-.\mf aih'16.-. a'16.-. gisih'16-. gis'8-. | % m.80
  gih'16-. g'16-. r8. c''16(\p\> b'16 ais'16 a'16 b'16 ais'16 gis'16 g'16 a'16 gis'8)\! | % m.81
  d''16-.\mf\> d''16( bih'16)\! r8 d'16(\mp\< e'16 fis'16 gih'16 a'16 aisih'16 bih'16 cis''16)\! dis''16-.\mf dih''16.-. d''32-.~ | % m.82
  d''16 cisih''16-. cis''8-. cih''16-. c''16-. r8. f''16(\p\> e''16 dis''16 d''16 e''16 dis''16 cis''16 | % m.83
  c''16 d''16 cis''8)\! fis'16-.\mf\> gis'16( fis'16)\! r8 gis'16(\mp\< ais'16 bih'16 cis''16 dih''16 disih''16 f''16 | % m.84
  fis''16)\! g'16-.\mf fisih'16.-. fis'16.-. fih'16-. f'8-. eih'16-. e'16-. r8. g'16(\p\> fis'16 f'16 | % m.85
  e'16 fis'16 f'16 dis'16 d'16 e'16 dis'8)\! gis'16-.\mf\> dis''16( gis'16)\! r8 dis'16(\mp\< gis'16 c''16 | % m.86
  dis''16 fih''16 gis''16 ais''16 c'''16)\! gis'16-.\mf gih'16.-. g'16.-. fisih'16-. fis'8-. fih'16-. f'16-. r8 | % m.87
  r16 gis'16(\p\> g'16 fis'16 f'16 g'16 fis'16 e'16 dis'16 f'16 e'8)\! gis'16-.\mf\> gis'16( dis'16)\! r16 | % m.88
  r16 g'16(\mp\< b'16 d''16 eih''16 g''16 a''16 b''16 cih'''16)\! g'16-.\mf fisih'16.-. fis'16.-. fih'16-. f'8-. | % m.89
  eih'16-. e'16-. r8. fis''16(\p\> f''16 e''16 dis''16 f''16 e''16 d''16 cis''16 dis''16 d''8)\! \bar "||" | % m.90
  }
    \new Staff \with {
    instrumentName = "Bassoon"
    shortInstrumentName = "Bsn."
    midiInstrument = "bassoon"
  } {
  \clef bass
  \time 4/4
  r8. b,16-.\mp\> b16-. b,16-. des16( b,16 aeh,16)\! r16 f,16(\mp\< g,16 aeh,16 bes,16 bih,16 cih16 | % m.1
  d16 es16 e16 f16 ges16 g16 gih16)\! r16 ges16-.\mf fih16.-. f16.-. eih8-. e16-. r16 | % m.2
  r16 d16(\p\> des16 c8)\! r16 b,16-.\mp\> b16-. b,16-. b16-. b,16-. ges16( b,16 b,,16)\! r8 | % m.3
  r16 b,16(\mp\< e16 as16 b16 deh'16 e'16 ges'16 as'16)\! des16-.\mf cih16.-. c16.-. bih,8-. b,16-. | % m.4
  c'16(\p\> b16 bes16 a16 b16 bes16 as16 g16 a16 as16 ges16 g8)\! f16-.\mp\> f16( c16)\! | % m.5
  r8 as,16(\mf\< c16 es16 fih16 as16 bes16 c'16 deh'16)\! r4 r16 es16-.\f | % m.6
  dih16.-. d16.-. deh16-. des8-. cih16-. c16-. bih,16.-. b,16.-. beh,8-. r8. | % m.7
  f16(\mp\> e16 es16 d16 e8)\! r4 r16 des16-.\mf\> des'16-. des16-. f16( des16)\! | % m.8
  r16 d,16(\mf\< f,16 gih,16 bes,16 c16 d16 eeh16 f16 geh16 gih16 a16)\! es16-.\f dih16-. d16.-. deh32-.~ | % m.9
  deh16 des8-. cih16-. c16.-. bih,16.-. b,16-. beh,8-. bes,16-. c16(\mp\> b,16 bes,16 a,8)\! | % m.10
  r4 r16 d16-.\mf\> a16( ges16)\! b,16(\mf\< deh16 e16 ges16 as16 aih16)\! r8 | % m.11
  r8. a16-.\f aeh16-. as16.-. gih16.-. g8-. geh16-. r4 es16(\mp\> | % m.12
  d16 des16 c16 d16 des16 b,8)\! r8 ges,16-.\mf\> ges16-. ges,16-. eeh16( des16 bes,16)\! r16 | % m.13
  r8 dih16(\mf\< f16 g16 a16)\! r8. es16-.\f dih16-. d16.-. deh16.-. des8-. | % m.14
  cih16-. c16.-. bih,16.-. b,16-. beh,8-. bes,16-. as16(\mp\> g16 ges16 f8)\! r8. | % m.15
  r8 es16-.\mf\> es16( cih16)\! d16(\mf\< e16 ges16 gih16 a16 beh16)\! r4 r16 | % m.16
  c16-.\f bih,16-. b,16.-. beh,16.-. bes,8-. aih,16-. r4 d16(\mp\> des16 c16 b,16 | % m.17
  des16 c16 bes,8)\! r8 ges,16-.\mf\> ges16-. ges,16-. as,16( ges,16 eeh,16)\! r8. c16(\mf\< | % m.18
  d16 eeh16 f16)\! r8. des16-.\f cih16-. c16.-. bih,16.-. b,8-. beh,16-. bes,16.-. aih,32-.~ | % m.19
  aih,16 a,16-. aeh,8-. as,16-. ges16(\mp\> f16 e16 es8)\! r4 r16 ges16-.\mf\> | % m.20
  des'16( ges16)\! c16(\mf\< f16 a16 c'16 dih'16 f'16)\! r4 r16 d16-.\f deh16-. des16-.~ | % m.21
  des32 cih16.-. c8-. bih,16-. r4 a16(\mf\> as16 g16 ges16 as16 g16 f16~ | % m.22
  f16)\! r8 e16-.\f\> e'16-. e16-. e16( b,16 e,16)\! r8. des16(\f\< f16 as16 beh16)\! | % m.23
  r8. c'16-.\ff bih16-. b16.-. beh16.-. bes8-. aih16-. a16.-. aeh16.-. as16-. gih16-.~ | % m.24
  gih16 g16-. des16(\mf\> c16 b,16 bes,8)\! r4 r16 e16-.\f\> as16( e16)\! a,16(\f\< | % m.25
  c16 dih16 f16 g16 a16)\! r4 r16 bes16-.\ff aih16-. a16.-. aeh16.-. as16-.~ | % m.26
  as16 gih16-. r4 es16(\mf\> d16 des16 c16 d16 des16 b,8)\! r8 | % m.27
  f,16-.\f\> f16-. f,16-. c16( a,16 f,16)\! r8. des16(\f\< eeh16 ges16 as16)\! r8. | % m.28
  ges16-.\ff fih16-. f16.-. eih16.-. e8-. eeh16-. es16.-. dih16.-. d16-. deh8-. des16-. d16(\mf\> | % m.29
  des16 c16 b,8)\! r4 r16 b,16-.\f\> aeh16( ges16)\! geh,16(\f\< a,16 b,16 des16 | % m.30
  dih16 e16)\! r4 r16 f16-.\ff eih16-. e16.-. eeh16.-. es8-. dih16-. r16 | % m.31
  r8. d16(\mf\> des16 c16 b,16 des16 c16 bes,8)\! r8 c16-.\f\> c'16-. c16-. | % m.32
  c16( aih,16 g,16)\! r8. c16(\f\< d16 e16 fih16)\! r8. des16-.\ff cih16-. c16-.~ | % m.33
  c32 bih,16.-. b,8-. beh,16-. bes,16.-. aih,16.-. a,16-. aeh,8-. as,16-. f16(\mf\> e16 es16 d16~ | % m.34
  d16)\! r4 r16 as16-.\f\> bes16( as16)\! b,16(\f\< des16 dih16 e16 fih16 geh16)\! r16 | % m.35
  r4 des16-.\ff cih16-. c16.-. bih,16.-. b,8-. beh,16-. r4 | % m.36
  e16(\mf\> es16 d16 des16 es16 d16 c8)\! r8 ges16-.\f\> ges'16-. ges16-. des'16( ges16 ges,16)\! | % m.37
  r8. des16(\f\< ges16 bes16 des'16)\! r8. ges16-.\ff fih16-. f16.-. eih16.-. e16-.~ | % m.38
  e16 eeh16-. es16.-. dih16.-. d16-. deh8-. des16-. es16(\mf\> d16 des16 c8)\! r8 | % m.39
  r8. c'16-.\f\> c'16( g16)\! b,16(\f\< es16 ges16 aeh16 b16 des'16)\! r4 | % m.40
  r16 as16-.\ff gih16-. g16.-. geh16.-. ges8-. fih16-. r4 e16(\mf\> es16 d16 | % m.41
  des16 es16 d16 c8)\! r8 d16-.\f\> d'16-. d16-. ges16( d16 a,16)\! r8. | % m.42
  f16(\f\< as16 beh16 des'16)\! r8. c'16-.\ff bih16-. b16.-. beh16.-. bes8-. aih16-. a16-.~ | % m.43
  a32 aeh16.-. as16-. gih8-. g16-. des16(\mf\> c16 b,16 bes,8)\! r4 r16 | % m.44
  d16-.\f\> a16( ges16)\! bes,16(\f\< cih16 es16 f16 g16 aeh16)\! r4 r16 ges16-.\ff fih16-. | % m.45
  f16.-. eih16.-. e8-. eeh16-. r4 a16(\mf\> as16 g16 ges16 as16 g16 | % m.46
  f8)\! r8 c16-.\f\> c'16-. c16-. aih16( g16 e16)\! r8. bih,16(\f\< d16 e16 | % m.47
  ges16)\! r8. es16-.\ff dih16-. d16.-. deh16.-. des8-. cih16-. c16.-. bih,16.-. b,16-. | % m.48
  beh,8-. bes,16-. ges16(\mf\> f16 e16 es8)\! r4 r16 ges16-.\f\> ges16( eeh16)\! | % m.49
  ges,16(\f\< as,16 bes,16 bih,16 des16 dih16)\! r4 r16 f16-.\ff eih16-. e16.-. eeh16.-. | % m.50
  es8-. dih16-. r4 e16(\mf\> es16 d16 des16 es16 d16 c8)\! r16 | % m.51
  r16 d16-.\f\> d'16-. d16-. e16( d16 bih,16)\! r8. d16(\f\< e16 fih16 g16)\! r8 | % m.52
  r16 bes16-.\ff aih16-. a16.-. aeh16.-. as8-. gih16-. g16.-. geh16.-. ges16-. fih8-. f16-. | % m.53
  ges16(\mf\> f16 e16 es8)\! r4 r16 e16-.\f\> b16( e16)\! bes,16(\f\< es16 g16 | % m.54
  bes16 cih'16 es'16)\! r4 r16 d16-.\ff deh16-. des16.-. cih16.-. c8-. bih,16-. | % m.55
  r4 c16(\mf\> b,16 bes,16 a,16 b,16 bes,16 as,8)\! r8 c16-.\f\> c'16-. | % m.56
  c16-. c16( g,16 c,16)\! r8. c16(\f\< e16 g16 aih16)\! r8. des16-.\ff cih16-. | % m.57
  c16.-. bih,16.-. b,8-. beh,16-. bes,16.-. aih,16.-. a,16-. aeh,8-. as,16-. d16(\mf\> des16 c16 | % m.58
  b,8)\! r4 r16 e16-.\f\> as16( e16)\! a,16(\f\< c16 dih16 f16 g16 a16)\! | % m.59
  r4 r16 g16-.\ff geh16-. ges16.-. fih16.-. f8-. eih16-. r8. | % m.60
  r16 bes16(\mf\> a16 as16 g16 a16 as16 ges8)\! r8 c16-.\f\> c'16-. c16-. g16( e16 | % m.61
  c16)\! r8. as,16(\f\< beh,16 des16 es16)\! r8. es16-.\ff dih16-. d16.-. deh16.-. | % m.62
  des8-. cih16-. c16.-. bih,16.-. b,16-. beh,8-. bes,16-. f16(\mp\> e16 es16 d8)\! r16 | % m.63
  r4 f16-.\mf\> dih'16( c'16)\! eeh16(\mf\< ges16 as16 bes16 bih16 des'16)\! r8. | % m.64
  r8 ges16-.\f fih16-. f16.-. eih16.-. e8-. eeh16-. r4 ges16(\mp\> f16 | % m.65
  e16 es16 f16 e16 d8)\! r8 f16-.\mf\> f'16-. f16-. f16( dih16 c16)\! r8 | % m.66
  r16 e16(\mf\< ges16 as16 aih16)\! r8. es16-.\f dih16-. d16.-. deh16.-. des8-. cih16-. | % m.67
  c16.-. bih,16.-. b,16-. beh,8-. bes,16-. des16(\mp\> c16 b,16 bes,8)\! r4 | % m.68
  r16 b,16-.\mf\> des16( b,16)\! des16(\mf\< es16 eih16 ges16 gih16 aeh16)\! r4 r16 a16-.\f | % m.69
  aeh16-. as16.-. gih16.-. g8-. geh16-. r4 g16(\mp\> ges16 f16 e16 ges16 | % m.70
  f16 es8)\! r8 f16-.\mf\> f'16-. f16-. c'16( f16 f,16)\! r8. b,16(\mf\< e16 | % m.71
  as16 b16)\! r8. es16-.\f dih16-. d16.-. deh16.-. des8-. cih16-. c16.-. bih,16.-. | % m.72
  b,16-. beh,8-. bes,16-. des16(\mp\> c16 b,16 bes,8)\! r4 r16 des16-.\mf\> des16( | % m.73
  as,16)\! c16(\mf\< e16 g16 aih16 c'16 d'16)\! r4 r16 c16-.\f bih,16-. b,16.-. beh,32-.~ | % m.74
  beh,16 bes,8-. aih,16-. r4 c16(\mp\> b,16 bes,16 a,16 b,16 bes,16 as,8)\! | % m.75
  r8 c16-.\mf\> c'16-. c16-. e16( c16 g,16)\! r8. f16(\mf\< as16 beh16 des'16)\! r16 | % m.76
  r8 des16-.\f cih16-. c16.-. bih,16.-. b,8-. beh,16-. bes,16.-. aih,16.-. a,16-. aeh,8-. | % m.77
  as,16-. es16(\mp\> d16 des16 c8)\! r4 r16 e16-.\mf\> b16( as16)\! c16(\mf\< dih16 | % m.78
  f16 g16 a16 beh16)\! r4 r16 ges16-.\mf fih16-. f16.-. eih16.-. e8-. | % m.79
  eeh16-. r4 as16(\p\> g16 ges16 f16 g16 ges16 e8)\! r8 a,16-.\mp\> | % m.80
  a16-. a,16-. geh16( e16 des16)\! r8. gih,16(\mp\< bes,16 c16 d16)\! r8. b16-.\mf | % m.81
  beh16-. bes16.-. aih16.-. a8-. aeh16-. as16.-. gih16.-. g16-. geh8-. ges16-. des16(\p\> c16 | % m.82
  b,16 bes,8)\! r4 r16 d16-.\mp\> d16( bih,16)\! es16(\mp\< f16 g16 aeh16 bes16 | % m.83
  bih16)\! r4 r16 e16-.\mf eeh16-. es16.-. dih16.-. d8-. deh16-. r8 | % m.84
  r8 f16(\p\> e16 es16 d16 e16 es16 des8)\! r8 f16-.\mp\> f'16-. f16-. g16( | % m.85
  f16 dih16)\! r8. as,16(\mp\< bes,16 bih,16 des16)\! r8. ges16-.\mf fih16-. f16.-. eih32-.~ | % m.86
  eih16 e8-. eeh16-. es16.-. dih16.-. d16-. deh8-. des16-. ges16(\p\> f16 e16 es8)\! | % m.87
  r4 r16 ges16-.\mp\> des'16( ges16)\! des16(\mp\< ges16 bes16 des'16 eeh'16 ges'16)\! r8 | % m.88
  r8. f16-.\mf eih16-. e16.-. eeh16.-. es8-. dih16-. r4 f16(\p\> | % m.89
  e16 es16 d16 e16 es16 des8)\! r8 e16-.\mp\> e'16-. e16-. e16( b,16 e,16)\! r16 \bar "||" | % m.90
  }
  >>
  >>
  \layout {
}
  \midi { }
}
