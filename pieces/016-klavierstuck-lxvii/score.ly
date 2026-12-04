\version "2.24.4"

\header {
  title = "Klavierstück LXVII (Six-Seven, Pure Craic)"
  subtitle = "Total-Serialist Momentform for Solo Piano (after Karlheinz Stockhausen, if he grew up in Dublin on TikTok)"
  instrument = "Solo Piano"
  composer = "Sebastian Adams (2026-12-04, gemini-2.5-pro)"
  copyright = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
  tagline = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
}

\score {
  <<
  \new PianoStaff \with {
    instrumentName = "Piano"
    shortInstrumentName = "Pno."
    midiInstrument = "acoustic grand"
  } <<
    \new Staff {
      \clef treble
      \time 4/4
      \tempo "Six-Seven! (dead serious)" 4 = 138
      <c' cis' fis' b'>8\fff->^"6-7! dead serious, no cap" <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8-^ r4 |
      <c' cis' fis' b'>8\fff->^"keep counting: 6-7" <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8-^ r8 |
      <c' cis' fis' b'>8\pp-> <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8-^ r4 |
      <c' cis' fis' b'>8\fff-> <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8-^ r8 |
      <c' cis' fis' b'>8\fff-> <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8-^ r4 |
      <c' cis' fis' b'>8\fff-> <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8 <c' cis' fis' b'>8-^ r8 |
      c'''16\ppp-. r16 r16 b'''16\f-^ r16 f'''16-. ais'''16\ppp-> r16 r16 dis'''16\f gis'''16-. r16 c'''16\ppp-- r16 r16 b'''16\f-. |
      r16 ais''16-- dis'''16-^ r16 c'''16-. r16 r16 d'''16-^ g''16 r16 r16 a''16-- r16 ais''16 dis'''16-. r16 |
      r16 gis'''16-^ dis'''16 r16 d'''16-> r16 r16 e'''16 b'''16-. r16 r16 c'''16-^ r16 gis'''16-. dis'''16-> r16 |
      a''16\f-^ r16 r16 g''16\ppp-> r16 fis''16-^ b''16\f r16 r16 dis'''16\ppp-- ais''16-^ r16 a''16\f-. r16 r16 g''16\ppp-^ |
      \tempo "Locked in (silently depress)" 4 = 66
      r4 c'''8\ppp^"aura +1000" r4 f'''16\f-> r8. dis'''8\pp-- |
      r4. e'''8\pp-- r8 b''8\ppp r8 cis'''16\f-> r16 |
      g'''16\f-> r4. ais'''8.\pp r4 cis'''8\ppp-. |
      r4 a''8\ppp r4 fis''16\f-> r8. dis'''8\pp-- |
      r4. c'''8\pp-- r8 f'''8\ppp r8 dis'''16\f-> r16 |
      e'''16\f-> r4. b''8.\pp r4 cis'''8\ppp-. |
      r4 g'''8\ppp r4 ais'''16\f-> r8. cis'''8\pp-- |
      a''16\f-> r4. fis''8.\pp r4 dis'''8\ppp-. |
      c'''16\f-> r4. f'''8.\pp r4 dis'''8\ppp-. |
      r4 e'''8\ppp r4 b''16\f-> r8. cis'''8\pp-- |
      \tempo "Pure chaotic craic (serialised)" 4 = 126
      r16^"no cap, 100% Darmstadt" r8 cis'''16\ppp-- r8. r8 r16 ais'''4\ppp-> d''8\f-- |
      r16 r8 r16 r8. r8 r16 a''4\pp r8 |
      fis'''16\mp-> r8 g'''16\mp-^ gis''8.\fff r8 a''16\fff-> d'''4\mp-- ais''8\fff-^ |
      r16 r8 fis''16\f-> b'8.\ppp-- r8 r16 dis'''4\f-. ais'8\ppp-> |
      r16^"what the sigma?" r8 gis'''16\ff g''8.\pp-. r8 r16 cis'''4\ff-^ r8 |
      r16 r8 f''16\fff-- r8. r8 r16 r4 r8 |
      f'''16\ppp-^ e''8\f b'''16\ppp-. cis''8.\f-> r8 r16 g'''4\ppp gis''8\f-. |
      e'''16\pp-> r8 gis''16\pp-^ cis''8.\ff r8 r16 fis''4\pp-- b'8\ff-^ |
      e'''16\mp^"massive aura" f''8\fff-. r16 d''8.\fff-- r8 dis''16\fff r4 r8 |
      cis'''16\f-- gis'8\ppp-^ a''16\f e''8.\ppp-. r8 dis''16\ppp-- r4 c''8\ppp |
      r16 a''8\pp-> r16 r8. r8 r16 r4 r8 |
      c'''16\fff-^ f'8\mp r16 r8. r8 a'16\mp-^ r4 r8 |
      \tempo "Trad session on Sirius" 4 = 144
      d''8->\f^"grand stretch in Sirius" e''16 cis''16-^ g''8 a''8 f''8-^ fis''16 e''16 a''8-^ c''8 |
      g''8-> a''16 f''16-^ fis''8 e''8 fis'8-^ c''16 d''16 cis''8-^ d''8 |
      fis''8-> e''16 d''16-^ c''8 d''8 e''8-^ d''16 e''16 fis''8-^ g''8 |
      c''8-> d''16 fis'16-^ d''8 e''8 f''8-^ g''16 a''16 e''8-^ fis''8 |
      d''8->\ff^"fierce craic" e''16 ais''16-^ g''8 a''8 dis''8-^ fis''16 e''16 c''8-^ c''8 |
      g''8-> a''16 d''16-^ fis''8 e''8 gis'8-^ c''16 d''16 ais'8-^ d''8 |
      gis''8-> fis''16 b''16-^ d''8 e''8 c''8-^ e''16 fis''16 dis''8-^ a''8 |
      d''8-> e''16 dis''16-^ e''8 fis''8 a'8-^ a''16 b''16 g'8-^ gis''8 |
      e''8->\fff^"g'wan the row!" fis''16 gis''16-^ a''8 b''8 fis''8-^ gis''16 fis''16 e''8-^ d''8 |
      a''8-> b''16 a'16-^ gis''8 fis''8 dis''8-^ d''16 e''16 b'8-^ e''8 |
      \tempo "Absolute notions (clusters)" 4 = 112
      <gis''' a''' ais''' b'''>4\fff-^^"mighty clusters" r4 <gis''' a''' ais''' b'''>4-> r4 |
      <e''' f''' fis''' g'''>4\fff-^ r4 <e''' f''' fis''' g'''>8\pp-. r4. |
      <c''' cis''' d''' dis'''>4\fff-^ r4 <c''' cis''' d''' dis'''>8\pp-. r4. |
      r1^"cooked" |
      <gis''' a''' ais''' b'''>4\fff-^ r4 <gis''' a''' ais''' b'''>8\pp-. r4. |
      <e''' f''' fis''' g'''>4\fff-^ r4 <e''' f''' fis''' g'''>8\pp-. r4. |
      <c''' cis''' d''' dis'''>8\fff-^ r8 <c''' cis''' d''' dis'''>8\fff-^ r8 r2^"zero chill" |
      <a''' ais''' b''' c''''>2\ff-^ r2 |
      \tempo "Cosmically sound (farewell)" 4 = 84
      c''2\p--^"fair play, Karlheinz" fis''2-- |
      cis''2\pp-- b''2-- |
      e''2\pp-- f''2-- |
      ais''2\pp-- d''2-- |
      a''2\pp-- dis''2-- |
      <c' cis' fis' b'>8\fff->^"6-7!! wait—" <c' cis' fis' b'>8-^ <c' cis' fis' b'>8-^ <c' cis' fis' b'>8-^ <c' cis' fis' b'>8-^ <c' cis' fis' b'>8-^ r4 |
      <c' cis' fis' b'>8\fff-> <c' cis' fis' b'>8-^ <c' cis' fis' b'>8-^ <c' cis' fis' b'>8-^ <c' cis' fis' b'>8-^ <c' cis' fis' b'>8-^ <c' cis' fis' b'>8-^ r8 |
      <c' cis' fis' b'>4\fff-^ r2. |
      r2 c''''2\ppp^"sound out, g'luck" |
      c''''1\ppp | \bar "||"
    }
    \new Staff {
      \clef bass
      \time 4/4
      <fis,, c, f,>2.\fff-> r4 |
      r4 <cis,, g,, c,>2\ff-> r4 |
      <fis,, c, f,>2.\pp r4 |
      r4 <cis,, g,, c,>2\mp-> r4 |
      <fis,, c, f,>2.\fff-> r4 |
      r4 <cis,, g,, c,>2\mp-> r4 |
      r16 fis,16-- cis,16-^ r16 e,16-. r16 r16 d,16-^ a,16 r16 r16 g,16-- r16 fis,16 cis,16-. r16 |
      e,16\fff-- r16 r16 f,,16\mp-. r16 b,,16-- fis,,16\fff-^ r16 r16 cis,16\mp-> gis,,16-- r16 e,16\fff r16 r16 f,,16\mp-- |
      g,16\mp-^ r16 r16 a,16\fff-> r16 ais,16-^ f,16\mp r16 r16 cis,16\fff-- fis,16-^ r16 g,16\mp-. r16 r16 a,16\fff-^ |
      r16 gis,,16-. cis,16-> r16 d,16-^ r16 r16 c,16-> f,,16-- r16 r16 e,16-. r16 gis,,16-- cis,16-^ r16 |
      <c, fis, b,>1\pp^"damper down — locked in" |
      <cis, g, c>1\pp |
      <d, a, d>1\pp |
      <g,, cis, g,>1\pp |
      <c, fis, b,>1\pp |
      <cis, g, c>1\pp |
      <d, a, d>1\pp |
      <g,, cis, g,>1\pp |
      <c, fis, b,>1\pp |
      <cis, g, c>1\pp |
      c,16\ppp-. fis8\f-> r16 b8.\f-^ e,8\ppp f16\f-. r4 r8 |
      b,,16\pp-^ fis,8\ff d,16\pp-. g,8.\ff-> cis,8\pp-- gis,16\ff-^ r4 e8\ff-. |
      r16 c8\fff-- r16 r8. dis,8\mp-. r16 r4 r8 |
      g,,16\f d8\ppp-. r16 r8. c,8\f-^ f,16\ppp r4 r8 |
      a,16\ff-- dis8\pp-^ r16 r8. c,8\ff-> fis16\pp-- r4 b8\pp |
      ais,,16\fff-. dis8\mp-> r16 c8.\mp-^ b,,8\fff fis,16\mp-. d,4\fff-> g,8\mp-- |
      r16 r8 r16 r8. fis,8\ppp-- c16\f-^ r4 r8 |
      r16 a,8\ff-- r16 r8. g,,8\pp-. d16\ff-> r4 r8 |
      r16 r8 ais,16\mp-> r8. a,8\mp-^ r16 gis,4\mp-. g8\fff-> |
      r16 r8 r16 r8. ais,,8\f-> r16 f,,4\f-^ r8 |
      dis,16\ff-. r8 d,16\ff-- ais8.\pp-^ f,8\ff e16\pp-. b,4\ff-> cis8\pp-- |
      r16 r8 dis,16\fff-. ais,8.\mp-> e,8\fff-- r16 gis,,4\fff cis8\mp-. |
      <c, g,>8.\f-> <fis, c f>8.-. <c, g,>8-> <fis, c f>8.-> <c, g,>8.-. <c, fis,>8-^ |
      <e, b,>8.-> <ais,, e, a,>8.-. <e, b,>8-> <ais,, e, a,>8.-> <e, b,>8.-. <e, ais,>8-^ |
      <g, d>8.-> <gis, d g>8.-. <g, d>8-> <gis, d g>8.-> <g, d>8.-. <g, cis>8-^ |
      <a,, e,>8.-> <gis,, d, g,>8.-. <a,, e,>8-> <gis,, d, g,>8.-> <a,, e,>8.-. <a,, dis,>8-^ |
      <c, g,>8.-> <fis, c f>8.-. <c, g,>8-> <fis, c f>8.-> <c, g,>8.-. <c, fis,>8-^ |
      <e, b,>8.-> <ais,, e, a,>8.-. <e, b,>8-> <ais,, e, a,>8.-> <e, b,>8.-. <e, ais,>8-^ |
      <g, d>8.-> <gis, d g>8.-. <g, d>8-> <gis, d g>8.-> <g, d>8.-. <g, cis>8-^ |
      <a,, e,>8.-> <gis,, d, g,>8.-. <a,, e,>8-> <gis,, d, g,>8.-> <a,, e,>8.-. <a,, dis,>8-^ |
      <c, g,>8.-> <fis, c f>8.-. <c, g,>8-> <fis, c f>8.-> <c, g,>8.-. <c, fis,>8-^ |
      <e, b,>8.-> <ais,, e, a,>8.-. <e, b,>8-> <ais,, e, a,>8.-> <e, b,>8.-. <e, ais,>8-^ |
      r4 <c,, cis,, d,, dis,,>4\fff-^ r4 <c,, cis,, d,, dis,,>4-> |
      r4 <e,, f,, fis,, g,,>4\fff-^ r4 <e,, f,, fis,, g,,>4\f-> |
      r4 <gis,, a,, ais,, b,,>4\fff-^ r4 <gis,, a,, ais,, b,,>4\f-> |
      r1 |
      r4 <c,, cis,, d,, dis,,>4\fff-^ r4 <c,, cis,, d,, dis,,>4\f-> |
      r4 <e,, f,, fis,, g,,>4\fff-^ r4 <e,, f,, fis,, g,,>4\f-> |
      r8 <gis,, a,, ais,, b,,>8\fff-^ r8 <gis,, a,, ais,, b,,>8\fff-^ r2 |
      <cis,, d,, dis,, e,,>2\ff-^ r2 |
      <c, g,>2.\pp r4 |
      <fis, cis>2. r4 |
      <cis, gis,>2. r4 |
      <b,, fis,>2. r4 |
      <e, b,>2. r4 |
      <fis,, c, f,>2.\fff-> r4 |
      <c,, g,,>2\fff-> <c,, g,,>4.-> r8 |
      <fis,, c, f,>4\fff-^ r2. |
      r2 c,,2\ppp |
      c,,1\ppp | \bar "||"
    }
  >>
  >>
  \layout {
}
  \midi { }
}
