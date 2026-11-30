\version "2.24.4"

\header {
  title = "Shards of Ecstasy"
  subtitle = "Phasing Glissandi and Messiaenic Interjections for Piano Trio"
  instrument = "Violin, Violoncello, Piano"
  composer = "Sebastian Adams (2026-11-30, gemini-2.5-pro)"
  copyright = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
  tagline = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
}

\score {
  <<
  \new StaffGroup <<
    \new Staff \with {
    instrumentName = "Violin"
    shortInstrumentName = "Vln."
    midiInstrument = "violin"
  } {
  \clef treble
  \tempo "Ferocissimo ed ecstatico" 4 = 120
  \time 4/4
  r16 f'16->\glissando\mf\<^"molto sul pont., feroce" fis'16\glissando fisih'16\glissando g'16\glissando fis'16\glissando f'16\! r4 r16 f'16->\glissando\> fih'16\glissando fis'16\glissando fisih'16\glissando | % m.1
  g'16\glissando fisih'16\glissando g'16\! r16 g'16->\glissando\< fisih'16\glissando fis'16\glissando fisih'16\glissando fis'16\glissando fisih'16\glissando fih'16\glissando f'16\! r16 f'16->\glissando\> g'16\glissando gih'16\glissando | % m.2
  g'16\glissando fis'16\glissando f'16\! r16 f'16->\glissando\< fis'16\glissando fisih'16\glissando fis'16\glissando fisih'16\glissando g'16\glissando gih'16\! r4 gis'16->\glissando\> | % m.3
  gih'16\glissando fisih'16\glissando g'16\glissando fih'16\glissando fis'16\glissando f'16\! r16 f'16->\glissando\< g'16\glissando gis'16\glissando gih'16\glissando g'16\glissando f'16\! r8. | % m.4
  f'16->\glissando\> fis'16\glissando fisih'16\glissando g'16\glissando gih'16\glissando gis'16\! r16 gisih'16->\glissando\< gis'16\glissando g'16\glissando gih'16\glissando fis'16\glissando fisih'16\glissando fih'16\glissando f'16\! r16 | % m.5
  r8 e'16->\glissando\> fisih'16\glissando gih'16\glissando g'16\glissando fih'16\glissando e'16\! r8 e'16->\glissando\< f'16\glissando fih'16\glissando fis'16\glissando fisih'16\glissando g'16\glissando | % m.6
  gih'16\! r8 gih'16->\glissando\> g'16\glissando fih'16\glissando fis'16\glissando eih'16\glissando e'16\! r16 e'16->\glissando\< fisih'16\glissando gih'16\glissando g'16\glissando fih'16\glissando e'16\! | % m.7
  r4 r16 e'16->\glissando\> f'16\glissando fih'16\glissando fis'16\glissando fisih'16\glissando g'16\glissando gih'16\! r16 gih'16->\glissando\< g'16\glissando fis'16\glissando | % m.8
  fisih'16\glissando f'16\glissando fih'16\glissando eih'16\glissando e'16\! r16 e'16->\glissando\> fis'16\glissando g'16\glissando fisih'16\glissando fis'16\glissando e'16\! r16 e'16->\glissando\< f'16\glissando eih'16\glissando | % m.9
  fis'16\glissando fih'16\glissando fisih'16\glissando g'16\! r4 g'16->\glissando\> fisih'16\glissando fis'16\glissando fih'16\glissando fis'16\glissando f'16\glissando eih'16\glissando e'16\! | % m.10
  <b' cis''>16-^\ff^"ord., non div." <b' cis''>8-^ <b' cis''>16-> <b' cis''>8-^ <b' cis''>8.-^ <b' cis''>16-> <b' cis''>16-> <b' cis''>8-^ <b' cis''>16-> <b' cis''>8-^ | % m.11
  r8. dis''16->\glissando\mf\< f''16\glissando fih''16\glissando f''16\glissando e''16\glissando dis''16\! r8. dis''16->\glissando\> e''16\glissando disih''16\glissando f''16\glissando | % m.12
  eih''16\glissando fih''16\! r16 fih''16->\glissando\< f''16\glissando fih''16\glissando f''16\glissando disih''16\glissando e''16\glissando disih''16\glissando dis''16\! r8. dis''16->\glissando\> f''16\glissando | % m.13
  fih''16\glissando f''16\glissando e''16\glissando dis''16\! r8 dis''16->\glissando\< e''16\glissando eih''16\glissando e''16\glissando eih''16\glissando f''16\glissando fih''16\! r8 fis''16->\glissando\> | % m.14
  fih''16\glissando f''16\glissando e''16\glissando disih''16\glissando dis''16\! r16 dis''16->\glissando\< f''16\glissando fis''16\glissando fih''16\glissando f''16\glissando dis''16\! r4 | % m.15
  d''16->\glissando\f\>^"crushed bow" dis''16\glissando disih''16\glissando e''16\glissando eih''16\glissando f''16\glissando fih''16\! r8 fih''16->\glissando\< f''16\glissando e''16\glissando eih''16\glissando dis''16\glissando disih''16\glissando dih''16\glissando | % m.16
  d''16\! r16 d''16->\glissando\> eih''16\glissando fih''16\glissando f''16\glissando disih''16\glissando d''16\! r16 d''16->\glissando\< dih''16\glissando disih''16\glissando eih''16\glissando f''16\glissando fih''16\glissando fis''16\! | % m.17
  r4 fis''16->\glissando\> fih''16\glissando eih''16\glissando f''16\glissando disih''16\glissando dih''16\glissando d''16\! r16 d''16->\glissando\< eih''16\glissando fis''16\glissando fih''16\glissando | % m.18
  eih''16\glissando d''16\! r8. d''16->\glissando\> dis''16\glissando disih''16\glissando f''16\glissando fih''16\glissando fis''16\! r16 fis''16->\glissando\< eih''16\glissando disih''16\glissando d''16\! | % m.19
  <ais' cis''>8-^\f^"ord., non div." <b' dis''>16-> <b' d''>8-^ <ais' cis''>16-> <b' d''>8-^ <c'' d''>8.-^ <ais' cis''>16-> <b' dis''>16-> <c'' d''>8-^ <ais' d''>16-> | % m.20
  cis''16->\glissando\f\> disih''16\glissando f''16\glissando eih''16\glissando disih''16\glissando cis''16\! r4 r16 cis''16->\glissando\< d''16\glissando dih''16\glissando dis''16\glissando disih''16\glissando | % m.21
  e''16\glissando eih''16\! r16 eih''16->\glissando\> e''16\glissando dis''16\glissando disih''16\glissando d''16\glissando dih''16\glissando cisih''16\glissando cis''16\! r16 cis''16->\glissando\< disih''16\glissando eih''16\glissando e''16\glissando | % m.22
  dih''16\glissando cis''16\! r16 cis''16->\glissando\> d''16\glissando cisih''16\glissando dis''16\glissando dih''16\glissando disih''16\glissando e''16\! r4 e''16->\glissando\< disih''16\glissando | % m.23
  dih''16\glissando dis''16\glissando cisih''16\glissando d''16\glissando cis''16\! r16 cis''16->\glissando\> dis''16\glissando e''16\glissando disih''16\glissando dis''16\glissando cis''16\! r8. cis''16->\glissando\< | % m.24
  d''16\glissando dih''16\glissando dis''16\glissando disih''16\glissando e''16\! r16 e''16->\glissando\> disih''16\glissando dis''16\glissando dih''16\glissando dis''16\glissando d''16\glissando cisih''16\glissando cis''16\! r8 | % m.25
  r16 c''16->\glissando\< d''16\glissando dis''16\glissando dih''16\glissando d''16\glissando c''16\! r8 c''16->\glissando\> cis''16\glissando cisih''16\glissando d''16\glissando dih''16\glissando dis''16\glissando disih''16\! | % m.26
  r8 disih''16->\glissando\< dis''16\glissando cisih''16\glissando d''16\glissando cih''16\glissando c''16\! r16 c''16->\glissando\> dih''16\glissando disih''16\glissando dis''16\glissando cisih''16\glissando c''16\! r16 | % m.27
  <a' cis''>8.-^\ff^"ord., non div." <a' cis''>8-^ <gis' b'>16-> <a' cis''>8-^ <ais' c''>16-> <gis' c''>8-^ <a' cis''>8.-^ <a' cis''>16-> <gis' b'>16-> | % m.28
  r8 c''16->\glissando\f\<^"molto sul pont., feroce" cis''16\glissando cisih''16\glissando d''16\glissando dih''16\glissando e''16\glissando eih''16\! r8 eih''16->\glissando\> e''16\glissando dih''16\glissando d''16\glissando cih''16\glissando | % m.29
  c''16\! r16 c''16->\glissando\< dih''16\glissando eih''16\glissando e''16\glissando dih''16\glissando c''16\! r4 r16 c''16->\glissando\> cis''16\glissando cisih''16\glissando | % m.30
  d''16\glissando dih''16\glissando e''16\glissando eih''16\! r16 disih''16->\glissando\< dis''16\glissando d''16\glissando dih''16\glissando cih''16\glissando cis''16\glissando bih'16\glissando b'16\! r8. | % m.31
  b'16->\glissando\f\>^"crushed bow" cisih''16\glissando disih''16\glissando dis''16\glissando cisih''16\glissando b'16\! r16 b'16->\glissando\< c''16\glissando cih''16\glissando cis''16\glissando cisih''16\glissando dis''16\glissando disih''16\! r8 | % m.32
  r8 disih''16->\glissando\> dis''16\glissando cisih''16\glissando cis''16\glissando c''16\glissando cih''16\glissando b'16\! r16 b'16->\glissando\< cisih''16\glissando disih''16\glissando dis''16\glissando cisih''16\glissando b'16\! | % m.33
  <gis' c''>8-^\fff^"ord., non div." <a' b'>16-> <g' b'>8.-^ <gis' c''>8-^ <gis' c''>16-> <g' ais'>8-^ <gis' c''>16-> <gis' b'>8-^ <g' ais'>8-^ | % m.34
  r4 b'16->\glissando\ff\> bih'16\glissando cih''16\glissando cisih''16\glissando d''16\glissando dih''16\glissando dis''16\! r4 dih''16->\glissando\< | % m.35
  d''16\glissando cisih''16\glissando cis''16\glissando c''16\glissando cih''16\glissando b'16\! r16 ais'16->\glissando\> cih''16\glissando cisih''16\glissando cis''16\glissando bih'16\glissando ais'16\! r8. | % m.36
  ais'16->\glissando\< aisih'16\glissando b'16\glissando cih''16\glissando cis''16\glissando cisih''16\! r16 cisih''16->\glissando\> cis''16\glissando c''16\glissando cih''16\glissando b'16\glissando bih'16\glissando aisih'16\glissando ais'16\! r16 | % m.37
  r8 ais'16->\glissando\< cih''16\glissando d''16\glissando cisih''16\glissando cih''16\glissando ais'16\! r8 ais'16->\glissando\> b'16\glissando bih'16\glissando cis''16\glissando cisih''16\glissando d''16\! | % m.38
  <g' ais'>16-^\fff^"ord., non div." <gis' ais'>16-> <fis' a'>8-^ <g' b'>16-> <g' ais'>8.-^ <fis' a'>8-^ <g' ais'>16-> <gis' ais'>8-^ <fis' a'>16-> <g' b'>8-^ | % m.39
  <g' ais'>8.-^ <fis' a'>16-> <g' ais'>16-> <g' b'>8-^ <fis' a'>16-> <g' b'>8.-^ <gis' ais'>8-^ <fis' ais'>16-> <g' b'>8-^ | % m.40
  r16 d''16->\glissando\ff\< cisih''16\glissando c''16\glissando cih''16\glissando b'16\glissando bih'16\glissando aih'16\glissando a'16\! r16 a'16->\glissando\> cih''16\glissando d''16\glissando cisih''16\glissando bih'16\glissando a'16\! | % m.41
  r16 a'16->\glissando\< ais'16\glissando aisih'16\glissando c''16\glissando cih''16\glissando cis''16\glissando d''16\! r4 dih''16->\glissando\> d''16\glissando cih''16\glissando c''16\glissando | % m.42
  b'16\glissando aisih'16\glissando a'16\! r16 a'16->\glissando\< c''16\glissando d''16\glissando dih''16\glissando c''16\glissando a'16\! r8. a'16->\glissando\> c''16\glissando dih''16\! | % m.43
  <f' gis'>16-^\ff^"ord., non div." <fis' ais'>8-^ <f' b'>8.-^ <g' a'>16-> <f' a'>16-> <fis' ais'>8-^ <fis' ais'>16-> <f' gis'>8.-^ <fis' ais'>8-^ | % m.44
  r8. d''16->\glissando\ff\<^"molto sul pont., feroce" cisih''16\glissando c''16\glissando cih''16\glissando b'16\glissando bih'16\glissando aih'16\glissando a'16\! r16 a'16->\glissando\> cis''16\glissando d''16\glissando cis''16\glissando | % m.45
  a'16\! r16 gis'16->\glissando\< aih'16\glissando ais'16\glissando bih'16\glissando c''16\glissando cis''16\! r16 cih''16->\glissando\> bih'16\glissando a'16\glissando gis'16\! r16 gis'16->\glissando\< aisih'16\glissando | % m.46
  cih''16\glissando c''16\glissando aisih'16\glissando gis'16\! r8. gis'16->\glissando\> a'16\glissando ais'16\glissando bih'16\glissando cih''16\! r16 cih''16->\glissando\< ais'16\glissando gis'16\! | % m.47
  <fis' gis'>16-^\fff^"ord., non div." <e' gis'>8-^ <f' gis'>16-> <fis' gis'>8-^ <e' g'>8.-^ <f' a'>16-> <f' gis'>16-> <e' g'>8-^ <f' gis'>16-> <fis' gis'>8-^ | % m.48
  c''16->\glissando\ff\> dih''16\glissando eih''16\glissando e''16\glissando dih''16\glissando c''16\! r16 c''16->\glissando\< d''16\glissando dih''16\glissando eih''16\! r16 eih''16->\glissando\> e''16\glissando dis''16\glissando disih''16\glissando | % m.49
  cisih''16\glissando d''16\glissando cih''16\glissando c''16\! r16 c''16->\glissando\< dis''16\glissando eih''16\glissando dis''16\glissando c''16\! r16 c''16->\glissando\> cis''16\glissando d''16\glissando disih''16\glissando eih''16\! | % m.50
  <dis' fis'>8-^\fff^"ord., non div." <e' gis'>16-> <e' g'>8-^ <dis' fis'>16-> <e' g'>8-^ <f' g'>8.-^ <dis' fis'>16-> <e' gis'>16-> <e' g'>8-^ <dis' g'>16-> | % m.51
  r8 e''16->\glissando\fff\< disih''16\glissando d''16\glissando dih''16\glissando cis''16\glissando cisih''16\glissando bih'16\glissando b'16\! r16 b'16->\glissando\> dis''16\glissando eih''16\glissando dis''16\glissando b'16\! | % m.52
  r16 b'16->\glissando\< cih''16\glissando cis''16\glissando dih''16\glissando dis''16\glissando eih''16\! r16 eih''16->\glissando\> dih''16\glissando cis''16\glissando b'16\! r16 b'16->\glissando\< f''16\glissando b'16\! | % m.53
  <a' cis''>8-^\fff^"ord., non div." <gis' b'>8-^ <ais' c''>16-> <gis' d''>8-^ <a' cis''>16-> <gis' c''>8-^ <ais' c''>8-^ <gis' b'>16-> <a' cis''>16-> <gis' d''>8-^ | % m.54
  r4 b'16->\glissando\fff\>^"molto sul pont., feroce" c''16\glissando cis''16\glissando dis''16\glissando e''16\glissando f''16\! r16 f''16->\glissando\< disih''16\glissando cih''16\glissando b'16\! r16 | % m.55
  ais'16->\glissando\> d''16\glissando disih''16\glissando e''16\glissando cis''16\glissando ais'16\! r8. ais'16->\glissando\< c''16\glissando cih''16\glissando dis''16\glissando e''16\! r16 r16 | % m.56
  <a' b'>16-^\fff^"ord., non div." <g' b'>8.-^ <gis' c''>8-^ <g' ais'>16-^ <a' b'>8-^ <g' cis''>16-^ <gis' b'>8-^ <g' cis''>8.-^ <gis' d''>16-^ | % m.57
  <g' ais'>16-^ <gis' c''>8-^ <g' cis''>16-^ <gis' b'>8-^ <g' ais'>8-^ <gis' d''>16-^ <g' cis''>8-^ <gis' c''>16-^ <g' ais'>8-^ <gis' b'>8-^ | % m.58
  r16 e''16->\glissando\fff\> dis''16\glissando dih''16\glissando d''16\glissando c''16\glissando bih'16\glissando b'16\glissando ais'16\! r16 ais'16->\glissando\< d''16\glissando disih''16\glissando e''16\glissando cis''16\glissando ais'16\! | % m.59
  <g' cis''>16-^\fff^"ord., non div." <gis' d''>16-^ <g' ais'>8-^ <gis' c''>16-^ <g' cis''>8.-^ <a' b'>8-^ <g' b'>16-^ <gis' c''>16-^ r4 \bar "||" | % m.60
  }
    \new Staff \with {
    instrumentName = "Violoncello"
    shortInstrumentName = "Vc."
    midiInstrument = "cello"
  } {
  \clef bass
  \time 4/4
  r8 dis,16->\glissando\mf\<^"molto sul pont., feroce" e,16\glissando eih,16\glissando f,16\glissando e,16\glissando dis,16\! r4. r16 dis,16->\glissando\> | % m.1
  disih,16\glissando e,16\glissando eih,16\glissando f,16\glissando eih,16\glissando f,16\! r8. fih,16->\glissando\< f,16\glissando fih,16\glissando f,16\glissando disih,16\glissando e,16\glissando disih,16\glissando | % m.2
  dis,16\! r8. dis,16->\glissando\> f,16\glissando fih,16\glissando f,16\glissando e,16\glissando dis,16\! r8 dis,16->\glissando\< e,16\glissando eih,16\glissando e,16\glissando | % m.3
  eih,16\glissando f,16\glissando fih,16\! r4. fis,16->\glissando\> fih,16\glissando f,16\glissando eih,16\glissando f,16\glissando e,16\glissando disih,16\glissando | % m.4
  dis,16\! r8 dis,16->\glissando\< f,16\glissando fis,16\glissando fih,16\glissando f,16\glissando dis,16\! r4 r16 dis,16->\glissando\> e,16\glissando | % m.5
  eih,16\glissando f,16\glissando fih,16\glissando fis,16\glissando fisih,16\! r16 fih,16->\glissando\< f,16\glissando e,16\glissando eih,16\glissando dis,16\glissando disih,16\glissando dih,16\glissando d,16\! r8 | % m.6
  r8. d,16->\glissando\> eih,16\glissando fih,16\glissando f,16\glissando disih,16\glissando d,16\! r4 d,16->\glissando\< dis,16\glissando disih,16\glissando | % m.7
  e,16\glissando eih,16\glissando f,16\glissando fih,16\! r4 fih,16->\glissando\> f,16\glissando eih,16\glissando e,16\glissando dis,16\glissando disih,16\glissando d,16\! r16 | % m.8
  d,16->\glissando\< eih,16\glissando fih,16\glissando f,16\glissando disih,16\glissando d,16\! r4. r16 d,16->\glissando\> dis,16\glissando dih,16\glissando | % m.9
  e,16\glissando disih,16\glissando eih,16\glissando f,16\! r8. f,16->\glissando\< eih,16\glissando e,16\glissando disih,16\glissando e,16\glissando dis,16\glissando dih,16\glissando d,16\! r16 | % m.10
  <b, cis>16-^\ff <b, cis>8-^ <b, cis>16-> <b, cis>8-^ <b, cis>8.-^ <b, cis>16-> <b, cis>16-> <b, cis>8-^ <b, cis>16-> <b, cis>8-^ | % m.11
  r4 cis16->\glissando\mf\> dis16\glissando disih16\glissando dis16\glissando d16\glissando cis16\! r4 r16 cis16->\glissando\< | % m.12
  d16\glissando dih16\glissando d16\glissando dih16\glissando dis16\glissando disih16\! r16 disih16->\glissando\> dis16\glissando disih16\glissando dis16\glissando cisih16\glissando d16\glissando cisih16\glissando cis16\! r16 | % m.13
  r4 cis16->\glissando\< dis16\glissando disih16\glissando dis16\glissando d16\glissando cis16\! r4 cis16->\glissando\> d16\glissando | % m.14
  cisih16\glissando dis16\glissando dih16\glissando disih16\glissando e16\! r4 e16->\glissando\< disih16\glissando dis16\glissando d16\glissando cisih16\glissando cis16\! r16 | % m.15
  c16->\glissando\f\>^"crushed bow" dih16\glissando disih16\glissando dis16\glissando cisih16\glissando c16\! r2 c16->\glissando\< cis16\glissando | % m.16
  cisih16\glissando d16\glissando dih16\glissando dis16\glissando disih16\! r8. e16->\glissando\> disih16\glissando dis16\glissando dih16\glissando cisih16\glissando cis16\glissando cih16\glissando c16\! | % m.17
  r8. c16->\glissando\< dih16\glissando e16\glissando disih16\glissando dih16\glissando c16\! r8 c16->\glissando\> cih16\glissando cisih16\glissando dih16\glissando dis16\glissando | % m.18
  disih16\glissando e16\! r4. e16->\glissando\< disih16\glissando dis16\glissando dih16\glissando cisih16\glissando cis16\glissando cih16\glissando c16\! | % m.19
  <ais, d>8-^\f <ais, c>16-> <b, dis>8-^ <ais, d>16-> <b, dis>8-^ <b, d>8.-^ <ais, d>16-> <b, d>16-> <b, d>8-^ <ais, cis>16-> | % m.20
  r16 b,16->\glissando\f\> cisih16\glissando dis16\glissando dih16\glissando cisih16\glissando b,16\! r4. r16 b,16->\glissando\< c16\glissando | % m.21
  cih16\glissando cis16\glissando cisih16\glissando d16\glissando dih16\! r8. dih16->\glissando\> d16\glissando cis16\glissando cisih16\glissando c16\glissando cih16\glissando bih,16\glissando b,16\! | % m.22
  r8. b,16->\glissando\< cis16\glissando d16\glissando cisih16\glissando cis16\glissando b,16\! r8 b,16->\glissando\> c16\glissando bih,16\glissando cis16\glissando cih16\glissando | % m.23
  cisih16\glissando d16\! r4. d16->\glissando\< cisih16\glissando cis16\glissando cih16\glissando cis16\glissando c16\glissando bih,16\glissando b,16\! | % m.24
  r8 b,16->\glissando\> cis16\glissando d16\glissando cisih16\glissando cis16\glissando b,16\! r4 r16 b,16->\glissando\< c16\glissando bih,16\glissando | % m.25
  cis16\glissando cih16\glissando cisih16\glissando d16\! r16 cis16->\glissando\> cih16\glissando c16\glissando bih,16\glissando c16\glissando b,16\glissando aisih,16\glissando ais,16\! r8. | % m.26
  r8 ais,16->\glissando\< cih16\glissando cisih16\glissando cis16\glissando bih,16\glissando ais,16\! r4 ais,16->\glissando\> bih,16\glissando cih16\glissando d16\! | % m.27
  <gis, ais,>8.-^\ff <a, c>8-^ <gis, c>16-> <a, c>8-^ <a, c>16-> <gis, b,>8-^ <gis, ais,>8.-^ <a, c>16-> <gis, c>16-> | % m.28
  r8. dih16->\glissando\f\<^"molto sul pont., feroce" d16\glissando cis16\glissando cisih16\glissando bih,16\glissando c16\glissando aisih,16\glissando ais,16\! r8. ais,16->\glissando\> cih16\glissando | % m.29
  dih16\glissando d16\glissando cih16\glissando ais,16\! r8 ais,16->\glissando\< b,16\glissando bih,16\glissando c16\glissando cih16\glissando d16\glissando dih16\! r8. | % m.30
  r8. cisih16->\glissando\> cis16\glissando c16\glissando cih16\glissando aisih,16\glissando b,16\glissando aih,16\glissando a,16\! r4 r16 | % m.31
  a,16->\glissando\f\<^"crushed bow" bih,16\glissando cisih16\glissando cis16\glissando bih,16\glissando a,16\! r4 r16 a,16->\glissando\> ais,16\glissando aisih,16\glissando b,16\glissando bih,16\glissando | % m.32
  cis16\glissando cisih16\! r16 cisih16->\glissando\< cis16\glissando c16\glissando cih16\glissando aisih,16\glissando b,16\glissando aih,16\glissando a,16\! r4 r16 | % m.33
  <gis, b,>8-^\fff <gis, b,>16-> <g, ais,>8.-^ <g, a,>8-^ <gis, b,>16-> <g, b,>8-^ <g, a,>16-> <gis, c>8-^ <g, b,>8-^ | % m.34
  a,16->\glissando\ff\> bih,16\glissando cis16\glissando cih16\glissando bih,16\glissando a,16\! r4. r16 a,16->\glissando\< ais,16\glissando aisih,16\glissando | % m.35
  b,16\glissando bih,16\glissando c16\glissando cih16\! r8. bih,16->\glissando\> b,16\glissando ais,16\glissando aisih,16\glissando a,16\glissando aih,16\glissando gisih,16\glissando gis,16\! r16 | % m.36
  r8 gis,16->\glissando\< aisih,16\glissando bih,16\glissando b,16\glissando aih,16\glissando gis,16\! r8 gis,16->\glissando\> a,16\glissando aih,16\glissando ais,16\glissando aisih,16\glissando b,16\glissando | % m.37
  bih,16\! r4. c16->\glissando\< bih,16\glissando b,16\glissando aisih,16\glissando aih,16\glissando a,16\glissando gisih,16\glissando gis,16\! r16 | % m.38
  <g, b,>16-^\fff <g, ais,>16-> <fis, ais,>8-^ <fis, gis,>16-> <g, b,>8.-^ <fis, ais,>8-^ <g, b,>16-> <g, ais,>8-^ <fis, ais,>16-> <fis, gis,>8-^ | % m.39
  <g, b,>8.-^ <fis, ais,>16-> <g, b,>16-> <g, ais,>8-^ <fis, ais,>16-> <g, ais,>8.-^ <g, ais,>8-^ <fis, a,>16-> <fis, gis,>8-^ | % m.40
  r8 g,16->\glissando\ff\> aisih,16\glissando c16\glissando bih,16\glissando aih,16\glissando g,16\! r4 r16 g,16->\glissando\< gis,16\glissando gisih,16\glissando | % m.41
  ais,16\glissando aisih,16\glissando b,16\glissando c16\! r16 cih16->\glissando\> bih,16\glissando aisih,16\glissando ais,16\glissando aih,16\glissando a,16\glissando gis,16\glissando g,16\! r8. | % m.42
  r8 g,16->\glissando\< ais,16\glissando c16\glissando cih16\glissando ais,16\glissando g,16\! r4 g,16->\glissando\> a,16\glissando aisih,16\glissando cih16\! | % m.43
  <f, a,>16-^\ff <f, b,>8-^ <fis, a,>8.-^ <fis, a,>16-> <f, gis,>16-> <f, g,>8-^ <fis, a,>16-> <f, a,>8.-^ <fis, a,>8-^ | % m.44
  r4 c16->\glissando\ff\<^"molto sul pont., feroce" bih,16\glissando ais,16\glissando aisih,16\glissando a,16\glissando aih,16\glissando gih,16\glissando g,16\! r8. g,16->\glissando\> | % m.45
  aisih,16\glissando c16\glissando bih,16\glissando aih,16\glissando g,16\! r8 fis,16->\glissando\< g,16\glissando gih,16\glissando gis,16\glissando gisih,16\glissando ais,16\glissando aisih,16\! r8 | % m.46
  aisih,16->\glissando\> aih,16\glissando gis,16\glissando g,16\glissando fis,16\! r16 fis,16->\glissando\< gisih,16\glissando aisih,16\glissando ais,16\glissando gisih,16\glissando fis,16\! r4 | % m.47
  <f, gis,>16-^\fff <e, g,>8-^ <f, a,>16-> <f, gis,>8-^ <e, gis,>8.-^ <e, fis,>16-> <f, a,>16-> <e, gis,>8-^ <f, a,>16-> <f, gis,>8-^ | % m.48
  r16 gis,16->\glissando\ff\> a,16\glissando aih,16\glissando ais,16\glissando aisih,16\glissando c16\glissando cih16\! r8 cih16->\glissando\< bih,16\glissando ais,16\glissando a,16\glissando gis,16\! r16 | % m.49
  gis,16->\glissando\> aisih,16\glissando cih16\glissando c16\glissando aisih,16\glissando gis,16\! r4 r16 gis,16->\glissando\< a,16\glissando ais,16\glissando bih,16\glissando cih16\! | % m.50
  <dis, g,>8-^\fff <dis, f,>16-> <e, gis,>8-^ <dis, g,>16-> <e, gis,>8-^ <e, g,>8.-^ <dis, g,>16-> <dis, f,>16-> <e, gis,>8-^ <dis, fis,>16-> | % m.51
  r8. c16->\glissando\fff\> bih,16\glissando ais,16\glissando aisih,16\glissando a,16\glissando aih,16\glissando gih,16\glissando g,16\! r8. g,16->\glissando\< ais,16\glissando | % m.52
  c16\glissando cih16\glissando ais,16\glissando g,16\! r8 g,16->\glissando\> gisih,16\glissando a,16\glissando ais,16\glissando aisih,16\glissando c16\glissando cih16\! r8 r16 | % m.53
  <dis, a,>8-^\fff <e, gis,>8-^ <e, g,>16-> <dis, fis,>8-^ <dis, a,>16-> <e, ais,>8-^ <e, g,>8-^ <dis, g,>16-> <dis, a,>16-> <e, g,>8-^ | % m.54
  cis16->\glissando\fff\<^"molto sul pont., feroce" c16\glissando bih,16\glissando b,16\glissando a,16\glissando gisih,16\glissando gis,16\glissando g,16\! r16 g,16->\glissando\> b,16\glissando cis16\glissando b,16\glissando g,16\! r16 g,16->\glissando\< | % m.55
  gisih,16\glissando a,16\glissando aisih,16\glissando b,16\glissando cih16\glissando cis16\! r4 c16->\glissando\> b,16\glissando aih,16\glissando gisih,16\glissando g,16\glissando fis,16\! | % m.56
  <dis, fis,>16-^\fff <d, gis,>8.-^ <d, gis,>8-^ <dis, g,>16-^ <dis, fis,>8-^ <d, f,>16-^ <d, fis,>8-^ <d, e,>8.-^ <dis, fis,>16-^ | % m.57
  <d, fis,>16-^ <d, gis,>8-^ <d, e,>16-^ <dis, g,>8-^ <d, fis,>8-^ <d, f,>16-^ <d, e,>8-^ <dis, a,>16-^ <d, fis,>8-^ <d, fis,>8-^ | % m.58
  r8 fis,16->\glissando\fff\< ais,16\glissando bih,16\glissando c16\glissando a,16\glissando fis,16\! r4 r16 fis,16->\glissando\> aih,16\glissando c16\! | % m.59
  <d, e,>16-^\fff <dis, fis,>16-^ <d, fis,>8-^ <d, gis,>16-^ <dis, fis,>8.-^ <dis, fis,>8-^ <d, gis,>16-^ <d, gis,>16-^ r4 \bar "||" | % m.60
  }
  >>
  \new PianoStaff \with {
    instrumentName = "Piano"
    shortInstrumentName = "Pno."
    midiInstrument = "acoustic grand"
  } <<
    \new Staff {
      \clef treble
      \time 4/4
      a'''16-.\mf gis'''16-. g'''16-. r4 ais'''16-. a'''16-. gis'''16-. r8 b'''16-. ais'''16-. a'''16-. r16 | % m.1
      r8 a'''16-. gis'''16-. g'''16-. r8 ais'''16-. a'''16-. gis'''16-. r4 b'''16-. ais'''16-. | % m.2
      a'''16-. r8 a'''16-. gis'''16-. g'''16-. r8. ais'''16-. a'''16-. gis'''16-. r8 b'''16-. ais'''16-. | % m.3
      a'''16-. r4 a'''16-. gis'''16-. g'''16-. fis'''16-. r16 ais'''16-. a'''16-. gis'''16-. g'''16-. r8 | % m.4
      b'''16-. ais'''16-. a'''16-. gis'''16-. r16 a'''16-. gis'''16-. g'''16-. fis'''16-. f'''16-. r8 ais'''16-. a'''16-. g'''16-. fis'''16-. | % m.5
      r16 ais'''16-. a'''16-. gis'''16-. g'''16-. fis'''16-. r16 gis'''16-. g'''16-. f'''16-. e'''16-. r16 a'''16-. gis'''16-. g'''16-. fis'''16-. | % m.6
      f'''16-. r8 ais'''16-. a'''16-. g'''16-. fis'''16-. r16 gis'''16-. g'''16-. fis'''16-. f'''16-. e'''16-. r16 a'''16-. gis'''16-. | % m.7
      fis'''16-. f'''16-. r16 ais'''16-. a'''16-. gis'''16-. g'''16-. fis'''16-. r8 gis'''16-. g'''16-. f'''16-. e'''16-. r16 a'''16-. | % m.8
      gis'''16-. g'''16-. fis'''16-. f'''16-. r16 ais'''16-. a'''16-. gis'''16-. g'''16-. r16 gis'''16-. g'''16-. fis'''16-. f'''16-. r8 | % m.9
      r16 a'''16-. gis'''16-. g'''16-. fis'''16-. r16 ais'''16-. a'''16-. gis'''16-. g'''16-. r8 gis'''16-. g'''16-. fis'''16-. f'''16-. | % m.10
      <b'' c''' cis'''>16-^\ff^"ecstatico, brillante" <b'' cis'''>8-^ <b'' c''' cis'''>16-> <b'' cis'''>8-^ <b'' c''' cis'''>8.-^ <b'' cis'''>16-> <b'' c''' cis'''>16-> <b'' cis'''>8-^ <b'' c''' cis'''>16-> <b'' cis'''>8-^ | % m.11
      r8 gis''''16-.\mf g''''16-. fis''''16-. r8. a''''16-. gis''''16-. g''''16-. r8 g''''16-. fis''''16-. f''''16-. | % m.12
      r4 gis''''16-. g''''16-. fis''''16-. r8 a''''16-. gis''''16-. g''''16-. r8. g''''16-. | % m.13
      fis''''16-. f''''16-. r8 gis''''16-. g''''16-. fis''''16-. r4 a''''16-. gis''''16-. g''''16-. fis''''16-. r16 | % m.14
      g''''16-. fis''''16-. f''''16-. e''''16-. r8 gis''''16-. g''''16-. fis''''16-. f''''16-. r16 a''''16-. gis''''16-. g''''16-. fis''''16-. r16 | % m.15
      fis''''16-.\f^"secco, align" f''''16-. e''''16-. dis''''16-. d''''16-. r8 g''''16-. fis''''16-. f''''16-. e''''16-. dis''''16-. r16 gis''''16-. g''''16-. f''''16-. | % m.16
      e''''16-. r16 fis''''16-. f''''16-. e''''16-. dis''''16-. d''''16-. r8 g''''16-. fis''''16-. e''''16-. dis''''16-. r16 gis''''16-. g''''16-. | % m.17
      fis''''16-. f''''16-. e''''16-. r16 fis''''16-. f''''16-. dis''''16-. d''''16-. r16 g''''16-. fis''''16-. f''''16-. e''''16-. dis''''16-. r8 | % m.18
      gis''''16-. g''''16-. f''''16-. e''''16-. r16 fis''''16-. f''''16-. e''''16-. dis''''16-. d''''16-. r16 g''''16-. fis''''16-. f''''16-. e''''16-. dis''''16-. | % m.19
      <ais'' b'' cis''' d'''>8-^\f^"ecstatico, brillante" <b'' cis''' d''' dis'''>16-> <ais'' b'' d'''>8-^ <b'' cis''' dis'''>16-> <ais'' b'' cis''' d'''>8-^ <b'' cis''' d''' dis'''>8.-^ <ais'' b'' d'''>16-> <b'' c''' dis'''>16-> <ais'' c''' d'''>8-^ <b'' d''' dis'''>16-> | % m.20
      r4 g''''16-.\f fis''''16-. f''''16-. e''''16-. dis''''16-. r8 f''''16-. e''''16-. d''''16-. cis''''16-. r16 | % m.21
      fis''''16-. f''''16-. e''''16-. dis''''16-. d''''16-. r16 g''''16-. fis''''16-. e''''16-. dis''''16-. r16 f''''16-. e''''16-. dis''''16-. d''''16-. cis''''16-. | % m.22
      r8 fis''''16-. f''''16-. e''''16-. dis''''16-. r16 g''''16-. fis''''16-. f''''16-. e''''16-. r8 f''''16-. e''''16-. dis''''16-. | % m.23
      d''''16-. r16 fis''''16-. f''''16-. e''''16-. dis''''16-. r8. g''''16-. fis''''16-. f''''16-. e''''16-. r16 f''''16-. e''''16-. | % m.24
      dis''''16-. d''''16-. r8 fis''''16-. f''''16-. e''''16-. dis''''16-. r16 g''''16-. fis''''16-. f''''16-. e''''16-. r8. | % m.25
      e''''16-. dis''''16-. d''''16-. cis''''16-. r16 f''''16-. e''''16-. dis''''16-. d''''16-. r8 fis''''16-. f''''16-. dis''''16-. d''''16-. r16 | % m.26
      e''''16-. dis''''16-. d''''16-. cis''''16-. c''''16-. r8 f''''16-. e''''16-. d''''16-. cis''''16-. r16 fis''''16-. f''''16-. dis''''16-. d''''16-. | % m.27
      <gis'' ais'' b'' c'''>8.-^\ff^"ecstatico, brillante" <a'' ais'' c''' cis'''>8-^ <gis'' b'' c'''>16-> <a'' ais'' cis'''>8-^ <gis'' ais'' b'' c'''>16-> <a'' ais'' c''' cis'''>8-^ <gis'' ais'' c'''>8.-^ <a'' ais'' c''' cis'''>16-> <gis'' ais'' b'' c'''>16-> | % m.28
      r16 e''''16-.\f dis''''16-. d''''16-. cis''''16-. c''''16-. r16 f''''16-. e''''16-. d''''16-. cis''''16-. r16 fis''''16-. f''''16-. e''''16-. dis''''16-. | % m.29
      d''''16-. r8 e''''16-. dis''''16-. cis''''16-. c''''16-. r16 f''''16-. e''''16-. dis''''16-. d''''16-. cis''''16-. r16 fis''''16-. f''''16-. | % m.30
      dis''''16-. d''''16-. r16 dis''''16-. d''''16-. cis''''16-. c''''16-. b'''16-. r8 e''''16-. dis''''16-. d''''16-. cis''''16-. c''''16-. r16 | % m.31
      f''''16-.\f^"secco, align" e''''16-. dis''''16-. d''''16-. cis''''16-. r16 dis''''16-. d''''16-. c''''16-. b'''16-. r16 e''''16-. dis''''16-. d''''16-. cis''''16-. c''''16-. | % m.32
      r8 f''''16-. e''''16-. d''''16-. cis''''16-. r16 dis''''16-. d''''16-. cis''''16-. c''''16-. b'''16-. r16 e''''16-. d''''16-. c''''16-. | % m.33
      <gis'' a'' c'''>8-^\fff^"ecstatico, brillante" <g'' a'' b''>16-> <gis'' a'' b'' c'''>8.-^ <g'' a'' ais'' b''>8-^ <gis'' a'' c'''>16-> <g'' gis'' b''>8-^ <gis'' ais'' c'''>16-> <g'' ais'' b''>8-^ <gis'' ais'' b'' c'''>8-^ | % m.34
      r8. f''''16-.\ff e''''16-. dis''''16-. d''''16-. cis''''16-. r8 dis''''16-. d''''16-. c''''16-. b'''16-. r16 e''''16-. | % m.35
      dis''''16-. d''''16-. cis''''16-. c''''16-. r16 e''''16-. dis''''16-. cis''''16-. c''''16-. r16 d''''16-. cis''''16-. c''''16-. b'''16-. ais'''16-. r16 | % m.36
      r16 dis''''16-. d''''16-. c''''16-. b'''16-. r16 e''''16-. dis''''16-. d''''16-. cis''''16-. c''''16-. r16 d''''16-. cis''''16-. b'''16-. ais'''16-. | % m.37
      r16 dis''''16-. d''''16-. cis''''16-. c''''16-. b'''16-. r8 e''''16-. dis''''16-. cis''''16-. c''''16-. r16 d''''16-. c''''16-. ais'''16-. | % m.38
      <fis'' g'' a'' ais''>16-^\fff^"ecstatico, brillante" <g'' ais'' b''>16-> <fis'' g'' ais''>8-^ <g'' a'' ais'' b''>16-> <fis'' g'' a'' ais''>8.-^ <g'' a'' b''>8-^ <fis'' g'' a'' ais''>16-> <g'' a'' ais'' b''>8-^ <fis'' g'' ais''>16-> <g'' a'' b''>8-^ | % m.39
      <fis'' g'' a'' ais''>8.-^ <g'' a'' ais'' b''>16-> <fis'' g'' ais''>16-> <g'' gis'' b''>8-^ <fis'' gis'' ais''>16-> <g'' ais'' b''>8.-^ <fis'' gis'' a'' b''>8-^ <g'' gis'' ais'' c'''>16-> <fis'' a'' ais'' b''>8-^ | % m.40
      d''''16-.\ff cis''''16-. c''''16-. ais'''16-. a'''16-. r16 dis''''16-. cis''''16-. c''''16-. ais'''16-. r16 cis''''16-. c''''16-. b'''16-. ais'''16-. a'''16-. | % m.41
      gis'''16-. r16 d''''16-. c''''16-. b'''16-. a'''16-. r16 dis''''16-. cis''''16-. c''''16-. b'''16-. a'''16-. r16 cis''''16-. b'''16-. a'''16-. | % m.42
      g'''16-. r16 d''''16-. cis''''16-. c''''16-. ais'''16-. a'''16-. gis'''16-. r16 dis''''16-. cis''''16-. b'''16-. a'''16-. r16 cis''''16-. g'''16-. | % m.43
      <fis'' g'' ais'' c'''>16-^\ff^"ecstatico, brillante" <f'' g'' b''>8-^ <fis'' a'' c'''>8.-^ <f'' g'' a'' ais''>16-> <fis'' g'' a'' b''>16-> <f'' g'' gis'' a'' ais''>8-^ <fis'' g'' ais'' b''>16-> <f'' g'' a'' ais''>8.-^ <fis'' g'' a'' b''>8-^ | % m.44
      r8 d''''16-.\ff c''''16-. b'''16-. a'''16-. r16 dis''''16-. cis''''16-. c''''16-. ais'''16-. r16 cis''''16-. b'''16-. gis'''16-. r16 | % m.45
      cis''''16-. b'''16-. ais'''16-. gis'''16-. r16 d''''16-. cis''''16-. b'''16-. ais'''16-. r16 c''''16-. b'''16-. a'''16-. gis'''16-. r16 cis''''16-. | % m.46
      b'''16-. a'''16-. r16 d''''16-. cis''''16-. b'''16-. ais'''16-. r16 c''''16-. b'''16-. a'''16-. gis'''16-. r16 cis''''16-. b'''16-. a'''16-. | % m.47
      <e''' fis''' g''' gis'''>16-^\fff^"ecstatico, brillante" <f'' fis'' a''>8-^ <e''' f''' gis'''>16-> <f'' g'' a''>8-^ <e''' g''' gis'''>8.-^ <f'' g'' gis'' a''>16-> <e''' f''' g''' gis'''>16-> <f'' gis'' a''>8-^ <e''' f''' gis'''>16-> <f'' g'' gis'' a''>8-^ | % m.48
      r4 g''''16-.\ff f''''16-. dis''''16-. r16 f''''16-. e''''16-. d''''16-. cis''''16-. r16 fis''''16-. f''''16-. dis''''16-. | % m.49
      d''''16-. r16 g''''16-. fis''''16-. e''''16-. dis''''16-. r16 f''''16-. dis''''16-. cis''''16-. r16 fis''''16-. f''''16-. e''''16-. dis''''16-. d''''16-. | % m.50
      <dis''' e''' fis''' g'''>8-^\fff^"ecstatico, brillante" <e'' fis'' gis'' a''>16-> <dis''' e''' fis''' gis'''>8-^ <e'' fis'' g'' gis'' a''>16-> <dis''' e''' g''' gis'''>8-^ <e'' fis'' gis'' a''>8.-^ <dis''' e''' fis''' gis'''>16-> <e'' fis'' g'' a''>16-> <dis''' e''' g''' gis'''>8-^ <e'' f'' gis'' a''>16-> | % m.51
      r16 fis''''16-.\fff e''''16-. dis''''16-. cis''''16-. r16 e''''16-. d''''16-. c''''16-. ais'''16-. r16 f''''16-. d''''16-. b'''16-. r16 fis''''16-. | % m.52
      e''''16-. d''''16-. c''''16-. r16 e''''16-. d''''16-. c''''16-. ais'''16-. r16 f''''16-. dis''''16-. cis''''16-. b'''16-. r16 fis''''16-. c''''16-. | % m.53
      <dis''' f''' g''' a'''>8-^\fff^"ecstatico, brillante" <e'' g'' gis'' ais''>8-^ <dis''' f''' fis''' a'''>16-> <e'' f'' g'' ais''>8-^ <dis''' fis''' g''' a'''>16-> <e'' f'' gis'' ais''>8-^ <dis''' f''' a'''>8-^ <e'' g'' ais''>16-> <dis''' g''' a'''>16-> <e'' f'' g'' ais''>8-^ | % m.54
      r8. e''''16-.\fff cis''''16-. ais'''16-. r16 f''''16-. dis''''16-. cis''''16-. b'''16-. r16 fis''''16-. e''''16-. d''''16-. c''''16-. | % m.55
      r16 dis''''16-. cis''''16-. b'''16-. a'''16-. r16 e''''16-. cis''''16-. ais'''16-. r16 f''''16-. dis''''16-. cis''''16-. b'''16-. r8 | % m.56
      <d''' e''' f''' fis''' gis'''>16-^\fff^"ecstatico, brillante" <dis'' e'' g'' a''>8.-^ <d''' e''' fis''' gis'''>8-^ <dis'' e'' a''>16-^ <d''' f''' gis'''>8-^ <dis'' g'' a''>16-^ <d''' dis''' fis''' gis'''>8-^ <dis'' f'' g'' a''>8.-^ <d''' f''' fis''' gis'''>16-^ | % m.57
      <dis'' f'' fis'' a''>16-^ <d''' dis''' f''' gis'''>8-^ <dis'' fis'' g'' a''>16-^ <d''' dis''' fis''' gis'''>8-^ <dis'' f'' a''>8-^ <d''' f''' gis'''>16-^ <dis'' g'' a''>8-^ <d''' dis''' f''' gis'''>16-^ <dis'' f'' fis'' g'' a''>8-^ <d''' dis''' fis''' gis'''>8-^ | % m.58
      dis''''16-.\fff cis''''16-. b'''16-. a'''16-. r16 e''''16-. d''''16-. c''''16-. ais'''16-. r16 f''''16-. d''''16-. b'''16-. r16 dis''''16-. a'''16-. | % m.59
      <dis'' f'' g'' a''>16-^\fff^"estatico, tutta forza!" <d''' dis''' gis'''>16-^ <dis'' fis'' a''>8-^ <d''' fis''' gis'''>16-^ <dis'' e'' g'' a''>8.-^ <d''' e''' fis''' gis'''>8-^ <dis'' fis'' g'' a''>16-^ <d''' e''' f''' gis'''>16-^ r4 \bar "||" | % m.60
    }
    \new Staff {
      \clef bass
      \time 4/4
      r8. <cis,, cis,>16-.\ff r2. | % m.1
      r4 <cis,, d,>16-. r2 r8. | % m.2
      r8 <cis,, dis,>16-. r2. <cis,, gis,, d,>16-. | % m.3
      r2 r8 <cis,, g,, cis, dis,>16-. r4 r16 | % m.4
      r2 r8. <cis,, cis, dis,>16-. r4 | % m.5
      r2 r16 <c,, g,, d,>16-. r4. | % m.6
      r4. <c,, c,>16-. r2 r16 | % m.7
      r16 <c,, cis,>16-. r2. r8 | % m.8
      r8 <c,, d,>16-. r2. r16 | % m.9
      <c,, g,, cis,>16-. r2. <c,, fis,, c, d,>16-. r8 | % m.10
      <b,, fis, c>16-.\ff <b,, f, b, cis>16-. r16 <b,, b, cis>16-. <b,, fis, cis>16-. r16 <b,, fis, c>16-. r8. <b,, f, b, cis>16-. <b,, b, cis>16-. r16 <b,, fis, cis>16-. <b,, fis, c>16-. r16 | % m.11
      <b,, b,>16-.\ff r2. <b,, c>16-. r8 | % m.12
      r2 <b,, cis>16-. r4. r16 | % m.13
      r2 r16 <b,, fis, c>16-. r4. | % m.14
      r4. r16 <b,, f, b, cis>16-. r2 | % m.15
      <ais,, ais, c>16-.\ff r2. r8 <ais,, f, c>16-. | % m.16
      R1 | % m.17
      <ais,, ais,>16-. r2. r16 <ais,, b,>16-. r16 | % m.18
      r2 r8. <ais,, c>16-. r4 | % m.19
      <ais,, f, c>16-.\ff r8 <ais,, f, b,>16-. r8 <ais,, e, ais, c>16-. r16 <ais,, ais, c>16-. r8 <ais,, f, c>16-. r16 <ais,, f, b,>16-. r8 | % m.20
      r8 <a,, b,>16-.\ff r2. r16 | % m.21
      r8. <a,, e, ais,>16-. r2. | % m.22
      r16 <a,, dis, a, b,>16-. r2. <a,, a, b,>16-. r16 | % m.23
      r2 r16 <a,, e, b,>16-. r4. | % m.24
      r2 r8 <a,, a,>16-. r4 r16 | % m.25
      r2 <gis,, a,>16-. r4. r16 | % m.26
      r4 r16 <gis,, ais,>16-. r2 r8 | % m.27
      <gis,, d, gis, ais,>16-.\ff r8 <gis,, gis, ais,>16-. r16 <gis,, dis, ais,>16-. <gis,, dis, a,>16-. r16 <gis,, d, gis, ais,>16-. <gis,, gis, ais,>16-. r16 <gis,, dis, ais,>16-. r8. <gis,, dis, a,>16-. | % m.28
      r4 <gis,, d, gis, ais,>16-.\ff r2 r8. | % m.29
      r16 <gis,, gis, ais,>16-. r2 r8 <gis,, dis, ais,>16-. r8. | % m.30
      R1 | % m.31
      <g,, g,>16-.\ff r2. r16 <g,, gis,>16-. r16 | % m.32
      r2 r8. <g,, a,>16-. r4 | % m.33
      <g,, d, a,>16-.\ff r16 <g,, d, gis,>16-. <g,, cis, g, a,>16-. r8 <g,, g, a,>16-. r8 <g,, d, a,>16-. r8 <g,, d, gis,>16-. r16 <g,, cis, g, a,>16-. r16 | % m.34
      r16 <g,, d, gis,>16-.\ff r2. r8 | % m.35
      r8 <fis,, c, fis, gis,>16-. r2. r16 | % m.36
      <fis,, fis, gis,>16-. r2. <fis,, cis, gis,>16-. r8 | % m.37
      r2 <fis,, fis,>16-. r4. r16 | % m.38
      <fis,, cis, gis,>16-.\ff r16 <fis,, cis, g,>16-. r8 <fis,, c, fis, gis,>16-. r8 <fis,, fis, gis,>16-. r16 <fis,, cis, gis,>16-. <fis,, cis, g,>16-. r16 <fis,, c, fis, gis,>16-. <fis,, fis, gis,>16-. r16 | % m.39
      <fis,, cis, gis,>16-. r8. <fis,, cis, g,>16-. <fis,, c, fis, gis,>16-. r16 <fis,, fis, gis,>16-. <fis,, cis, gis,>16-. r8 <fis,, cis, g,>16-. r8 <fis,, c, fis, gis,>16-. r16 | % m.40
      r8. <f,, g,>16-.\ff r2. | % m.41
      <f,, c, fis,>16-. r2 r8 <f,, b,, f, g,>16-. r4 | % m.42
      r2. <f,, f, g,>16-. r8. | % m.43
      <f,, f, g,>16-.\ff <f,, c, g,>16-. r16 <f,, c, fis,>16-. r8 <f,, b,, f, g,>16-. r16 <f,, f, g,>16-. r8 <f,, c, g,>16-. r8 <f,, c, fis,>16-. r16 | % m.44
      <f,, c, g,>16-.\ff r2. r8 <f,, f,>16-. | % m.45
      r2 r8. <e,, f,>16-. r4 | % m.46
      r4. <e,, fis,>16-. r2 <e,, b,, f,>16-. | % m.47
      <e,, e, fis,>16-.\ff <e,, b,, fis,>16-. r16 <e,, b,, f,>16-. <e,, ais,, e, fis,>16-. r16 <e,, e, fis,>16-. r8. <e,, b,, fis,>16-. <e,, b,, f,>16-. r16 <e,, ais,, e, fis,>16-. <e,, e, fis,>16-. r16 | % m.48
      r8 <e,, b,, fis,>16-.\fff r2 r8 <e,, b,, f,>16-. r8 | % m.49
      r4. <e,, ais,, e, fis,>16-. r2 r16 | % m.50
      <dis,, dis, f,>16-.\fff r8 <dis,, ais,, f,>16-.\fff r8 <dis,, ais,, e,>16-.\fff r16 <dis,, a,, dis, f,>16-.\fff r8 <dis,, dis, f,>16-.\fff r16 <dis,, ais,, f,>16-.\fff r8 | % m.51
      r4 <dis,, ais,, e,>16-.\fff r2 r8. | % m.52
      r8. <dis,, a,, dis, f,>16-. r2 r8. <dis,, dis, f,>16-. | % m.53
      <dis,, ais,, f,>16-.\fff r16 <dis,, ais,, e,>16-.\fff r16 <dis,, a,, dis, f,>16-.\fff <dis,, dis, f,>16-.\fff r16 <dis,, ais,, f,>16-.\fff <dis,, ais,, e,>16-.\fff r16 <dis,, a,, dis, f,>16-.\fff r8 <dis,, dis, f,>16-.\fff <dis,, ais,, f,>16-.\fff r16 | % m.54
      r16 <dis,, ais,, e,>16-.\fff r2 r8 <dis,, a,, dis, f,>16-. r8. | % m.55
      r4 r16 <d,, d, e,>16-. r2 r8 | % m.56
      <d,, a,, e,>16-.\fff <d,, a,, dis,>16-.\fff r8 <d,, gis,, d, e,>16-.\fff r16 <d,, d, e,>16-.\fff <d,, a,, e,>16-.\fff r16 <d,, a,, dis,>16-.\fff <d,, gis,, d, e,>16-.\fff r16 <d,, d, e,>16-.\fff r8 <d,, a,, e,>16-.\fff | % m.57
      <d,, a,, dis,>16-.\fff <d,, gis,, d, e,>16-.\fff r16 <d,, d, e,>16-.\fff <d,, a,, e,>16-.\fff r16 <d,, a,, dis,>16-.\fff r16 <d,, gis,, d, e,>16-.\fff <d,, d, e,>16-.\fff r16 <d,, a,, e,>16-.\fff <d,, a,, dis,>16-.\fff r16 <d,, gis,, d, e,>16-.\fff r16 | % m.58
      r8. <d,, d, e,>16-.\fff r2. | % m.59
      <d,, a,, e,>16-.\fff <d,, a,, dis,>16-.\fff <d,, gis,, d, e,>16-.\fff r16 <d,, d, e,>16-.\fff <d,, a,, e,>16-.\fff r8 <d,, a,, dis,>16-.\fff r16 <d,, gis,, d, e,>16-.\fff <d,, d, e,>16-.\fff r4 \bar "||" | % m.60
    }
  >>
  >>
  \layout {
}
  \midi { }
}
