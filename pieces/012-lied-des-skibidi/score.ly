\version "2.24.4"

\header {
  title = "Lied des Skibidi"
  subtitle = "Tragic Art Song in the Manner of Schubert for Medium Voice and Piano"
  instrument = "Medium Voice and Piano"
  composer = "Sebastian Adams (2026-12-01, gemini-2.5-pro)"
  copyright = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
  tagline = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
}

\score {
  <<
  \new Staff \with {
    instrumentName = "Voice"
    shortInstrumentName = "V."
    midiInstrument = "voice oohs"
  } {
    \new Voice = "vocal" {
      \clef treble
      \tempo "Andante con moto, malinconico" 4. = 52
      \time 6/8
      \key d \minor
      r2. | % m.1
      r2. | % m.2
      r2. | % m.3
      r2. | % m.4
      a'4.\p^"semplice, dolente" f'4 d'8 | % m.5
      g'4\< bes'8 a'4 g'8 | % m.6
      f'4.\mp e'4.\> | % m.7
      d'4.\p r4. | % m.8
      c''4.\mp a'4 f'8 | % m.9
      g'4\< a'8 bes'4 d''8 | % m.10
      a'4.\f\> f'4 e'8 | % m.11
      d'4.\p r4. | % m.12
      r4 d'8\pp^"sotto voce" d'8 f'8 d'8 | % m.13
      ees'4\< g'8 bes'4 g'8 | % m.14
      a'4.(\mf\> cis'4.)\! | % m.15
      r2. | % m.16
      a'8\p a'8 g'8 f'8 e'8 d'8 | % m.17
      ees'4.(\< g'4.)\! | % m.18
      f'4.(\mp\> cis'4.)\! | % m.19
      d'4.\pp r4. | % m.20
      r2. | % m.21
      r2. | % m.22
      r2. | % m.23
      r2. | % m.24
      f'4.\mp bes'4 c''8 | % m.25
      d''4 c''8 bes'4 g'8 | % m.26
      a'4(\< bes'8) c''4.\! | % m.27
      bes'4.\f r4. | % m.28
      d''4.\mf bes'4 g'8 | % m.29
      ees''4 c''8 d''4 a'8 | % m.30
      bes'4(\> g'8) a'4.\! | % m.31
      f'4.\p r4. | % m.32
      r4 d''8\f^"agitato" d''8 f''8 d''8 | % m.33
      ees''4\< c''8 bes'4 g'8 | % m.34
      d''4.(\ff\> cis''4.)\! | % m.35
      r2. | % m.36
      a'8\f a'8 g'8 f'8 e'8 d'8 | % m.37
      ees'4.\< bes'4.\f | % m.38
      a'4.(\ff\> e'4.)\! | % m.39
      r2. | % m.40
      \key d \major
      fis'4.\pp^"dolce, come un sogno" a'4 d''8 | % m.41
      d''4 b'8 cis''4 a'8 | % m.42
      b'4(\< g'8) e'4.\! | % m.43
      fis'4.\mp r4. | % m.44
      a'4.\pp fis'4 d'8 | % m.45
      g'4\< b'8 a'4 g'8 | % m.46
      fis'4(\mp d'8) e'4.\> | % m.47
      e'4.\p r4. | % m.48
      fis'4.\p a'4 d''8 | % m.49
      f''4\< d''8 bes'4 f'8 | % m.50
      g'4( bes'8) a'4.\f | % m.51
      a'4.\ff r4. | % m.52
      \key d \minor
      r4 d''8\ff^"appassionato" d''8 d''8 e''8 | % m.53
      f''4.\fff d''4 ees''8 | % m.54
      e''4.\ff\> cis''4.\f | % m.55
      r2. | % m.56
      a'8\f a'8 g'8 f'8 e'8 d'8 | % m.57
      ees'4.\mp r4. | % m.58
      r4. e'4.\p | % m.59
      d'4.\pp r4. | % m.60
      a'4.\pp^"morendo" f'4 d'8 | % m.61
      e'4. r8 a'8 f'8 | % m.62
      e'4\> g'8 f'4( e'8)\! | % m.63
      d'4.\ppp r4. | % m.64
      r4 d'8\ppp d'8 f'8 d'8 | % m.65
      ees'4. r4. | % m.66
      e'4. cis'4. | % m.67
      d'4. r4. | % m.68
      r2. | % m.69
      r2. | % m.70
      r2. | % m.71
      r2. \bar "||" | % m.72
    }
  }
  \new Lyrics \lyricsto "vocal" {
    Cold stands the por -- ce -- lain in win -- ter rain,
  A lone -- ly face a -- ri -- ses out of the
  deep, Brr, Ski -- bi -- di dop, dop, dop, yes, yes,
  Ski -- bi -- di da -- bu -- du, deep, deep, deep. The
  Ca -- me -- ra -- man weeps be -- hind his glass, The
  Spea -- ker's bro -- ken song fades in the night, Brr,
  Ski -- bi -- di dop, dop, dop, yes, yes, Ski -- bi --
  di da -- bu -- du, deep, ah, deep! Once there were
  qui -- et streets and sum -- mer light, No sing -- ing
  bowl, no war in emp -- ty halls; Yet through my
  dream the fa -- tal e -- cho calls— Brr, Ski -- bi --
  di dop, dop, dop, YES, YES! Ski -- bi -- di da --
  bu -- du, deep, so deep... The wa -- ter turns, the
  por -- ce -- lain re -- mains, Ski -- bi -- di dop, dop...
  yes... ah, yes.
  }
  \new PianoStaff \with {
    instrumentName = "Piano"
    shortInstrumentName = "Pno."
    midiInstrument = "acoustic grand"
  } <<
    \new Staff {
      \clef treble
      \time 6/8
      \key d \minor
      a8(\p^"dolente" d'8 f'8 e'8 f'8 d'8) | % m.1
      a8( d'8 f'8 a8 d'8 f'8) | % m.2
      g8( d'8 g'8 d'8 bes8 d'8) | % m.3
      a8( e'8 g'8 e'8 cis'8 e'8) | % m.4
      a8(\pp d'8 f'8 a8 d'8 f'8) | % m.5
      g8(\< bes8 d'8 bes8 g8 d'8) | % m.6
      a8(\mp d'8 f'8 a8 cis'8 e'8\>) | % m.7
      a8(\p d'8 f'8 a8 d'8 f'8) | % m.8
      a8(\mp c'8 f'8 a8 c'8 f'8) | % m.9
      bes8(\< d'8 g'8 c'8 e'8 g'8) | % m.10
      a8(\f d'8 f'8 a8 cis'8 e'8\>) | % m.11
      a8(\p d'8 f'8 a8 d'8 f'8) | % m.12
      a8(\pp d'8 f'8 a8 d'8 f'8) | % m.13
      g8(\< bes8 ees'8 g'8 ees'8 bes8) | % m.14
      bes8(\mf e'8 g'8 a8 cis'8 e'8\>) | % m.15
      d'8(\p f'8 a'8 bes'8 g'8 e'8) | % m.16
      a8(\p d'8 f'8 a8 d'8 f'8) | % m.17
      g8(\< bes8 ees'8 g'8 ees'8 bes8) | % m.18
      a8(\mp d'8 f'8 a8 cis'8 e'8\>) | % m.19
      a8(\pp d'8 f'8 a8 d'8 f'8) | % m.20
      a8(\p\< d'8 f'8 g'8 f'8 d'8) | % m.21
      g8( bes8 d'8 g'8 d'8 bes8\mp) | % m.22
      a8( c'8 f'8 c'8 ees'8 a8\>) | % m.23
      f8( bes8 d'8 f'8 d'8 bes8\mp) | % m.24
      bes8(\mp d'8 f'8 bes8 d'8 f'8) | % m.25
      bes8( ees'8 g'8 d'8 bes8 f'8) | % m.26
      c'8(\< ees'8 g'8 c'8 f'8 a'8) | % m.27
      bes8(\f d'8 f'8 f'8 d'8 bes8\>) | % m.28
      g8(\mf bes8 d'8 g8 bes8 d'8) | % m.29
      c'8( ees'8 g'8 c'8 fis'8 a'8) | % m.30
      bes8( d'8 g'8 a8 cis'8 e'8\>) | % m.31
      a8(\p d'8 f'8 a8 d'8 f'8) | % m.32
      a8(\f d'8 f'8 a8 d'8 f'8) | % m.33
      g8(\< bes8 ees'8 g'8 ees'8 bes8) | % m.34
      <bes d' gis'>8\ff <bes d' gis'>8 <bes d' gis'>8 <a cis' e' a'>8\> <a cis' e' a'>8 <a cis' e' a'>8 | % m.35
      a8(\p cis'8 e'8 g'8 e'8 cis'8\>) | % m.36
      a8(\f d'8 f'8 a8 d'8 f'8) | % m.37
      g8(\< bes8 ees'8 g'8 ees'8 bes8) | % m.38
      <gis bes d' e'>8\ff <gis bes d' e'>8 <gis bes d' e'>8 <a cis' e' a'>8\> <a cis' e' a'>8 <a cis' e' a'>8 | % m.39
      a8(\pp cis'8 e'8 g'8 e'8 cis'8) | % m.40
      \key d \major
      a8(\pp^"come un sogno" d'8 fis'8 a'8 fis'8 d'8) | % m.41
      b8( d'8 fis'8 a'8 fis'8 d'8) | % m.42
      g8(\< b8 e'8 g'8 e'8 b8) | % m.43
      a8(\mp d'8 fis'8 a'8 fis'8 d'8\>) | % m.44
      a8(\pp d'8 fis'8 d'8 fis'8 d'8) | % m.45
      g8(\< b8 e'8 a'8 e'8 b8) | % m.46
      fis8(\mp b8 d'8 gis'8 d'8 b8\>) | % m.47
      a8(\p cis'8 e'8 a'8 e'8 cis'8) | % m.48
      a8(\p d'8 fis'8 a'8 fis'8 d'8) | % m.49
      bes8(\< d'8 f'8 bes'8 f'8 d'8) | % m.50
      g8( bes8 e'8 a'8 e'8 bes8\f) | % m.51
      <a cis' e' a'>8\ff <a cis' e' a'>8 <a cis' e' a'>8 <a cis' e' a'>8 <a cis' e' a'>8 <a cis' e' a'>8 | % m.52
      \key d \minor
      <a d' f' a'>8\ff <a d' f' a'>8 <a d' f' a'>8 <a d' f' a'>8 <a d' f' a'>8 <a d' f' a'>8 | % m.53
      <a d' f' a'>8\fff <a d' f' a'>8 <a d' f' a'>8 <g bes ees' g'>8 <g bes ees' g'>8 <g bes ees' g'>8 | % m.54
      <g bes e' g'>8\ff <g bes e' g'>8 <g bes e' g'>8 <a cis' e' a'>8\> <a cis' e' a'>8 <a cis' e' a'>8 | % m.55
      f'8(\p d'8 a8 f'8 d'8 a8\>) | % m.56
      a8(\f d'8 f'8 a8 d'8 f'8) | % m.57
      g8(\mp bes8 ees'8 g'8 ees'8 bes8\>) | % m.58
      a8(\p cis'8 e'8 g'8 e'8 cis'8) | % m.59
      a8(\pp d'8 f'8 a8 d'8 f'8) | % m.60
      a8(\pp^"quasi leiermann" d'8 f'8 e'8 f'8 d'8) | % m.61
      a8( d'8 f'8 a8 d'8 f'8) | % m.62
      g8( bes8 e'8 a8 cis'8 e'8\>) | % m.63
      a8(\ppp d'8 f'8 a8 d'8 f'8) | % m.64
      a8( d'8 f'8 a8 d'8 f'8) | % m.65
      g8( bes8 ees'8 g'8 ees'8 bes8) | % m.66
      g8( bes8 e'8 a8 cis'8 e'8) | % m.67
      a8( d'8 f'8 a8 d'8 f'8) | % m.68
      <g bes ees'>4.\pp <g a cis' e'>4. | % m.69
      <f a d'>2.\ppp | % m.70
      <g bes d'>4. <f a d'>4. | % m.71
      <d' f' a'>2.\fermata \bar "||" | % m.72
    }
    \new Staff {
      \clef bass
      \time 6/8
      \key d \minor
      d2. | % m.1
      c2. | % m.2
      bes,2. | % m.3
      a,2. | % m.4
      d4. a,4. | % m.5
      bes,4. g,4. | % m.6
      a,4. a,4. | % m.7
      d4. a,4. | % m.8
      f4. c4. | % m.9
      g,4. c4. | % m.10
      d4. a,4. | % m.11
      d4. a,4. | % m.12
      d4. a,4. | % m.13
      ees4. bes,4. | % m.14
      g4. a,4. | % m.15
      d4. a,4. | % m.16
      d4. c4. | % m.17
      ees4. bes,4. | % m.18
      a,4. a,4. | % m.19
      d4. a,4. | % m.20
      d4. a,4. | % m.21
      g,4. d4. | % m.22
      f4. f,4. | % m.23
      bes,4. f,4. | % m.24
      bes,4. f4. | % m.25
      g,4. f,4. | % m.26
      c4. f4. | % m.27
      bes,4. d4. | % m.28
      g,4. d4. | % m.29
      c4. d4. | % m.30
      g,4. a,4. | % m.31
      d4. a,4. | % m.32
      d4. a,4. | % m.33
      ees4. bes,4. | % m.34
      <bes,, bes,>4. <a,, a,>4. | % m.35
      a,4. e4. | % m.36
      d4. c4. | % m.37
      ees4. bes,4. | % m.38
      <e, e>4. <a,, a,>4. | % m.39
      a,2. | % m.40
      \key d \major
      d2. | % m.41
      b,2. | % m.42
      g,4. e,4. | % m.43
      a,4. d4. | % m.44
      d2. | % m.45
      g,4. a,4. | % m.46
      b,4. e,4. | % m.47
      a,2. | % m.48
      d2. | % m.49
      <bes,, bes,>2. | % m.50
      <g,, g,>4. <a,, a,>4. | % m.51
      <a,, a,>4. <a,, a,>4. | % m.52
      \key d \minor
      <d, d>4. <a,, a,>4. | % m.53
      <f, f>4. <ees, ees>4. | % m.54
      <e, e>4. <a,, a,>4. | % m.55
      d4. a,4. | % m.56
      d4. c4. | % m.57
      ees4. bes,4. | % m.58
      a,4. a,4. | % m.59
      d4. a,4. | % m.60
      <d, a,>2. | % m.61
      <d, a,>2. | % m.62
      <d, a,>2. | % m.63
      <d, a,>2. | % m.64
      <d, a,>2. | % m.65
      <d, a,>2. | % m.66
      <d, a,>2. | % m.67
      <d, a,>2. | % m.68
      <d, a,>2. | % m.69
      <d, a,>2. | % m.70
      <d, a,>2. | % m.71
      <d, d>2.\fermata \bar "||" | % m.72
    }
  >>
  >>
  \layout {
}
  \midi { }
}
