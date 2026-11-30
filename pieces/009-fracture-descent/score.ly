\version "2.24.4"

\header {
  title = "Fracture Descent"
  subtitle = "Phasing Study for Piano Trio"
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
  \tempo "Agitato, feroce" 4 = 120
  \time 4/4
  des''16->\mf\<^"sul pont., molto marc." des''16\glissando deh''16 deh''16 deh''16\glissando d''16 d''16\glissando dih''16 dih''16 dih''16\glissando es''16 es''16\! r16 des''16->\glissando\> deh''16\glissando d''16 | % m.1
  d''16\glissando dih''16\glissando es''16\glissando dih''16\glissando d''16\glissando deh''16\glissando des''16\! r16 des''16->\< des''16\glissando deh''16 deh''16 deh''16\glissando d''16 d''16 d''16 | % m.2
  d''16\glissando dih''16 dih''16 dih''16\glissando es''16 es''16\! r16 des''16->\glissando\> deh''16\glissando d''16\glissando dih''16\glissando es''16\glissando eeh''16\glissando es''16\glissando dih''16\glissando d''16\glissando | % m.3
  deh''16\glissando des''16\! r16 des''16->\< des''16\glissando deh''16 deh''16\glissando d''16 d''16\glissando dih''16 dih''16\glissando es''16 es''16\glissando eeh''16 eeh''16\! r16 | % m.4
  des''16->\glissando\> deh''16\glissando d''16\glissando dih''16\glissando es''16\glissando eeh''16\glissando es''16\glissando d''16\glissando deh''16\glissando des''16\! r16 des''16->\< des''16\glissando deh''16 deh''16\glissando d''16 | % m.5
  d''16\glissando dih''16 dih''16\glissando es''16 es''16\glissando eeh''16 eeh''16\glissando e''16 e''16\! r16 c''16->\glissando\> cih''16\glissando des''16\glissando d''16\glissando dih''16\glissando es''16\glissando | % m.6
  dih''16\glissando d''16\glissando des''16\glissando cih''16\glissando c''16\! r16 c''16->\glissando\< cih''16 cih''16\glissando des''16\glissando deh''16 deh''16\glissando d''16 d''16\glissando dih''16\glissando es''16 | % m.7
  es''16\glissando eeh''16\! r16 c''16->\glissando\> cih''16\glissando deh''16\glissando d''16\glissando es''16\glissando eeh''16\glissando dih''16\glissando d''16\glissando des''16\glissando c''16\! r16 c''16->\glissando\< cih''16 | % m.8
  cih''16\glissando des''16 des''16\glissando deh''16 deh''16\glissando d''16 d''16\glissando dih''16 dih''16\glissando es''16 es''16\glissando eeh''16\! r16 c''16->\glissando\> des''16\glissando deh''16\glissando | % m.9
  dih''16\glissando es''16\glissando e''16\glissando es''16\glissando dih''16\glissando deh''16\glissando des''16\glissando c''16\! r16 c''16->\glissando\< cih''16 cih''16\glissando des''16\glissando deh''16\glissando d''16 d''16\glissando | % m.10
  dih''16\glissando es''16\glissando eeh''16 eeh''16\glissando e''16\! r16 b'16->\glissando\> c''16\glissando cih''16\glissando deh''16\glissando d''16\glissando es''16\glissando d''16\glissando des''16\glissando c''16\glissando b'16\! | % m.11
  r16 b'16->\glissando\< bih'16 bih'16\glissando c''16 c''16\glissando cih''16\glissando des''16 des''16\glissando deh''16\glissando d''16 d''16\glissando dih''16 dih''16\glissando es''16\! r16 | % m.12
  b'16->\glissando\> c''16\glissando cih''16\glissando deh''16\glissando d''16\glissando es''16\glissando d''16\glissando deh''16\glissando cih''16\glissando c''16\glissando b'16\! r16 b'16->\glissando\f\< bih'16 bih'16\glissando c''16\glissando | % m.13
  cih''16\glissando des''16 des''16\glissando deh''16\glissando d''16\glissando dih''16 dih''16\glissando es''16\! r16 b'16->\glissando\> c''16\glissando cih''16\glissando deh''16\glissando d''16\glissando es''16\glissando d''16\glissando | % m.14
  des''16\glissando c''16\glissando b'16\! r16 b'16->\glissando\< bih'16 bih'16\glissando c''16 c''16\glissando cih''16\glissando des''16 des''16\glissando deh''16\glissando d''16 d''16\glissando dih''16 | % m.15
  dih''16\glissando es''16\! r16 bes'16->\glissando\> b'16\glissando bih'16\glissando cih''16\glissando des''16\glissando d''16\glissando des''16\glissando cih''16\glissando bih'16\glissando b'16\glissando bes'16\! r16 bes'16->\glissando\< | % m.16
  beh'16 beh'16\glissando b'16\glissando bih'16 bih'16\glissando c''16 c''16\glissando cih''16\glissando des''16 des''16\glissando deh''16\! r16 bes'16->\glissando\> beh'16\glissando bih'16\glissando c''16\glissando | % m.17
  des''16\glissando deh''16\glissando cih''16\glissando c''16\glissando b'16\glissando bes'16\! r16 bes'16->\glissando\< beh'16 beh'16\glissando b'16 b'16\glissando bih'16 bih'16\glissando c''16 c''16\glissando | % m.18
  cih''16 cih''16\glissando des''16 des''16\glissando deh''16\! r16 bes'16->\glissando\> b'16\glissando bih'16\glissando c''16\glissando des''16\glissando c''16\glissando bih'16\glissando b'16\glissando bes'16\! r16 | % m.19
  bes'16->\glissando\< beh'16 beh'16\glissando b'16\glissando bih'16 bih'16\glissando c''16\glissando cih''16 cih''16\glissando des''16\! r16 bes'16->\glissando\> beh'16\glissando b'16\glissando bih'16\glissando c''16\glissando | % m.20
  cih''16\glissando des''16\glissando cih''16\glissando c''16\glissando b'16\glissando beh'16\glissando bes'16\! r16 a'16->\glissando\< aih'16\glissando bes'16\glissando beh'16 beh'16\glissando b'16\glissando bih'16\glissando c''16\! | % m.21
  r16 a'16->\glissando\> bes'16\glissando beh'16\glissando b'16\glissando c''16\glissando b'16\glissando beh'16\glissando bes'16\glissando a'16\! r16 a'16->\glissando\< aih'16 aih'16\glissando bes'16\glissando beh'16 | % m.22
  beh'16\glissando b'16\glissando bih'16 bih'16\glissando c''16\! r16 a'16->\glissando\> aih'16\glissando bes'16\glissando beh'16\glissando b'16\glissando bih'16\glissando c''16\glissando bih'16\glissando b'16\glissando bes'16\glissando | % m.23
  aih'16\glissando a'16\! r16 a'16->\glissando\< aih'16\glissando bes'16\glissando beh'16 beh'16\glissando b'16\glissando bih'16\glissando c''16\! r16 a'16->\glissando\> bes'16\glissando beh'16\glissando b'16\glissando | % m.24
  c''16\glissando b'16\glissando beh'16\glissando bes'16\glissando a'16\! r16 a'16->\glissando\< aih'16 aih'16\glissando bes'16\glissando beh'16 beh'16\glissando b'16\glissando bih'16 bih'16\glissando c''16\! | % m.25
  r16 as'16->\glissando\> aeh'16\glissando a'16\glissando aih'16\glissando bes'16\glissando beh'16\glissando b'16\glissando beh'16\glissando bes'16\glissando a'16\glissando aeh'16\glissando as'16\! r16 as'16->\glissando\< aeh'16\glissando | % m.26
  a'16\glissando aih'16\glissando bes'16\glissando beh'16\glissando b'16\glissando bih'16\! r16 as'16->\glissando\> a'16\glissando bes'16\glissando beh'16\glissando bih'16\glissando beh'16\glissando bes'16\glissando a'16\glissando as'16\! | % m.27
  r16 as'16->\glissando\< aeh'16\glissando a'16 a'16\glissando aih'16\glissando bes'16\glissando beh'16 beh'16\glissando b'16\glissando bih'16\! r16 as'16->\glissando\> aeh'16\glissando aih'16\glissando bes'16\glissando | % m.28
  beh'16\glissando bih'16\glissando c''16\glissando b'16\glissando beh'16\glissando aih'16\glissando a'16\glissando as'16\! r16 as'16->\glissando\< aeh'16\glissando a'16\glissando aih'16\glissando beh'16\glissando b'16\glissando bih'16\glissando | % m.29
  c''16\! r16 as'16->\glissando\> a'16\glissando bes'16\glissando bih'16\glissando cih''16\glissando bih'16\glissando bes'16\glissando a'16\glissando as'16\! r16 as'16->\glissando\< aeh'16\glissando a'16\glissando aih'16\glissando | % m.30
  bes'16\glissando beh'16\glissando b'16\glissando bih'16\glissando c''16\glissando cih''16\! r16 g'16->\glissando\> as'16\glissando aeh'16\glissando a'16\glissando bes'16\glissando b'16\glissando bih'16\glissando beh'16\glissando aih'16\glissando | % m.31
  a'16\glissando as'16\glissando g'16\! r16 g'16->\glissando\< gih'16\glissando aeh'16\glissando a'16\glissando bes'16\glissando beh'16\glissando bih'16\glissando c''16\! r16 g'16->\glissando\> as'16\glissando aih'16\glissando | % m.32
  b'16\glissando c''16\glissando b'16\glissando aih'16\glissando as'16\glissando g'16\! r16 g'16->\glissando\< gih'16\glissando as'16\glissando aeh'16\glissando a'16\glissando bes'16\glissando beh'16\glissando b'16\glissando bih'16\glissando | % m.33
  c''16\! r16 g'16->\glissando\ff\> as'16\glissando aeh'16\glissando aih'16\glissando beh'16\glissando b'16\glissando c''16\glissando b'16\glissando bes'16\glissando a'16\glissando as'16\glissando g'16\! r16 g'16->\glissando\< | % m.34
  gih'16\glissando aeh'16\glissando a'16\glissando bes'16\glissando beh'16\glissando bih'16\glissando c''16\! r16 g'16->\glissando\> as'16\glissando aih'16\glissando b'16\glissando c''16\glissando b'16\glissando aih'16\glissando as'16\glissando | % m.35
  g'16\! r16 ges'16->\glissando\< geh'16\glissando g'16\glissando gih'16\glissando as'16\glissando a'16\glissando aih'16\glissando bes'16\glissando beh'16\glissando b'16\! r16 ges'16->\glissando\> g'16\glissando gih'16\glissando | % m.36
  aeh'16\glissando aih'16\glissando bes'16\glissando b'16\glissando bes'16\glissando a'16\glissando as'16\glissando g'16\glissando ges'16\! r16 ges'16->\glissando\< geh'16\glissando gih'16\glissando as'16\glissando a'16\glissando aih'16\glissando | % m.37
  beh'16\glissando b'16\! r16 ges'16->\glissando\> g'16\glissando aeh'16\glissando bes'16\glissando b'16\glissando bes'16\glissando aeh'16\glissando g'16\glissando ges'16\! r16 ges'16->\glissando\< geh'16\glissando g'16\glissando | % m.38
  gih'16\glissando as'16\glissando aeh'16\glissando a'16\glissando aih'16\glissando bes'16\glissando beh'16\! r16 ges'16->\glissando\> gih'16\glissando a'16\glissando beh'16\glissando a'16\glissando gih'16\glissando ges'16\! r16 | % m.39
  ges'16->\glissando\< geh'16\glissando gih'16\glissando as'16\glissando aeh'16\glissando a'16\glissando bes'16\glissando beh'16\! r16 ges'16->\glissando\> g'16\glissando as'16\glissando aeh'16\glissando aih'16\glissando beh'16\glissando aih'16\glissando | % m.40
  as'16\glissando g'16\glissando ges'16\! r16 f'16->\glissando\< fih'16\glissando geh'16\glissando g'16\glissando gih'16\glissando aeh'16\glissando a'16\! r16 f'16->\glissando\> geh'16\glissando gih'16\glissando a'16\glissando | % m.41
  g'16\glissando f'16\! r16 f'16->\glissando\< fih'16\glissando ges'16\glissando geh'16\glissando gih'16\glissando as'16\glissando aeh'16\glissando a'16\! r16 f'16->\glissando\> ges'16\glissando geh'16\glissando gih'16\glissando | % m.42
  as'16\glissando a'16\glissando as'16\glissando g'16\glissando ges'16\glissando f'16\! r16 f'16->\glissando\< fih'16\glissando geh'16\glissando g'16\glissando gih'16\glissando aeh'16\glissando a'16\! r16 f'16->\glissando\> | % m.43
  geh'16\glissando gih'16\glissando a'16\glissando g'16\glissando f'16\! r16 f'16->\glissando\< fih'16\glissando ges'16\glissando geh'16\glissando gih'16\glissando as'16\glissando aeh'16\glissando a'16\! r16 f'16->\glissando\> | % m.44
  ges'16\glissando geh'16\glissando gih'16\glissando as'16\glissando a'16\glissando as'16\glissando g'16\glissando ges'16\glissando f'16\! r16 f'16->\glissando\< fih'16\glissando geh'16\glissando g'16\glissando gih'16\glissando aeh'16\glissando | % m.45
  a'16\! r16 e'16->\glissando\> fih'16\glissando geh'16\glissando as'16\glissando ges'16\glissando e'16\! r16 e'16->\glissando\< eih'16\glissando f'16\glissando fih'16\glissando geh'16\glissando g'16\glissando gih'16\glissando | % m.46
  as'16\! r16 e'16->\glissando\> f'16\glissando fih'16\glissando geh'16\glissando g'16\glissando as'16\glissando g'16\glissando ges'16\glissando f'16\glissando e'16\! r16 e'16->\glissando\< eih'16\glissando fih'16\glissando | % m.47
  ges'16\glissando geh'16\glissando gih'16\glissando as'16\! r16 e'16->\glissando\> fih'16\glissando geh'16\glissando as'16\glissando ges'16\glissando e'16\! r16 e'16->\glissando\< eih'16\glissando f'16\glissando fih'16\glissando | % m.48
  geh'16\glissando g'16\glissando gih'16\glissando as'16\! r16 e'16->\glissando\> f'16\glissando ges'16\glissando geh'16\glissando gih'16\glissando aeh'16\glissando gih'16\glissando ges'16\glissando f'16\glissando e'16\! r16 | % m.49
  e'16->\glissando\< f'16\glissando fih'16\glissando ges'16\glissando g'16\glissando as'16\glissando aeh'16\! r16 e'16->\glissando\> fih'16\glissando g'16\glissando aeh'16\glissando ges'16\glissando e'16\! r16 e'16->\glissando\< | % m.50
  eih'16\glissando fih'16\glissando ges'16\glissando geh'16\glissando g'16\glissando as'16\glissando aeh'16\! r16 es''16->\glissando\> e''16\glissando f''16\glissando ges''16\glissando g''16\glissando as''16\glissando g''16\glissando fih''16\glissando | % m.51
  e''16\glissando es''16\! r16 es''16->\glissando\< e''16\glissando eih''16\glissando fih''16\glissando geh''16\glissando g''16\glissando as''16\! r16 es''16->\glissando\> eih''16\glissando geh''16\glissando as''16\glissando fih''16\glissando | % m.52
  es''16\! r16 es''16->\glissando\< e''16\glissando eih''16\glissando fih''16\glissando ges''16\glissando g''16\glissando gih''16\glissando aeh''16\! r16 es''16->\glissando\> e''16\glissando f''16\glissando geh''16\glissando gih''16\glissando | % m.53
  aeh''16\glissando g''16\glissando ges''16\glissando eih''16\glissando es''16\! r16 es''16->\glissando\< e''16\glissando f''16\glissando ges''16\glissando geh''16\glissando gih''16\glissando aeh''16\! r16 es''16->\glissando\> eeh''16\glissando | % m.54
  g''16\glissando a''16\glissando ges''16\glissando es''16\! r16 es''16->\glissando\< e''16\glissando eih''16\glissando fih''16\glissando geh''16\glissando gih''16\glissando as''16\glissando a''16\! r16 es''16->\glissando\> e''16\glissando | % m.55
  fih''16\glissando geh''16\glissando as''16\glissando a''16\glissando gih''16\glissando ges''16\glissando eih''16\glissando es''16\! r16 d''16->\glissando\< es''16\glissando eih''16\glissando fih''16\glissando g''16\glissando as''16\! r16 | % m.56
  d''16->\glissando\fff^"feroce" dih''16\glissando ges''16\glissando as''16\glissando ges''16\glissando e''16\glissando d''16 r16 d''16->\glissando eeh''16\glissando f''16\glissando geh''16\glissando as''16 r16 d''16->\glissando dih''16\glissando | % m.57
  ges''16\glissando as''16\glissando f''16\glissando d''16 r16 d''16->\glissando dih''16\glissando ges''16\glissando as''16 r16 d''16->\glissando dih''16\glissando ges''16\glissando as''16\glissando ges''16\glissando e''16\glissando | % m.58
  d''16 r16 d''16->\glissando eeh''16\glissando f''16\glissando geh''16\glissando as''16 r16 d''16->\glissando dih''16\glissando ges''16\glissando as''16\glissando ges''16\glissando e''16\glissando d''16 r16 | % m.59
  d''16->\glissando dih''16\glissando ges''16\glissando as''16 r2. \bar "||" | % m.60
  }
    \new Staff \with {
    instrumentName = "Violoncello"
    shortInstrumentName = "Vc."
    midiInstrument = "cello"
  } {
  \clef bass
  \time 4/4
  des16->\mf\<^"sul pont., molto marc." des16\glissando deh16 deh16 deh16 deh16\glissando d16 d16 d16 d16\glissando dih16 dih16 dih16 dih16\glissando es16 es16\! | % m.1
  r16 des16->\glissando\> deh16 deh16\glissando d16\glissando dih16 dih16\glissando es16\glissando dih16\glissando d16 d16\glissando deh16\glissando des16\! r16 des16->\< des16\glissando | % m.2
  deh16 deh16 deh16\glissando d16 d16 d16\glissando dih16 dih16 dih16\glissando es16 es16\! r16 des16->\glissando\> deh16\glissando d16\glissando dih16\glissando | % m.3
  es16\glissando eeh16\glissando es16\glissando d16\glissando deh16\glissando des16\! r16 des16->\< des16\glissando deh16 deh16 deh16\glissando d16 d16 d16\glissando dih16 | % m.4
  dih16 dih16\glissando es16 es16 es16\glissando eeh16 eeh16\! r16 des16->\glissando\> deh16\glissando d16\glissando dih16\glissando es16\glissando eeh16\glissando e16\glissando eeh16\glissando | % m.5
  es16\glissando d16\glissando deh16\glissando des16\! r16 c16->\< c16\glissando cih16\glissando des16 des16 des16\glissando deh16\glissando d16 d16 d16\glissando dih16\glissando | % m.6
  es16 es16\! r16 c16->\glissando\> cih16\glissando deh16\glissando d16\glissando es16\glissando eeh16\glissando dih16\glissando d16\glissando des16\glissando c16\! r16 c16->\< c16\glissando | % m.7
  cih16 cih16\glissando des16 des16\glissando deh16 deh16\glissando d16 d16\glissando dih16 dih16\glissando es16 es16\glissando eeh16 eeh16\! r16 c16->\glissando\> | % m.8
  cih16\glissando deh16\glissando d16\glissando dih16\glissando eeh16\glissando e16\glissando es16\glissando dih16\glissando deh16\glissando des16\glissando c16\! r16 c16->\glissando\< cih16 cih16\glissando des16\glissando | % m.9
  deh16 deh16\glissando d16\glissando dih16 dih16\glissando es16\glissando eeh16 eeh16\glissando e16\! r16 c16->\glissando\> des16\glissando deh16\glissando dih16\glissando es16\glissando e16\glissando | % m.10
  es16\glissando d16\glissando des16\glissando c16\! r16 b,16->\glissando\< bih,16 bih,16\glissando c16 c16\glissando cih16 cih16\glissando des16 des16\glissando deh16 deh16\glissando | % m.11
  d16 d16\glissando dih16 dih16\glissando es16\! r16 b,16->\glissando\> bih,16\glissando cih16\glissando des16\glissando deh16\glissando dih16\glissando es16\glissando d16\glissando deh16\glissando cih16\glissando | % m.12
  c16\glissando b,16\! r16 b,16->\glissando\< bih,16 bih,16\glissando c16\glissando cih16 cih16\glissando des16\glissando deh16 deh16\glissando d16\glissando dih16 dih16\glissando es16\! | % m.13
  r16 b,16->\glissando\f\> c16\glissando cih16\glissando deh16\glissando d16\glissando es16\glissando d16\glissando des16\glissando c16\glissando b,16\! r16 b,16->\glissando\< bih,16 bih,16\glissando c16 | % m.14
  c16\glissando cih16 cih16\glissando des16 des16\glissando deh16 deh16\glissando d16 d16\glissando dih16 dih16\glissando es16\! r16 b,16->\glissando\> bih,16\glissando cih16\glissando | % m.15
  des16\glissando deh16\glissando dih16\glissando es16\glissando d16\glissando deh16\glissando cih16\glissando c16\glissando b,16\! r16 bes,16->\glissando\< beh,16 beh,16\glissando b,16\glissando bih,16 bih,16\glissando | % m.16
  c16\glissando cih16 cih16\glissando des16\glissando deh16 deh16\glissando d16\! r16 bes,16->\glissando\> beh,16\glissando bih,16\glissando c16\glissando des16\glissando deh16\glissando cih16\glissando c16\glissando | % m.17
  b,16\glissando bes,16\! r16 bes,16->\< bes,16\glissando beh,16 beh,16\glissando b,16 b,16\glissando bih,16 bih,16\glissando c16 c16\glissando cih16 cih16\glissando des16 | % m.18
  des16\glissando deh16 deh16\! r16 bes,16->\glissando\> beh,16\glissando bih,16\glissando c16\glissando des16\glissando deh16\glissando des16\glissando c16\glissando bih,16\glissando beh,16\glissando bes,16\! r16 | % m.19
  bes,16->\glissando\< beh,16 beh,16\glissando b,16 b,16\glissando bih,16 bih,16\glissando c16 c16\glissando cih16 cih16\glissando des16\! r16 bes,16->\glissando\> beh,16\glissando b,16\glissando | % m.20
  c16\glissando cih16\glissando des16\glissando c16\glissando bih,16\glissando b,16\glissando bes,16\! r16 a,16->\< a,16\glissando aih,16 aih,16\glissando bes,16 bes,16\glissando beh,16 beh,16\glissando | % m.21
  b,16 b,16\glissando bih,16 bih,16\glissando c16 c16\! r16 a,16->\glissando\> bes,16\glissando beh,16\glissando b,16\glissando c16\glissando b,16\glissando bes,16\glissando a,16\! r16 | % m.22
  a,16->\glissando\< aih,16 aih,16\glissando bes,16 bes,16\glissando beh,16 beh,16\glissando b,16 b,16\glissando bih,16 bih,16\glissando c16\! r16 a,16->\glissando\> aih,16\glissando bes,16\glissando | % m.23
  b,16\glissando bih,16\glissando c16\glissando b,16\glissando beh,16\glissando bes,16\glissando a,16\! r16 a,16->\< a,16\glissando aih,16 aih,16\glissando bes,16 bes,16\glissando beh,16 beh,16\glissando | % m.24
  b,16 b,16\glissando bih,16 bih,16\glissando c16 c16\! r16 a,16->\glissando\> bes,16\glissando beh,16\glissando b,16\glissando c16\glissando b,16\glissando bes,16\glissando a,16\! r16 | % m.25
  as,16->\glissando\< aeh,16 aeh,16\glissando a,16 a,16\glissando aih,16 aih,16\glissando bes,16 bes,16\glissando beh,16 beh,16\glissando b,16\! r16 as,16->\glissando\> aeh,16\glissando aih,16\glissando | % m.26
  bes,16\glissando b,16\glissando bih,16\glissando beh,16\glissando bes,16\glissando a,16\glissando as,16\! r16 as,16->\glissando\< aeh,16 aeh,16\glissando a,16 a,16\glissando aih,16 aih,16\glissando bes,16 | % m.27
  bes,16\glissando beh,16 beh,16\glissando b,16 b,16\glissando bih,16\! r16 as,16->\glissando\> a,16\glissando bes,16\glissando b,16\glissando c16\glissando beh,16\glissando aih,16\glissando as,16\! r16 | % m.28
  as,16->\glissando\< aeh,16 aeh,16\glissando a,16\glissando aih,16\glissando bes,16 bes,16\glissando beh,16\glissando b,16\glissando bih,16 bih,16\glissando c16\! r16 as,16->\glissando\> a,16\glissando aih,16\glissando | % m.29
  beh,16\glissando b,16\glissando c16\glissando b,16\glissando bes,16\glissando a,16\glissando as,16\! r16 as,16->\glissando\< aeh,16 aeh,16\glissando a,16\glissando aih,16 aih,16\glissando bes,16\glissando beh,16\glissando | % m.30
  b,16 b,16\glissando bih,16\glissando c16 c16\glissando cih16\! r16 g,16->\glissando\> as,16\glissando a,16\glissando beh,16\glissando bih,16\glissando bes,16\glissando aeh,16\glissando g,16\! r16 | % m.31
  g,16->\glissando\< gih,16\glissando as,16\glissando aeh,16\glissando a,16\glissando aih,16 aih,16\glissando bes,16\glissando beh,16\glissando b,16\glissando bih,16\glissando c16\! r16 g,16->\glissando\> as,16\glissando a,16\glissando | % m.32
  bes,16\glissando b,16\glissando c16\glissando b,16\glissando aih,16\glissando as,16\glissando g,16\! r16 g,16->\glissando\ff\< gih,16\glissando as,16 as,16\glissando aeh,16\glissando a,16\glissando aih,16 aih,16\glissando | % m.33
  bes,16\glissando beh,16\glissando b,16 b,16\glissando bih,16\glissando c16\! r16 g,16->\glissando\> as,16\glissando aih,16\glissando b,16\glissando c16\glissando beh,16\glissando aeh,16\glissando g,16\! r16 | % m.34
  g,16->\glissando\< gih,16\glissando as,16\glissando aeh,16\glissando a,16\glissando aih,16 aih,16\glissando bes,16\glissando beh,16\glissando b,16\glissando bih,16\glissando c16\! r16 g,16->\glissando\> as,16\glissando a,16\glissando | % m.35
  bes,16\glissando b,16\glissando c16\glissando b,16\glissando aih,16\glissando as,16\glissando g,16\! r16 ges,16->\glissando\< geh,16\glissando g,16 g,16\glissando gih,16\glissando as,16\glissando aeh,16 aeh,16\glissando | % m.36
  a,16\glissando aih,16\glissando bes,16 bes,16\glissando beh,16\glissando b,16\! r16 ges,16->\glissando\> g,16\glissando aeh,16\glissando bes,16\glissando b,16\glissando aih,16\glissando gih,16\glissando ges,16\! r16 | % m.37
  ges,16->\glissando\< geh,16\glissando g,16\glissando gih,16\glissando as,16\glissando aeh,16 aeh,16\glissando a,16\glissando aih,16\glissando bes,16\glissando beh,16\glissando b,16\! r16 ges,16->\glissando\> g,16\glissando as,16\glissando | % m.38
  aeh,16\glissando aih,16\glissando beh,16\glissando aih,16\glissando as,16\glissando g,16\glissando ges,16\! r16 ges,16->\glissando\< g,16\glissando gih,16\glissando as,16\glissando a,16\glissando bes,16\glissando beh,16\! r16 | % m.39
  ges,16->\glissando\> g,16\glissando as,16\glissando aeh,16\glissando aih,16\glissando beh,16\glissando aih,16\glissando as,16\glissando g,16\glissando ges,16\! r16 ges,16->\glissando\< g,16\glissando gih,16\glissando as,16\glissando a,16\glissando | % m.40
  bes,16\glissando beh,16\! r16 f,16->\glissando\> fih,16\glissando g,16\glissando as,16\glissando a,16\glissando as,16\glissando g,16\glissando ges,16\glissando f,16\! r16 f,16->\glissando\< ges,16\glissando geh,16\glissando | % m.41
  gih,16\glissando as,16\glissando a,16\! r16 f,16->\glissando\> ges,16\glissando geh,16\glissando gih,16\glissando as,16\glissando a,16\glissando as,16\glissando g,16\glissando ges,16\glissando f,16\! r16 f,16->\glissando\< | % m.42
  fih,16\glissando geh,16\glissando g,16\glissando gih,16\glissando aeh,16\glissando a,16\! r16 f,16->\glissando\> fih,16\glissando g,16\glissando as,16\glissando a,16\glissando as,16\glissando g,16\glissando ges,16\glissando f,16\! | % m.43
  r16 f,16->\glissando\< ges,16\glissando geh,16\glissando gih,16\glissando as,16\glissando a,16\! r16 f,16->\glissando\> ges,16\glissando geh,16\glissando gih,16\glissando as,16\glissando a,16\glissando as,16\glissando g,16\glissando | % m.44
  ges,16\glissando f,16\! r16 f,16->\glissando\< fih,16\glissando ges,16\glissando g,16\glissando gih,16\glissando as,16\glissando aeh,16\! r16 f,16->\glissando\> fih,16\glissando g,16\glissando as,16\glissando a,16\glissando | % m.45
  as,16\glissando g,16\glissando ges,16\glissando f,16\! r16 e,16->\glissando\< f,16\glissando fih,16\glissando geh,16\glissando g,16\glissando as,16\! r16 e,16->\glissando\> f,16\glissando fih,16\glissando geh,16\glissando | % m.46
  g,16\glissando as,16\glissando g,16\glissando ges,16\glissando f,16\glissando e,16\! r16 e,16->\glissando\< eih,16\glissando fih,16\glissando ges,16\glissando geh,16\glissando gih,16\glissando as,16\! r16 e,16->\glissando\> | % m.47
  eih,16\glissando ges,16\glissando g,16\glissando as,16\glissando g,16\glissando ges,16\glissando f,16\glissando e,16\! r16 e,16->\glissando\< f,16\glissando fih,16\glissando geh,16\glissando g,16\glissando as,16\! r16 | % m.48
  e,16->\glissando\> f,16\glissando fih,16\glissando geh,16\glissando g,16\glissando as,16\glissando g,16\glissando ges,16\glissando f,16\glissando e,16\! r16 e,16->\glissando\< f,16\glissando fih,16\glissando ges,16\glissando g,16\glissando | % m.49
  as,16\glissando aeh,16\! r16 e,16->\glissando\> f,16\glissando ges,16\glissando gih,16\glissando aeh,16\glissando gih,16\glissando ges,16\glissando f,16\glissando e,16\! r16 e,16->\glissando\< f,16\glissando ges,16\glissando | % m.50
  geh,16\glissando gih,16\glissando aeh,16\! r16 es,16->\glissando\> e,16\glissando f,16\glissando ges,16\glissando g,16\glissando as,16\glissando g,16\glissando fih,16\glissando e,16\glissando es,16\! r16 es,16->\glissando\< | % m.51
  e,16\glissando eih,16\glissando fih,16\glissando geh,16\glissando g,16\glissando as,16\! r16 es,16->\glissando\> e,16\glissando fih,16\glissando g,16\glissando as,16\glissando g,16\glissando fih,16\glissando e,16\glissando es,16\! | % m.52
  r16 es,16->\glissando\< e,16\glissando f,16\glissando geh,16\glissando gih,16\glissando aeh,16\! r16 es,16->\glissando\> e,16\glissando f,16\glissando geh,16\glissando gih,16\glissando aeh,16\glissando g,16\glissando ges,16\glissando | % m.53
  eih,16\glissando es,16\! r16 es,16->\glissando\< e,16\glissando f,16\glissando ges,16\glissando geh,16\glissando gih,16\glissando aeh,16\! r16 es,16->\glissando\> eih,16\glissando ges,16\glissando g,16\glissando aeh,16\glissando | % m.54
  g,16\glissando ges,16\glissando eih,16\glissando es,16\! r16 es,16->\glissando\< e,16\glissando fih,16\glissando geh,16\glissando as,16\glissando a,16\! r16 es,16->\glissando\> e,16\glissando fih,16\glissando geh,16\glissando | % m.55
  as,16\glissando a,16\glissando gih,16\glissando ges,16\glissando eih,16\glissando es,16\! r16 d,16->\glissando\< es,16\glissando eeh,16\glissando eih,16\glissando fih,16\glissando geh,16\glissando g,16\glissando as,16\! r16 | % m.56
  d,16->\glissando\fff^"feroce" dih,16\glissando ges,16\glissando as,16\glissando ges,16\glissando e,16\glissando d,16 r16 d,16->\glissando es,16\glissando eih,16\glissando fih,16\glissando g,16\glissando as,16 r16 d,16->\glissando | % m.57
  dih,16\glissando as,16\glissando f,16\glissando d,16 r16 d,16->\glissando dih,16\glissando ges,16\glissando as,16 r16 d,16->\glissando dih,16\glissando ges,16\glissando as,16\glissando ges,16\glissando e,16\glissando | % m.58
  d,16 r16 d,16->\glissando es,16\glissando eih,16\glissando fih,16\glissando g,16\glissando as,16 r16 d,16->\glissando dih,16\glissando ges,16\glissando as,16\glissando f,16\glissando d,16 r16 | % m.59
  d,16->\glissando dih,16\glissando ges,16\glissando as,16 r2. \bar "||" | % m.60
  }
    \new PianoStaff \with {
    instrumentName = "Piano"
    shortInstrumentName = "Pno."
    midiInstrument = "acoustic grand"
  } <<
    \new Staff {
      \clef treble
      \time 4/4
      es''''16->-.\mf d''''16-. des''''16-. r2 es''''16->-. d''''16-. des''''16-. r8 | % m.1
      r4 r16 es''''16->-. d''''16-. des''''16-. r4. es''''16->-. d''''16-. | % m.2
      des''''16-. r2 es''''16->-. d''''16-. des''''16-. r4 | % m.3
      r16 es''''16->-. d''''16-. des''''16-. r2 es''''16->-. d''''16-. des''''16-. r16 | % m.4
      r4. e''''16->-. es''''16-. d''''16-. des''''16-. r4 r16 e''''16->-. | % m.5
      es''''16-. d''''16-. des''''16-. r4. r16 es''''16->-. d''''16-. des''''16-. c''''16-. r8 | % m.6
      r8 e''''16->-. es''''16-. d''''16-. des''''16-. c''''16-. r4. e''''16->-. es''''16-. d''''16-. | % m.7
      des''''16-. c''''16-. r4 r16 e''''16->-. es''''16-. d''''16-. des''''16-. c''''16-. r4 | % m.8
      e''''16->-. es''''16-. d''''16-. des''''16-. c''''16-. r4. e''''16->-. es''''16-. d''''16-. des''''16-. c''''16-. | % m.9
      r8. e''''16->-. es''''16-. d''''16-. des''''16-. c''''16-. r4. e''''16->-. es''''16-. | % m.10
      d''''16-. des''''16-. c''''16-. r4 r16 es''''16->-. d''''16-. des''''16-. c''''16-. b'''16-. r8. | % m.11
      r16 es''''16->-. d''''16-. des''''16-. c''''16-. b'''16-. r4. es''''16->-. d''''16-. des''''16-. c''''16-. | % m.12
      b'''16-. r8. es''''16->-. d''''16-. des''''16-. c''''16-. b'''16-. r4. es''''16->-.\f | % m.13
      d''''16-. des''''16-. c''''16-. b'''16-. r4 r16 es''''16->-. d''''16-. des''''16-. c''''16-. b'''16-. r8 | % m.14
      r8 es''''16->-. d''''16-. des''''16-. c''''16-. b'''16-. r4. es''''16->-. d''''16-. des''''16-. | % m.15
      c''''16-. b'''16-. r8. d''''16->-. des''''16-. c''''16-. b'''16-. bes'''16-. r4. | % m.16
      d''''16->-. des''''16-. c''''16-. b'''16-. bes'''16-. r4 r16 d''''16->-. des''''16-. c''''16-. b'''16-. bes'''16-. r16 | % m.17
      r8. d''''16->-. des''''16-. c''''16-. b'''16-. bes'''16-. r4. d''''16->-. des''''16-. | % m.18
      c''''16-. b'''16-. bes'''16-. r8. des''''16->-. c''''16-. b'''16-. bes'''16-. r4. | % m.19
      des''''16->-. c''''16-. b'''16-. bes'''16-. r4 r16 des''''16->-. c''''16-. b'''16-. bes'''16-. r8. | % m.20
      r16 c''''16->-. b'''16-. bes'''16-. a'''16-. r4. r16 c''''16->-. b'''16-. bes'''16-. a'''16-. | % m.21
      r8. c''''16->-. b'''16-. bes'''16-. a'''16-. r4 r16 c''''16->-. b'''16-. bes'''16-. a'''16-. | % m.22
      r4 r16 c''''16->-. b'''16-. bes'''16-. a'''16-. r4 c''''16->-. b'''16-. bes'''16-. | % m.23
      a'''16-. r4. r16 c''''16->-. b'''16-. bes'''16-. a'''16-. r8. c''''16->-. | % m.24
      b'''16-. bes'''16-. a'''16-. r4 r16 c''''16->-. b'''16-. bes'''16-. a'''16-. r4 | % m.25
      r16 b'''16->-. bes'''16-. a'''16-. as'''16-. r4 c''''16->-. b'''16-. bes'''16-. a'''16-. as'''16-. r8 | % m.26
      r4 c''''16->-. b'''16-. bes'''16-. a'''16-. as'''16-. r8 c''''16->-. b'''16-. bes'''16-. a'''16-. as'''16-. | % m.27
      r4 c''''16->-. b'''16-. bes'''16-. a'''16-. as'''16-. r4 c''''16->-. b'''16-. bes'''16-. | % m.28
      a'''16-. as'''16-. r8. c''''16->-. b'''16-. bes'''16-. a'''16-. as'''16-. r4. | % m.29
      c''''16->-. b'''16-. bes'''16-. a'''16-. as'''16-. r8 c''''16->-. b'''16-. bes'''16-. a'''16-. as'''16-. r4 | % m.30
      b'''16->-. bes'''16-. a'''16-. as'''16-. g'''16-. r4 b'''16->-. bes'''16-. a'''16-. as'''16-. g'''16-. r8 | % m.31
      r16 c''''16->-. b'''16-. bes'''16-. a'''16-. as'''16-. g'''16-. r4 r16 c''''16->-. b'''16-. bes'''16-. a'''16-. | % m.32
      as'''16-. g'''16-. r16 c''''16->-. b'''16-. bes'''16-. a'''16-. as'''16-. g'''16-. r8. c''''16->-.\ff b'''16-. bes'''16-. a'''16-. | % m.33
      as'''16-. g'''16-. r8. c''''16->-. b'''16-. bes'''16-. a'''16-. as'''16-. g'''16-. r8 c''''16->-. b'''16-. bes'''16-. | % m.34
      a'''16-. as'''16-. g'''16-. r4 r16 c''''16->-. b'''16-. bes'''16-. a'''16-. as'''16-. g'''16-. r16 c''''16->-. | % m.35
      b'''16-. bes'''16-. a'''16-. as'''16-. g'''16-. r8. b'''16->-. bes'''16-. a'''16-. as'''16-. g'''16-. ges'''16-. r8 | % m.36
      r16 b'''16->-. bes'''16-. a'''16-. as'''16-. g'''16-. ges'''16-. r8 b'''16->-. bes'''16-. a'''16-. as'''16-. g'''16-. ges'''16-. r16 | % m.37
      r4 b'''16->-. bes'''16-. a'''16-. as'''16-. g'''16-. ges'''16-. r16 b'''16->-. bes'''16-. a'''16-. as'''16-. g'''16-. | % m.38
      ges'''16-. r8. bes''''16->-. a''''16-. as''''16-. g''''16-. ges''''16-. r4. r16 | % m.39
      bes''''16->-. a''''16-. as''''16-. g''''16-. ges''''16-. r8 bes''''16->-. a''''16-. as''''16-. g''''16-. ges''''16-. r4 | % m.40
      a''''16->-. as''''16-. g''''16-. ges''''16-. f''''16-. r16 a''''16->-. as''''16-. g''''16-. ges''''16-. f''''16-. r8. a''''16->-. as''''16-. | % m.41
      g''''16-. ges''''16-. f''''16-. r8 a''''16->-. as''''16-. g''''16-. ges''''16-. f''''16-. r8 a''''16->-. as''''16-. g''''16-. ges''''16-. | % m.42
      f''''16-. r4 a''''16->-. as''''16-. g''''16-. ges''''16-. f''''16-. r16 a''''16->-. as''''16-. g''''16-. ges''''16-. f''''16-. | % m.43
      r8. a''''16->-. as''''16-. g''''16-. ges''''16-. f''''16-. r8 a''''16->-. as''''16-. g''''16-. ges''''16-. f''''16-. r16 | % m.44
      r16 a''''16->-. as''''16-. g''''16-. ges''''16-. f''''16-. r4 a''''16->-. as''''16-. g''''16-. ges''''16-. f''''16-. r16 | % m.45
      as''''16->-. g''''16-. ges''''16-. f''''16-. e''''16-. r8. as''''16->-. g''''16-. ges''''16-. f''''16-. e''''16-. r8 as''''16->-. | % m.46
      g''''16-. ges''''16-. f''''16-. e''''16-. r8 as''''16->-. g''''16-. ges''''16-. f''''16-. e''''16-. r4 as''''16->-. | % m.47
      g''''16-. ges''''16-. f''''16-. e''''16-. r16 as''''16->-. g''''16-. ges''''16-. f''''16-. e''''16-. r8. as''''16->-. g''''16-. ges''''16-. | % m.48
      f''''16-. e''''16-. r8 as''''16->-. g''''16-. ges''''16-. f''''16-. e''''16-. r8 as''''16->-. g''''16-. ges''''16-. f''''16-. e''''16-. | % m.49
      r4 as''''16->-. g''''16-. ges''''16-. f''''16-. e''''16-. r16 as''''16->-. g''''16-. ges''''16-. f''''16-. e''''16-. r16 | % m.50
      r8 as''''16->-. g''''16-. ges''''16-. f''''16-. e''''16-. es''''16-. r16 as''''16->-. g''''16-. ges''''16-. f''''16-. e''''16-. es''''16-. r16 | % m.51
      as''''16->-. g''''16-. ges''''16-. f''''16-. e''''16-. es''''16-. r8. as''''32->-. g''''32-. ges''''32-. f''''32-. e''''32-. es''''32-. r8. a''''16->-. | % m.52
      as''''16-. g''''16-. ges''''16-. f''''16-. e''''16-. es''''16-. r16 a''''32->-. as''''32-. g''''32-. ges''''32-. f''''32-. e''''32-. es''''32-. r8. r32 a''''32->-. as''''32-. g''''32-. ges''''32-. | % m.53
      f''''32-. e''''32-. es''''32-. r8. r32 a''''16->-. as''''16-. g''''16-. ges''''16-. f''''16-. e''''16-. es''''16-. r8 a''''32->-. as''''32-. g''''32-. ges''''32-. | % m.54
      f''''32-. e''''32-. es''''32-. r8 r32 a''''32->-. as''''32-. g''''32-. ges''''32-. f''''32-. e''''32-. es''''32-. r4 r32 a''''32->-. as''''32-. g''''32-. ges''''32-. f''''32-. e''''32-. es''''32-. r32 | % m.55
      r8. as''''32->-. g''''32-. ges''''32-. f''''32-. e''''32-. es''''32-. d''''32-. r8. r32 as''''32->-. g''''32-. ges''''32-. f''''32-. e''''32-. es''''32-. d''''32-. r8 r32 | % m.56
      as''''32->-.\fff g''''32-. ges''''32-. f''''32-. e''''32-. es''''32-. d''''32-. r8 r32 as''''32->-. g''''32-. ges''''32-. f''''32-. e''''32-. es''''32-. d''''32-. r16. as''''32->-. g''''32-. ges''''32-. f''''32-. e''''32-. es''''32-. d''''32-. r16. | % m.57
      r16 as''''32->-. g''''32-. ges''''32-. f''''32-. e''''32-. es''''32-. d''''32-. r16. as''''32->-. g''''32-. ges''''32-. f''''32-. e''''32-. es''''32-. d''''32-. r8 r32 as''''32->-. g''''32-. ges''''32-. f''''32-. e''''32-. es''''32-. d''''32-. r32 | % m.58
      r16 as''''32->-. g''''32-. ges''''32-. f''''32-. e''''32-. es''''32-. d''''32-. r8 r32 as''''32->-. g''''32-. ges''''32-. f''''32-. e''''32-. es''''32-. d''''32-. r16. as''''32->-. g''''32-. ges''''32-. f''''32-. e''''32-. es''''32-. d''''32-. r32 | % m.59
      as''''32->-. g''''32-. ges''''32-. f''''32-. e''''32-. es''''32-. d''''32-. r2. r32 \bar "||" | % m.60
    }
    \new Staff {
      \clef bass
      \time 4/4
      <des,, des,>8->-.\ff r2. r8 | % m.1
      r8. <des,, d,>16->-. r2. | % m.2
      r4 <des,, es,>16->-. r2 r8. | % m.3
      r2 r8. <des,, des, d,>8->-. r8. | % m.4
      r2 r8 <des,, des, es,>16->-. r4 r16 | % m.5
      r2. r16 <c,, c,>16->-. r8 | % m.6
      r2. r8 <c,, des,>8->-. | % m.7
      R1 | % m.8
      r4 r16 <c,, d,>16->-. r2 r8 | % m.9
      r4 <c,, c, des,>16->-. r2 r8. | % m.10
      r4. r16 <b,, b, des>8->-. r4. r16 | % m.11
      r2 <b,, b,>16->-. r4. r16 | % m.12
      r2. r8. <b,, c>16->-. | % m.13
      r2. r8 <b,, des>8->-. | % m.14
      R1 | % m.15
      r16 <bes,, bes, b,>16->-. r2. r8 | % m.16
      r8 <bes,, bes, c>16->-. r2. r16 | % m.17
      r2 r16 <bes,, bes,>8->-. r4 r16 | % m.18
      r2 <bes,, b,>16->-. r4. r16 | % m.19
      <bes,, bes, c>16->-.\fff r2. r8. | % m.20
      r16 <a,, a, bes,>8->-.\ff r2 r8. <a,, a, b,>16->-. r16 | % m.21
      R1 | % m.22
      r16 <a,, a,>16->-. r2 r8 <a,, bes,>8->-. r8 | % m.23
      r2. r16 <a,, b,>16->-. r8 | % m.24
      r2 r8 <a,, a, bes,>16->-. r4 r16 | % m.25
      r2. r16 <as,, as, bes,>8->-. r16 | % m.26
      r2 <as,, as,>16->-. r4. r16 | % m.27
      r2 r16 <as,, a,>16->-. r4. | % m.28
      r4. <as,, bes,>8->-. r2 | % m.29
      r2 r16 <as,, as, a,>16->-. r4. | % m.30
      r4 <g,, g, a,>16->-. r2 r8. | % m.31
      r4 r16 <g,, g,>8->-. r2 r16 | % m.32
      r8 <g,, as,>16->-. r2. r16 | % m.33
      r4 r16 <g,, a,>16->-. r2 r8 | % m.34
      <g,, g, as,>8->-. r2. r8 | % m.35
      r16 <ges,, ges, as,>16->-. r2. <ges,, ges,>16->-. r16 | % m.36
      R1 | % m.37
      r16 <ges,, g,>8->-. r2 r16 <ges,, as,>16->-. r8. | % m.38
      R1 | % m.39
      <ges,, ges, g,>16->-.\fff r2. <ges,, ges, as,>8->-.\ff r16 | % m.40
      r2 <f,, f,>16->-. r4. r16 | % m.41
      r16 <f,, ges,>16->-. r2 r16 <f,, g,>8->-. r8. | % m.42
      r2 <f,, f, ges,>16->-. r4. r16 | % m.43
      r8. <f,, f, g,>16->-. r2 <f,, f,>8->-. r8 | % m.44
      r4. <f,, ges,>16->-. r2 r16 | % m.45
      r8. <e,, ges,>16->-. r2 r8 <e,, e, f,>8->-. | % m.46
      r4. r16 <e,, e, ges,>16->-. r2 | % m.47
      r16 <e,, e,>16->-. r2. <e,, f,>8->-. | % m.48
      r2 r16 <e,, ges,>16->-. r4. | % m.49
      r8 <e,, e, f,>16->-. r2 r16 <e,, e, ges,>8->-. r8 | % m.50
      r2 r16 <es,, es,>16->-.\fff r4. | % m.51
      r4 <es,, e,>16->-. r2 <es,, f,>8->-. r16 | % m.52
      r4. r16 <es,, es, e,>16->-. r2 | % m.53
      r4 <es,, es, f,>16->-. r2 r8 <es,, es,>16->-.~ | % m.54
      <es,, es,>16 r4. r16 <es,, e,>16->-. r4. r16 | % m.55
      r8 <d,, e,>16->-. r2. r16 | % m.56
      <d,, d, e,>8->-. r4 r16 <d,, d, es,>16->-. r4 r16 <d,, d, e,>16->-. r8 | % m.57
      r8 <d,, d, es,>8->-. r4 <d,, d, e,>16->-. r4. <d,, d, es,>16->-. | % m.58
      r4 r16 <d,, d, e,>8->-. r8. <d,, d, es,>16->-. r4 r16 | % m.59
      <d,, d, e,>16->-. r2. r8. \bar "||" | % m.60
    }
  >>
  >>
  >>
  \layout {
}
  \midi { }
}
