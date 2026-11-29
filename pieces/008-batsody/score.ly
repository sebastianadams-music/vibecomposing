\version "2.24.4"

\header {
  title = "BATSODY!"
  subtitle = "Full-Colour Pop-Art Graphic Score after Cathy Berberian's Stripsody & 1966 Batman"
  composer = "Sebastian Adams (2026-11-29, gemini-2.5-pro)"
  copyright = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
  tagline = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
}

#(set-global-staff-size 18)

\score {
  <<
  \new Staff \with {
    instrumentName = \markup \right-column \sans \bold \fontsize #-1 { "HIGH" "MID" "LOW" }
    shortInstrumentName = \markup \right-column \sans \fontsize #-2 { "H" "M" "L" }
    midiInstrument = "alto sax"
    \override StaffSymbol.line-count = #3
    \override StaffSymbol.line-positions = #'(-4 0 4)
    \omit StaffSymbol
    \omit Clef
    \omit TimeSignature
    \override BarLine.transparent = ##t
    \override NoteHead.transparent = ##t
    \override Stem.transparent = ##t
    \override Flag.transparent = ##t
    \override Beam.transparent = ##t
    \override Rest.transparent = ##t
    \override Dots.transparent = ##t
    \override Accidental.transparent = ##t
    \override LedgerLineSpanner.transparent = ##t
    \override DynamicText.transparent = ##t
    \override DynamicLineSpanner.transparent = ##t
    \override Hairpin.transparent = ##t
    \override Slur.transparent = ##t
    \override Script.transparent = ##t
    \override Tie.transparent = ##t
    \override TextScript.outside-staff-priority = ##f
    \override TextScript.Y-offset = #0
    \override TextScript.extra-spacing-width = #'(+inf.0 . -inf.0)
  } {
  \tempo "Comico, teatrale (1 panel = 4 sec.)" 4 = 60
  \time 4/4
  d'2\mf^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 1.000 0.840 0.040) \sans \bold \fontsize #-2.6 "0:00"
    \combine
    \combine
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((12.410 . 2.200) (12.325 . 2.628) (12.072 . 3.035) (11.666 . 3.400) (11.126 . 3.705) (10.480 . 3.934) (9.759 . 4.077) (9.000 . 4.125) (8.241 . 4.077) (7.520 . 3.934) (6.874 . 3.705) (6.334 . 3.400) (5.928 . 3.035) (5.675 . 2.628) (5.590 . 2.200) (5.675 . 1.772) (5.928 . 1.365) (6.334 . 1.000) (6.874 . 0.695) (7.520 . 0.466) (8.241 . 0.323) (9.000 . 0.275) (9.759 . 0.323) (10.480 . 0.466) (11.126 . 0.695) (11.666 . 1.000) (12.072 . 1.365) (12.325 . 1.772))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.22 #'((moveto 12.410 2.200) (lineto 12.325 2.628) (lineto 12.072 3.035) (lineto 11.666 3.400) (lineto 11.126 3.705) (lineto 10.480 3.934) (lineto 9.759 4.077) (lineto 9.000 4.125) (lineto 8.241 4.077) (lineto 7.520 3.934) (lineto 6.874 3.705) (lineto 6.334 3.400) (lineto 5.928 3.035) (lineto 5.675 2.628) (lineto 5.590 2.200) (lineto 5.675 1.772) (lineto 5.928 1.365) (lineto 6.334 1.000) (lineto 6.874 0.695) (lineto 7.520 0.466) (lineto 8.241 0.323) (lineto 9.000 0.275) (lineto 9.759 0.323) (lineto 10.480 0.466) (lineto 11.126 0.695) (lineto 11.666 1.000) (lineto 12.072 1.365) (lineto 12.325 1.772) (closepath))
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((9.000 . 3.135) (9.264 . 3.465) (9.495 . 2.772) (10.155 . 2.805) (10.925 . 3.355) (11.695 . 2.695) (11.035 . 1.815) (10.375 . 2.035) (9.935 . 1.485) (9.352 . 1.738) (9.000 . 1.045) (8.648 . 1.738) (8.065 . 1.485) (7.625 . 2.035) (6.965 . 1.815) (6.305 . 2.695) (7.075 . 3.355) (7.845 . 2.805) (8.505 . 2.772) (8.736 . 3.465))
    \combine
    \combine
    \translate #'(3.740 . -1.340) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #2.0 \sans \bold \fontsize #1.4 "BATSODY!"
    \translate #'(3.500 . -1.100) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #2.0 \sans \bold \fontsize #1.4 "BATSODY!"
    \combine
    \translate #'(1.500 . -3.200) \with-color #(rgb-color 1.000 1.000 1.000) \sans \bold \fontsize #-3.8 "RED=Attack  YEL=Brass"
    \translate #'(1.500 . -4.400) \with-color #(rgb-color 1.000 1.000 1.000) \sans \bold \fontsize #-3.8 "GRN=Air     MAG=Wild"
  } r4 a'4\f | % m.1 (BATSODY!)
  d'8\mf^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "0:04"
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.44 #'((moveto 1.300 -2.400) (lineto 4.200 -2.400) (lineto 4.200 -0.500) (lineto 7.500 -0.500) (lineto 7.500 1.300) (lineto 11.000 1.300) (lineto 11.000 2.900) (lineto 16.200 2.900))
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \path #0.22 #'((moveto 1.300 -2.080) (lineto 4.200 -2.080) (lineto 4.200 -0.180) (lineto 7.500 -0.180) (lineto 7.500 1.620) (lineto 11.000 1.620) (lineto 11.000 3.220) (lineto 16.200 3.220))
    \combine
    \translate #'(1.740 . 2.760) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #3.0 \sans \bold \fontsize #-1.5 "NA-NA-NA-NA!"
    \translate #'(1.500 . 3.000) \with-color #(rgb-color 0.040 0.280 0.580) \rotate #3.0 \sans \bold \fontsize #-1.5 "NA-NA-NA-NA!"
  } f'8 e'8 d'8 g'8 f'8 a'4\f | % m.2 (NA-NA-NA-NA!)
  r4^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.990 0.960 0.860) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "0:08"
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((13.805 . 1.630) (11.748 . 1.517) (12.076 . 3.119) (10.051 . 1.623) (9.432 . 4.154) (8.588 . 1.999) (7.057 . 2.779) (7.228 . 1.407) (4.110 . 2.080) (6.833 . 0.358) (4.140 . -0.099) (6.101 . -0.738) (4.798 . -1.969) (7.477 . -1.452) (6.230 . -3.891) (8.522 . -2.243) (9.286 . -3.505) (10.112 . -2.297) (12.293 . -3.909) (11.150 . -1.471) (13.922 . -2.095) (12.571 . -0.800) (14.459 . -0.200) (11.923 . 0.316))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((13.455 . 1.980) (11.398 . 1.867) (11.726 . 3.469) (9.701 . 1.973) (9.082 . 4.504) (8.238 . 2.349) (6.707 . 3.129) (6.878 . 1.757) (3.760 . 2.430) (6.483 . 0.708) (3.790 . 0.251) (5.751 . -0.388) (4.448 . -1.619) (7.127 . -1.102) (5.880 . -3.541) (8.172 . -1.893) (8.936 . -3.155) (9.762 . -1.947) (11.943 . -3.559) (10.800 . -1.121) (13.572 . -1.745) (12.221 . -0.450) (14.109 . 0.150) (11.573 . 0.666))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 13.455 1.980) (lineto 11.398 1.867) (lineto 11.726 3.469) (lineto 9.701 1.973) (lineto 9.082 4.504) (lineto 8.238 2.349) (lineto 6.707 3.129) (lineto 6.878 1.757) (lineto 3.760 2.430) (lineto 6.483 0.708) (lineto 3.790 0.251) (lineto 5.751 -0.388) (lineto 4.448 -1.619) (lineto 7.127 -1.102) (lineto 5.880 -3.541) (lineto 8.172 -1.893) (lineto 8.936 -3.155) (lineto 9.762 -1.947) (lineto 11.943 -3.559) (lineto 10.800 -1.121) (lineto 13.572 -1.745) (lineto 12.221 -0.450) (lineto 14.109 0.150) (lineto 11.573 0.666) (closepath))
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((10.558 . 2.006) (9.486 . 1.311) (8.322 . 2.757) (8.428 . 0.896) (6.547 . 1.519) (7.276 . 0.443) (5.788 . 0.020) (7.647 . -0.457) (5.758 . -1.764) (8.064 . -1.251) (8.139 . -2.310) (9.211 . -1.638) (10.365 . -3.020) (10.261 . -1.184) (12.213 . -1.855) (11.418 . -0.741) (12.841 . -0.316) (11.083 . 0.163) (12.970 . 1.477) (10.609 . 0.929))
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \polygon #'((10.208 . 2.356) (9.136 . 1.661) (7.972 . 3.107) (8.078 . 1.246) (6.197 . 1.869) (6.926 . 0.793) (5.438 . 0.370) (7.297 . -0.107) (5.408 . -1.414) (7.714 . -0.901) (7.789 . -1.960) (8.861 . -1.288) (10.015 . -2.670) (9.911 . -0.834) (11.863 . -1.505) (11.068 . -0.391) (12.491 . 0.034) (10.733 . 0.513) (12.620 . 1.827) (10.259 . 1.279))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 10.208 2.356) (lineto 9.136 1.661) (lineto 7.972 3.107) (lineto 8.078 1.246) (lineto 6.197 1.869) (lineto 6.926 0.793) (lineto 5.438 0.370) (lineto 7.297 -0.107) (lineto 5.408 -1.414) (lineto 7.714 -0.901) (lineto 7.789 -1.960) (lineto 8.861 -1.288) (lineto 10.015 -2.670) (lineto 9.911 -0.834) (lineto 11.863 -1.505) (lineto 11.068 -0.391) (lineto 12.491 0.034) (lineto 10.733 0.513) (lineto 12.620 1.827) (lineto 10.259 1.279) (closepath))
    \combine
    \translate #'(4.440 . -0.640) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-4.0 \sans \bold \fontsize #1.2 "BAT-MAN!"
    \translate #'(4.200 . -0.400) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #-4.0 \sans \bold \fontsize #1.2 "BAT-MAN!"
  } a'8\f d''8\ff~ d''2 | % m.3 (BAT-MAN!)
  d''16\f^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 1.000 0.840 0.040) \sans \bold \fontsize #-2.6 "0:12"
    \combine
    \translate #'(9.000 . 0.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #3.500 #0.24 ##f
    \combine
    \translate #'(9.000 . 0.100) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #2.200 #0.20 ##f
    \combine
    \with-color #(rgb-color 1.000 1.000 1.000) \path #0.30 #'((moveto 1.400 0.100) (lineto 1.973 1.497) (lineto 2.546 2.491) (lineto 3.119 2.795) (lineto 3.692 2.322) (lineto 4.265 1.208) (lineto 4.838 -0.225) (lineto 5.412 -1.565) (lineto 5.985 -2.425) (lineto 6.558 -2.556) (lineto 7.131 -1.921) (lineto 7.704 -0.703) (lineto 8.277 0.746) (lineto 8.850 2.009) (lineto 9.423 2.722) (lineto 9.996 2.678) (lineto 10.569 1.890) (lineto 11.142 0.587) (lineto 11.715 -0.857) (lineto 12.288 -2.025) (lineto 12.862 -2.580) (lineto 13.435 -2.362) (lineto 14.008 -1.434) (lineto 14.581 -0.063) (lineto 15.154 1.355) (lineto 15.727 2.411) (lineto 16.300 2.800))
    \combine
    \translate #'(1.940 . 2.860) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #3.0 \sans \bold \fontsize #-1.6 "SPIN-WHOOSH!"
    \translate #'(1.700 . 3.100) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #3.0 \sans \bold \fontsize #-1.6 "SPIN-WHOOSH!"
  } e''16 f''16 g''16 a''16 g''16 f''16 e''16 d''16 c''16 b'16 a'16 g'4 | % m.4 (SPIN-WHOOSH!)
  b''8.\f^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.990 0.960 0.860) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "0:16"
    \combine
    \translate #'(4.600 . 0.700) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #3.000 #0.22 ##f
    \combine
    \translate #'(4.600 . 0.700) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #2.000 #0.26 ##f
    \combine
    \translate #'(4.600 . 0.700) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #1.000 #0.18 ##t
    \combine
    \translate #'(13.200 . -0.900) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #2.400 #0.22 ##f
    \combine
    \translate #'(2.640 . 2.260) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #4.0 \sans \bold \fontsize #-1.3 "RING-A-LING!"
    \translate #'(2.400 . 2.500) \with-color #(rgb-color 0.900 0.220 0.270) \rotate #4.0 \sans \bold \fontsize #-1.3 "RING-A-LING!"
  } r16 b''8.\ff r16 b''8. r16 b''4 | % m.5 (RING-A-LING!)
  c'''16\ff^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "0:20"
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.60 #'((moveto 1.500 4.200) (curveto 5.000 3.800 7.500 -1.000 16.000 -4.200))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \path #0.24 #'((moveto 1.800 4.500) (curveto 5.300 4.100 7.800 -0.700 16.300 -3.900))
    \combine
    \translate #'(2.040 . 0.960) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-11.0 \sans \bold \fontsize #-1.5 "WHOOSH-SLIDE!"
    \translate #'(1.800 . 1.200) \with-color #(rgb-color 0.900 0.220 0.270) \rotate #-11.0 \sans \bold \fontsize #-1.5 "WHOOSH-SLIDE!"
  } b''16 a''16 g''16 f''16 e''16 d''16 c''16 b'16 a'16 g'16 f'16 e'16 d'16 c'8\mp | % m.6 (WHOOSH-SLIDE!)
  c'16\mp^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 1.000 0.840 0.040) \sans \bold \fontsize #-2.6 "0:24"
    \combine
    \translate #'(2.300 . -1.900) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.520 #0.18 ##t
    \combine
    \translate #'(4.500 . 0.000) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.740 #0.18 ##t
    \combine
    \translate #'(6.700 . 1.900) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.520 #0.18 ##t
    \combine
    \translate #'(8.900 . -1.900) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.740 #0.18 ##t
    \combine
    \translate #'(11.100 . 0.000) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.520 #0.18 ##t
    \combine
    \translate #'(13.300 . 1.900) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.740 #0.18 ##t
    \combine
    \translate #'(15.500 . -1.900) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.520 #0.18 ##t
    \combine
    \translate #'(1.540 . 2.760) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #2.0 \sans \bold \fontsize #-2.5 "KLICK-KLAK-BUZZ!"
    \translate #'(1.300 . 3.000) \with-color #(rgb-color 0.150 0.720 0.440) \rotate #2.0 \sans \bold \fontsize #-2.5 "KLICK-KLAK-BUZZ!"
  } r16 g'16 r16 e''16 r16 b'16 r16 d''8-. r8 f'8-. r8 | % m.7 (KLICK-KLAK-BUZZ!)
  c'4\pp\<^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.990 0.960 0.860) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "0:28"
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((1.780 . -4.080) (16.580 . -4.080) (16.580 . 2.520) (1.780 . -2.880))
    \combine
    \with-color #(rgb-color 1.000 0.420 0.000) \polygon #'((1.500 . -3.800) (16.300 . -3.800) (16.300 . 2.800) (1.500 . -2.600))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.18 #'((moveto 1.500 -3.800) (lineto 16.300 -3.800) (lineto 16.300 2.800) (lineto 1.500 -2.600) (closepath))
    \combine
    \translate #'(2.640 . 1.260) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #8.0 \sans \bold \fontsize #-0.3 "IGNITION..."
    \translate #'(2.400 . 1.500) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #8.0 \sans \bold \fontsize #-0.3 "IGNITION..."
  } d'8 e'8 f'8 g'8 a'8 b'8\f | % m.8 (IGNITION...)
  c''2\ff~^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "0:32"
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \path #0.16 #'((moveto 1.10 -2.62) (lineto 5.20 -2.62))
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \path #0.16 #'((moveto 2.20 -1.58) (lineto 6.10 -1.58))
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \path #0.16 #'((moveto 1.10 -0.53) (lineto 7.00 -0.53))
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \path #0.16 #'((moveto 2.20 0.53) (lineto 5.20 0.53))
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \path #0.16 #'((moveto 1.10 1.58) (lineto 6.10 1.58))
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \path #0.16 #'((moveto 2.20 2.62) (lineto 7.00 2.62))
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((1.880 . -2.480) (16.480 . -4.280) (16.480 . 3.720) (1.880 . 1.920))
    \combine
    \with-color #(rgb-color 1.000 0.420 0.000) \polygon #'((1.600 . -2.200) (16.200 . -4.000) (16.200 . 4.000) (1.600 . 2.200))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.18 #'((moveto 1.600 -2.200) (lineto 16.200 -4.000) (lineto 16.200 4.000) (lineto 1.600 2.200) (closepath))
    \combine
    \translate #'(3.440 . -0.640) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #2.0 \sans \bold \fontsize #0.2 "VRRROOOM!"
    \translate #'(3.200 . -0.400) \with-color #(rgb-color 1.000 1.000 1.000) \rotate #2.0 \sans \bold \fontsize #0.2 "VRRROOOM!"
  } c''8 d''8 e''8 f''8\fff | % m.9 (VRRROOOM!)
  g''8\fff^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.990 0.960 0.860) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "0:36"
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \path #0.42 #'((moveto 1.500 3.200) (lineto 3.900 -2.600) (lineto 6.000 2.600) (lineto 8.400 -3.200) (lineto 10.800 2.000) (lineto 13.000 -3.600) (lineto 15.800 -3.600))
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 1.780 3.480) (lineto 4.180 -2.320) (lineto 6.280 2.880) (lineto 8.680 -2.920) (lineto 11.080 2.280) (lineto 13.280 -3.320) (lineto 16.080 -3.320))
    \combine
    \translate #'(3.240 . 2.660) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-6.0 \sans \bold \fontsize #0.0 "SCREEECH!"
    \translate #'(3.000 . 2.900) \with-color #(rgb-color 0.900 0.220 0.270) \rotate #-6.0 \sans \bold \fontsize #0.0 "SCREEECH!"
  } f''8 e''8 d''8 c''8 b'8 a'8\sfz r8 | % m.10 (SCREEECH!)
  r8^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 1.000 0.840 0.040) \sans \bold \fontsize #-2.6 "0:40"
    \combine
    \translate #'(2.200 . -2.900) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.340 #0.18 ##t
    \combine
    \translate #'(4.700 . -2.050) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.340 #0.18 ##t
    \combine
    \translate #'(7.200 . -2.900) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.340 #0.18 ##t
    \combine
    \translate #'(9.700 . -2.050) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.340 #0.18 ##t
    \combine
    \translate #'(12.200 . -2.900) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.340 #0.18 ##t
    \combine
    \translate #'(14.700 . -2.050) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.340 #0.18 ##t
    \combine
    \translate #'(2.040 . 1.860) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-1.3 "SHHH... TIP-TOE"
    \translate #'(1.800 . 2.100) \with-color #(rgb-color 0.840 0.930 0.990) \sans \bold \fontsize #-1.3 "SHHH... TIP-TOE"
  } c'8\pp r8 d'8 r8 e'8 r8 c'8 | % m.11 (SHHH... TIP-TOE)
  fis'8\p^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.150 0.720 0.440) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "0:44"
    \combine
    \combine
    \translate #'(2.840 . 0.460) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-10.0 \sans \bold \fontsize #3.8 "?"
    \translate #'(2.600 . 0.700) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #-10.0 \sans \bold \fontsize #3.8 "?"
    \combine
    \combine
    \translate #'(7.040 . -1.140) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #9.0 \sans \bold \fontsize #3.8 "?"
    \translate #'(6.800 . -0.900) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #9.0 \sans \bold \fontsize #3.8 "?"
    \combine
    \combine
    \translate #'(11.240 . 0.860) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-7.0 \sans \bold \fontsize #3.8 "?"
    \translate #'(11.000 . 1.100) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #-7.0 \sans \bold \fontsize #3.8 "?"
    \combine
    \translate #'(7.440 . -3.440) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #4.0 \sans \bold \fontsize #-0.8 "HEH-HEH!"
    \translate #'(7.200 . -3.200) \with-color #(rgb-color 1.000 1.000 1.000) \rotate #4.0 \sans \bold \fontsize #-0.8 "HEH-HEH!"
  } r8 gis'8 ais'8 r8 cis''8 dis''4\mf | % m.12 (? ? ? HEH-HEH!)
  bes'8->\f^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "0:48"
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((2.240 . -0.740) (7.440 . 1.860) (7.040 . -2.440))
    \combine
    \with-color #(rgb-color 1.000 0.420 0.000) \polygon #'((2.000 . -0.500) (7.200 . 2.100) (6.800 . -2.200))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.18 #'((moveto 2.000 -0.500) (lineto 7.200 2.100) (lineto 6.800 -2.200) (closepath))
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((9.440 . -0.040) (15.440 . 2.360) (14.940 . -2.640))
    \combine
    \with-color #(rgb-color 0.860 0.080 0.460) \polygon #'((9.200 . 0.200) (15.200 . 2.600) (14.700 . -2.400))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.18 #'((moveto 9.200 0.200) (lineto 15.200 2.600) (lineto 14.700 -2.400) (closepath))
    \combine
    \combine
    \translate #'(2.240 . 2.360) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #5.0 \sans \bold \fontsize #0.2 "QUACK!"
    \translate #'(2.000 . 2.600) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #5.0 \sans \bold \fontsize #0.2 "QUACK!"
    \combine
    \translate #'(9.040 . -3.440) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-4.0 \sans \bold \fontsize #0.4 "HONK!"
    \translate #'(8.800 . -3.200) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #-4.0 \sans \bold \fontsize #0.4 "HONK!"
  } r8 aes'8-> r8 g'4->\ff r4 | % m.13 (QUACK-HONK!)
  d'4\mp\<^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.480 0.180 0.740) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.860 0.080 0.460) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.860 0.080 0.460) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.860 0.080 0.460) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 1.000 0.840 0.040) \sans \bold \fontsize #-2.6 "0:52"
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \path #0.46 #'((moveto 1.500 -2.100) (curveto 5.000 -3.200 8.800 3.400 16.200 2.000))
    \combine
    \with-color #(rgb-color 0.860 0.080 0.460) \path #0.24 #'((moveto 1.500 -1.400) (curveto 5.000 -2.500 8.800 4.100 16.200 2.700))
    \combine
    \translate #'(2.240 . 2.460) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #4.0 \sans \bold \fontsize #-1.2 "PRRRR-MEOW~"
    \translate #'(2.000 . 2.700) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #4.0 \sans \bold \fontsize #-1.2 "PRRRR-MEOW~"
  } e'8 f'8 g'8 a'8 b'8 c''8\f | % m.14 (PRRRR-MEOW~)
  cis''16\f^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.860 0.080 0.460) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "0:56"
    \combine
    \with-color #(rgb-color 0.150 0.720 0.440) \path #0.38 #'((moveto 1.500 0.800) (lineto 2.112 3.294) (lineto 2.725 2.709) (lineto 3.337 -0.233) (lineto 3.950 -1.900) (lineto 4.562 -0.233) (lineto 5.175 2.709) (lineto 5.787 3.294) (lineto 6.400 0.800) (lineto 7.012 -1.694) (lineto 7.625 -1.109) (lineto 8.238 1.833) (lineto 8.850 3.500) (lineto 9.462 1.833) (lineto 10.075 -1.109) (lineto 10.688 -1.694) (lineto 11.300 0.800) (lineto 11.912 3.294) (lineto 12.525 2.709) (lineto 13.137 -0.233) (lineto 13.750 -1.900) (lineto 14.362 -0.233) (lineto 14.975 2.709) (lineto 15.588 3.294) (lineto 16.200 0.800))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \path #0.20 #'((moveto 1.500 0.350) (lineto 2.112 2.844) (lineto 2.725 2.259) (lineto 3.337 -0.683) (lineto 3.950 -2.350) (lineto 4.562 -0.683) (lineto 5.175 2.259) (lineto 5.787 2.844) (lineto 6.400 0.350) (lineto 7.012 -2.144) (lineto 7.625 -1.559) (lineto 8.238 1.383) (lineto 8.850 3.050) (lineto 9.462 1.383) (lineto 10.075 -1.559) (lineto 10.688 -2.144) (lineto 11.300 0.350) (lineto 11.912 2.844) (lineto 12.525 2.259) (lineto 13.137 -0.683) (lineto 13.750 -2.350) (lineto 14.362 -0.683) (lineto 14.975 2.259) (lineto 15.588 2.844) (lineto 16.200 0.350))
    \combine
    \translate #'(2.440 . -3.440) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-4.0 \sans \bold \fontsize #-0.5 "HA-HA-HAAA!"
    \translate #'(2.200 . -3.200) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #-4.0 \sans \bold \fontsize #-0.5 "HA-HA-HAAA!"
  } d''16 dis''16 e''16 f''16 fis''16 g''16 gis''16 a''8\ff r8 a''4\sfz | % m.15 (HA-HA-HAAA!)
  e'4\pp^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.990 0.960 0.860) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "1:00"
    \combine
    \translate #'(4.600 . -0.500) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #2.000 #0.18 ##t
    \combine
    \translate #'(4.600 . -0.500) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #2.000 #0.18 ##f
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((15.289 . 1.441) (13.974 . 1.525) (14.535 . 3.079) (13.007 . 1.814) (12.268 . 2.968) (11.876 . 1.940) (10.442 . 2.268) (11.466 . 1.120) (9.302 . 0.774) (11.201 . 0.328) (10.678 . -0.563) (11.928 . -0.322) (12.114 . -1.883) (12.978 . -0.301) (14.219 . -1.248) (14.102 . -0.139) (15.535 . -0.052) (14.139 . 0.740))
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \polygon #'((14.939 . 1.791) (13.624 . 1.875) (14.185 . 3.429) (12.657 . 2.164) (11.918 . 3.318) (11.526 . 2.290) (10.092 . 2.618) (11.116 . 1.470) (8.952 . 1.124) (10.851 . 0.678) (10.328 . -0.213) (11.578 . 0.028) (11.764 . -1.533) (12.628 . 0.049) (13.869 . -0.898) (13.752 . 0.211) (15.185 . 0.298) (13.789 . 1.090))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 14.939 1.791) (lineto 13.624 1.875) (lineto 14.185 3.429) (lineto 12.657 2.164) (lineto 11.918 3.318) (lineto 11.526 2.290) (lineto 10.092 2.618) (lineto 11.116 1.470) (lineto 8.952 1.124) (lineto 10.851 0.678) (lineto 10.328 -0.213) (lineto 11.578 0.028) (lineto 11.764 -1.533) (lineto 12.628 0.049) (lineto 13.869 -0.898) (lineto 13.752 0.211) (lineto 15.185 0.298) (lineto 13.789 1.090) (closepath))
    \combine
    \translate #'(2.400 . -0.800) \with-color #(rgb-color 0.040 0.280 0.580) \sans \bold \fontsize #0.0 "PSST..."
    \combine
    \translate #'(9.840 . 0.560) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #6.0 \sans \bold \fontsize #0.3 "SNAP!"
    \translate #'(9.600 . 0.800) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #6.0 \sans \bold \fontsize #0.3 "SNAP!"
  } r4 r4 e''8\ff r8 | % m.16 (PSST... SNAP!)
  g''4.\p\>^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.480 0.180 0.740) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 1.000 0.840 0.040) \sans \bold \fontsize #-2.6 "1:04"
    \combine
    \with-color #(rgb-color 0.480 0.180 0.740) \path #0.45 #'((moveto 1.500 2.400) (curveto 5.300 3.200 10.300 0.900 16.100 1.900))
    \combine
    \with-color #(rgb-color 1.000 0.420 0.000) \path #0.20 #'((moveto 1.500 2.600) (lineto 4.600 2.100) (lineto 5.700 3.000) (lineto 9.000 1.900) (lineto 10.300 2.700) (lineto 13.300 1.300) (lineto 16.100 1.700))
    \combine
    \translate #'(3.040 . -2.840) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #3.0 \sans \bold \fontsize #0.2 "CREEEAK..."
    \translate #'(2.800 . -2.600) \with-color #(rgb-color 1.000 0.420 0.000) \rotate #3.0 \sans \bold \fontsize #0.2 "CREEEAK..."
  } fis''8 f''4. e''8\pp | % m.17 (CREEEAK...)
  a''8\sfz^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "1:08"
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((2.000 . 3.200) (8.000 . 3.200) (15.200 . -4.200) (9.200 . -4.200))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.18 #'((moveto 2.000 3.200) (lineto 8.000 3.200) (lineto 15.200 -4.200) (lineto 9.200 -4.200) (closepath))
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((13.081 . 3.813) (12.443 . 2.412) (11.281 . 2.743) (11.573 . 1.840) (9.808 . 1.449) (11.776 . 1.018) (10.886 . -0.113) (12.267 . 0.215) (12.842 . -0.694) (13.398 . 0.412) (15.139 . -0.478) (14.258 . 0.884) (15.422 . 1.272) (14.399 . 1.759) (15.229 . 2.966) (13.471 . 2.215))
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \polygon #'((12.731 . 4.163) (12.093 . 2.762) (10.931 . 3.093) (11.223 . 2.190) (9.458 . 1.799) (11.426 . 1.368) (10.536 . 0.237) (11.917 . 0.565) (12.492 . -0.344) (13.048 . 0.762) (14.789 . -0.128) (13.908 . 1.234) (15.072 . 1.622) (14.049 . 2.109) (14.879 . 3.316) (13.121 . 2.565))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 12.731 4.163) (lineto 12.093 2.762) (lineto 10.931 3.093) (lineto 11.223 2.190) (lineto 9.458 1.799) (lineto 11.426 1.368) (lineto 10.536 0.237) (lineto 11.917 0.565) (lineto 12.492 -0.344) (lineto 13.048 0.762) (lineto 14.789 -0.128) (lineto 13.908 1.234) (lineto 15.072 1.622) (lineto 14.049 2.109) (lineto 14.879 3.316) (lineto 13.121 2.565) (closepath))
    \combine
    \combine
    \translate #'(1.540 . 3.160) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #2.0 \sans \bold \fontsize #-1.0 "TRAP-DOOR!"
    \translate #'(1.300 . 3.400) \with-color #(rgb-color 0.900 0.220 0.270) \rotate #2.0 \sans \bold \fontsize #-1.0 "TRAP-DOOR!"
    \combine
    \translate #'(10.240 . 1.160) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-6.0 \sans \bold \fontsize #0.2 "GASP!"
    \translate #'(10.000 . 1.400) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #-6.0 \sans \bold \fontsize #0.2 "GASP!"
  } g''16 e''16 c''16 a'16 e'16 c'16 a8\ff r8 r4 | % m.18 (TRAP-DOOR! GASP!)
  c''4\ff->^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "1:12"
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((15.020 . 0.321) (11.730 . 0.454) (14.022 . 2.599) (11.037 . 1.573) (10.629 . 2.986) (9.266 . 1.788) (7.342 . 3.933) (7.806 . 1.212) (5.138 . 2.032) (6.157 . 0.584) (3.756 . 0.098) (6.710 . -0.663) (3.586 . -2.298) (6.989 . -1.840) (6.768 . -3.294) (8.541 . -2.460) (9.526 . -4.806) (10.181 . -2.122) (12.482 . -3.519) (12.034 . -1.868) (14.427 . -1.835) (12.048 . -0.566))
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \polygon #'((14.670 . 0.671) (11.380 . 0.804) (13.672 . 2.949) (10.687 . 1.923) (10.279 . 3.336) (8.916 . 2.138) (6.992 . 4.283) (7.456 . 1.562) (4.788 . 2.382) (5.807 . 0.934) (3.406 . 0.448) (6.360 . -0.313) (3.236 . -1.948) (6.639 . -1.490) (6.418 . -2.944) (8.191 . -2.110) (9.176 . -4.456) (9.831 . -1.772) (12.132 . -3.169) (11.684 . -1.518) (14.077 . -1.485) (11.698 . -0.216))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 14.670 0.671) (lineto 11.380 0.804) (lineto 13.672 2.949) (lineto 10.687 1.923) (lineto 10.279 3.336) (lineto 8.916 2.138) (lineto 6.992 4.283) (lineto 7.456 1.562) (lineto 4.788 2.382) (lineto 5.807 0.934) (lineto 3.406 0.448) (lineto 6.360 -0.313) (lineto 3.236 -1.948) (lineto 6.639 -1.490) (lineto 6.418 -2.944) (lineto 8.191 -2.110) (lineto 9.176 -4.456) (lineto 9.831 -1.772) (lineto 12.132 -3.169) (lineto 11.684 -1.518) (lineto 14.077 -1.485) (lineto 11.698 -0.216) (closepath))
    \combine
    \translate #'(5.640 . -0.840) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #6.0 \sans \bold \fontsize #3.0 "BAM!"
    \translate #'(5.400 . -0.600) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #6.0 \sans \bold \fontsize #3.0 "BAM!"
  } r4 r2 | % m.19 (BAM!)
  r4^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 1.000 0.840 0.040) \sans \bold \fontsize #-2.6 "1:16"
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((14.569 . 2.660) (11.436 . 1.579) (11.592 . 3.017) (10.061 . 1.968) (9.304 . 4.447) (8.699 . 1.658) (6.799 . 3.341) (7.063 . 1.700) (4.767 . 2.236) (6.791 . 0.585) (2.718 . 0.761) (6.039 . -0.266) (4.251 . -1.078) (6.335 . -1.269) (4.113 . -3.171) (7.617 . -1.770) (6.817 . -3.941) (8.566 . -2.696) (9.389 . -4.189) (10.009 . -2.180) (12.367 . -4.496) (11.391 . -1.990) (13.481 . -2.490) (12.439 . -1.258) (15.837 . -1.239) (12.125 . -0.237) (15.238 . 0.706) (12.600 . 0.848))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((14.219 . 3.010) (11.086 . 1.929) (11.242 . 3.367) (9.711 . 2.318) (8.954 . 4.797) (8.349 . 2.008) (6.449 . 3.691) (6.713 . 2.050) (4.417 . 2.586) (6.441 . 0.935) (2.368 . 1.111) (5.689 . 0.084) (3.901 . -0.728) (5.985 . -0.919) (3.763 . -2.821) (7.267 . -1.420) (6.467 . -3.591) (8.216 . -2.346) (9.039 . -3.839) (9.659 . -1.830) (12.017 . -4.146) (11.041 . -1.640) (13.131 . -2.140) (12.089 . -0.908) (15.487 . -0.889) (11.775 . 0.113) (14.888 . 1.056) (12.250 . 1.198))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 14.219 3.010) (lineto 11.086 1.929) (lineto 11.242 3.367) (lineto 9.711 2.318) (lineto 8.954 4.797) (lineto 8.349 2.008) (lineto 6.449 3.691) (lineto 6.713 2.050) (lineto 4.417 2.586) (lineto 6.441 0.935) (lineto 2.368 1.111) (lineto 5.689 0.084) (lineto 3.901 -0.728) (lineto 5.985 -0.919) (lineto 3.763 -2.821) (lineto 7.267 -1.420) (lineto 6.467 -3.591) (lineto 8.216 -2.346) (lineto 9.039 -3.839) (lineto 9.659 -1.830) (lineto 12.017 -4.146) (lineto 11.041 -1.640) (lineto 13.131 -2.140) (lineto 12.089 -0.908) (lineto 15.487 -0.889) (lineto 11.775 0.113) (lineto 14.888 1.056) (lineto 12.250 1.198) (closepath))
    \combine
    \translate #'(5.440 . -0.740) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-6.0 \sans \bold \fontsize #3.0 "POW!"
    \translate #'(5.200 . -0.500) \with-color #(rgb-color 0.900 0.220 0.270) \rotate #-6.0 \sans \bold \fontsize #3.0 "POW!"
  } g''4\ff-> r2 | % m.20 (POW!)
  d''8\ff->^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.990 0.960 0.860) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "1:20"
    \combine
    \combine
    \with-color #(rgb-color 1.000 0.420 0.000) \polygon #'((0.250 . -5.400) (11.800 . -5.400) (6.600 . 5.400) (0.250 . 5.400))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.18 #'((moveto 0.250 -5.400) (lineto 11.800 -5.400) (lineto 6.600 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \polygon #'((11.800 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (6.600 . 5.400))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.18 #'((moveto 11.800 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 6.600 5.400) (closepath))
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((7.848 . 2.937) (5.940 . 1.914) (5.423 . 3.219) (4.685 . 2.262) (3.322 . 2.697) (3.972 . 1.395) (1.658 . 1.317) (3.479 . 0.530) (2.800 . -0.324) (4.088 . -0.355) (3.990 . -1.933) (5.314 . -0.482) (6.401 . -1.639) (6.646 . -0.495) (8.065 . -0.520) (6.956 . 0.503) (9.108 . 1.192) (6.978 . 1.436))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((7.498 . 3.287) (5.590 . 2.264) (5.073 . 3.569) (4.335 . 2.612) (2.972 . 3.047) (3.622 . 1.745) (1.308 . 1.667) (3.129 . 0.880) (2.450 . 0.026) (3.738 . -0.005) (3.640 . -1.583) (4.964 . -0.132) (6.051 . -1.289) (6.296 . -0.145) (7.715 . -0.170) (6.606 . 0.853) (8.758 . 1.542) (6.628 . 1.786))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 7.498 3.287) (lineto 5.590 2.264) (lineto 5.073 3.569) (lineto 4.335 2.612) (lineto 2.972 3.047) (lineto 3.622 1.745) (lineto 1.308 1.667) (lineto 3.129 0.880) (lineto 2.450 0.026) (lineto 3.738 -0.005) (lineto 3.640 -1.583) (lineto 4.964 -0.132) (lineto 6.051 -1.289) (lineto 6.296 -0.145) (lineto 7.715 -0.170) (lineto 6.606 0.853) (lineto 8.758 1.542) (lineto 6.628 1.786) (closepath))
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((13.831 . 0.999) (12.864 . 0.130) (11.652 . 0.724) (11.941 . -0.610) (9.637 . -0.354) (11.283 . -1.398) (10.380 . -2.139) (11.624 . -2.365) (11.179 . -3.869) (12.817 . -2.646) (13.608 . -3.983) (14.119 . -2.856) (15.477 . -3.066) (14.685 . -1.929) (16.969 . -1.557) (14.892 . -1.017) (15.458 . -0.067) (14.195 . -0.168))
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \polygon #'((13.481 . 1.349) (12.514 . 0.480) (11.302 . 1.074) (11.591 . -0.260) (9.287 . -0.004) (10.933 . -1.048) (10.030 . -1.789) (11.274 . -2.015) (10.829 . -3.519) (12.467 . -2.296) (13.258 . -3.633) (13.769 . -2.506) (15.127 . -2.716) (14.335 . -1.579) (16.619 . -1.207) (14.542 . -0.667) (15.108 . 0.283) (13.845 . 0.182))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 13.481 1.349) (lineto 12.514 0.480) (lineto 11.302 1.074) (lineto 11.591 -0.260) (lineto 9.287 -0.004) (lineto 10.933 -1.048) (lineto 10.030 -1.789) (lineto 11.274 -2.015) (lineto 10.829 -3.519) (lineto 12.467 -2.296) (lineto 13.258 -3.633) (lineto 13.769 -2.506) (lineto 15.127 -2.716) (lineto 14.335 -1.579) (lineto 16.619 -1.207) (lineto 14.542 -0.667) (lineto 15.108 0.283) (lineto 13.845 0.182) (closepath))
    \combine
    \combine
    \translate #'(3.040 . 0.460) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #6.0 \sans \bold \fontsize #1.3 "BIFF!"
    \translate #'(2.800 . 0.700) \with-color #(rgb-color 0.040 0.280 0.580) \rotate #6.0 \sans \bold \fontsize #1.3 "BIFF!"
    \combine
    \translate #'(10.440 . -1.840) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-6.0 \sans \bold \fontsize #1.3 "SOCK!"
    \translate #'(10.200 . -1.600) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #-6.0 \sans \bold \fontsize #1.3 "SOCK!"
  } r8 r4 a'8\ff-> r8 r4 | % m.21 (BIFF! / SOCK!)
  f''16\ff^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.860 0.080 0.460) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "1:24"
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((2.500 . 3.900) (7.800 . 3.900) (5.800 . 0.100) (10.800 . 0.100) (7.300 . -4.600) (12.800 . 1.200) (8.700 . 1.200) (11.100 . 3.900))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((2.200 . 4.200) (7.500 . 4.200) (5.500 . 0.400) (10.500 . 0.400) (7.000 . -4.300) (12.500 . 1.500) (8.400 . 1.500) (10.800 . 4.200))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.18 #'((moveto 2.200 4.200) (lineto 7.500 4.200) (lineto 5.500 0.400) (lineto 10.500 0.400) (lineto 7.000 -4.300) (lineto 12.500 1.500) (lineto 8.400 1.500) (lineto 10.800 4.200) (closepath))
    \combine
    \translate #'(4.040 . -2.340) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #8.0 \sans \bold \fontsize #1.8 "ZLONK!"
    \translate #'(3.800 . -2.100) \with-color #(rgb-color 1.000 1.000 1.000) \rotate #8.0 \sans \bold \fontsize #1.8 "ZLONK!"
  } g''16 a''16 b''16 c'''4\sfz r2 | % m.22 (ZLONK!)
  c'8\ff->^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.990 0.960 0.860) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 1.000 0.420 0.000) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "1:28"
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((6.786 . 2.799) (5.450 . 1.877) (4.619 . 3.501) (4.311 . 1.942) (3.058 . 2.176) (3.503 . 1.251) (1.547 . 0.825) (3.737 . 0.387) (2.687 . -0.754) (4.142 . -0.512) (4.536 . -1.558) (5.373 . -0.405) (6.889 . -1.720) (6.442 . -0.131) (7.756 . -0.042) (6.953 . 0.712) (8.524 . 1.616) (6.304 . 1.455))
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \polygon #'((6.436 . 3.149) (5.100 . 2.227) (4.269 . 3.851) (3.961 . 2.292) (2.708 . 2.526) (3.153 . 1.601) (1.197 . 1.175) (3.387 . 0.737) (2.337 . -0.404) (3.792 . -0.162) (4.186 . -1.208) (5.023 . -0.055) (6.539 . -1.370) (6.092 . 0.219) (7.406 . 0.308) (6.603 . 1.062) (8.174 . 1.966) (5.954 . 1.805))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 6.436 3.149) (lineto 5.100 2.227) (lineto 4.269 3.851) (lineto 3.961 2.292) (lineto 2.708 2.526) (lineto 3.153 1.601) (lineto 1.197 1.175) (lineto 3.387 0.737) (lineto 2.337 -0.404) (lineto 3.792 -0.162) (lineto 4.186 -1.208) (lineto 5.023 -0.055) (lineto 6.539 -1.370) (lineto 6.092 0.219) (lineto 7.406 0.308) (lineto 6.603 1.062) (lineto 8.174 1.966) (lineto 5.954 1.805) (closepath))
    \combine
    \combine
    \translate #'(1.740 . 0.560) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #7.0 \sans \bold \fontsize #-0.5 "THWACK!"
    \translate #'(1.500 . 0.800) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #7.0 \sans \bold \fontsize #-0.5 "THWACK!"
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.34 #'((moveto 9.800 -0.500) (lineto 10.025 1.338) (lineto 10.250 2.100) (lineto 10.475 1.338) (lineto 10.700 -0.500) (lineto 10.925 -2.338) (lineto 11.150 -3.100) (lineto 11.375 -2.338) (lineto 11.600 -0.500) (lineto 11.825 1.338) (lineto 12.050 2.100) (lineto 12.275 1.338) (lineto 12.500 -0.500) (lineto 12.725 -2.338) (lineto 12.950 -3.100) (lineto 13.175 -2.338) (lineto 13.400 -0.500) (lineto 13.625 1.338) (lineto 13.850 2.100) (lineto 14.075 1.338) (lineto 14.300 -0.500) (lineto 14.525 -2.338) (lineto 14.750 -3.100) (lineto 14.975 -2.338) (lineto 15.200 -0.500) (lineto 15.425 1.338) (lineto 15.650 2.100) (lineto 15.875 1.338) (lineto 16.100 -0.500))
    \combine
    \translate #'(9.440 . 2.460) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-5.0 \sans \bold \fontsize #0.2 "BOING!"
    \translate #'(9.200 . 2.700) \with-color #(rgb-color 1.000 0.420 0.000) \rotate #-5.0 \sans \bold \fontsize #0.2 "BOING!"
  } r8 e'8\mf g'8 c''8 e''8 g''4 | % m.23 (THWACK! + BOING!)
  d'8->\ff^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 1.000 0.420 0.000) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "1:32"
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.40 #'((moveto 1.500 3.800) (lineto 3.500 0.600) (lineto 5.500 3.800) (lineto 7.500 0.600) (lineto 9.500 3.800) (lineto 11.500 0.600) (lineto 13.500 3.800) (lineto 15.800 0.600))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \path #0.40 #'((moveto 1.500 -3.800) (lineto 3.500 -0.600) (lineto 5.500 -3.800) (lineto 7.500 -0.600) (lineto 9.500 -3.800) (lineto 11.500 -0.600) (lineto 13.500 -3.800) (lineto 15.800 -0.600))
    \combine
    \translate #'(4.040 . -0.740) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-3.0 \sans \bold \fontsize #1.4 "CRUNCH!"
    \translate #'(3.800 . -0.500) \with-color #(rgb-color 0.900 0.220 0.270) \rotate #-3.0 \sans \bold \fontsize #1.4 "CRUNCH!"
  } cis'8-> d'8-> dis'8-> e'4->\fff r4 | % m.24 (CRUNCH!)
  a'4\ff^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.150 0.720 0.440) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "1:36"
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((7.686 . 3.341) (7.976 . 1.346) (4.920 . 2.989) (6.970 . 0.898) (4.766 . 0.936) (6.446 . 0.072) (3.457 . -0.783) (7.152 . -0.687) (4.962 . -2.380) (7.382 . -1.652) (7.137 . -3.220) (8.725 . -1.680) (9.497 . -4.356) (9.887 . -1.756) (11.534 . -2.886) (11.090 . -1.444) (14.013 . -2.164) (11.224 . -0.516) (14.559 . -0.295) (11.941 . 0.309) (13.523 . 1.345) (11.017 . 0.989) (12.901 . 3.349) (10.160 . 1.542) (10.007 . 3.237) (8.990 . 1.939))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((7.336 . 3.691) (7.626 . 1.696) (4.570 . 3.339) (6.620 . 1.248) (4.416 . 1.286) (6.096 . 0.422) (3.107 . -0.433) (6.802 . -0.337) (4.612 . -2.030) (7.032 . -1.302) (6.787 . -2.870) (8.375 . -1.330) (9.147 . -4.006) (9.537 . -1.406) (11.184 . -2.536) (10.740 . -1.094) (13.663 . -1.814) (10.874 . -0.166) (14.209 . 0.055) (11.591 . 0.659) (13.173 . 1.695) (10.667 . 1.339) (12.551 . 3.699) (9.810 . 1.892) (9.657 . 3.587) (8.640 . 2.289))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 7.336 3.691) (lineto 7.626 1.696) (lineto 4.570 3.339) (lineto 6.620 1.248) (lineto 4.416 1.286) (lineto 6.096 0.422) (lineto 3.107 -0.433) (lineto 6.802 -0.337) (lineto 4.612 -2.030) (lineto 7.032 -1.302) (lineto 6.787 -2.870) (lineto 8.375 -1.330) (lineto 9.147 -4.006) (lineto 9.537 -1.406) (lineto 11.184 -2.536) (lineto 10.740 -1.094) (lineto 13.663 -1.814) (lineto 10.874 -0.166) (lineto 14.209 0.055) (lineto 11.591 0.659) (lineto 13.173 1.695) (lineto 10.667 1.339) (lineto 12.551 3.699) (lineto 9.810 1.892) (lineto 9.657 3.587) (lineto 8.640 2.289) (closepath))
    \combine
    \translate #'(4.400 . -3.100) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.650 #0.18 ##t
    \combine
    \translate #'(13.200 . -3.400) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.780 #0.18 ##t
    \combine
    \translate #'(4.740 . -0.540) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #4.0 \sans \bold \fontsize #2.0 "SPLAT!"
    \translate #'(4.500 . -0.300) \with-color #(rgb-color 0.860 0.080 0.460) \rotate #4.0 \sans \bold \fontsize #2.0 "SPLAT!"
  } f'8 d'8 c'4\sfz r4 | % m.25 (SPLAT!)
  e''16\ff^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 1.000 0.840 0.040) \sans \bold \fontsize #-2.6 "1:40"
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \path #0.44 #'((moveto 2.000 3.800) (lineto 5.000 1.100) (lineto 3.500 0.700) (lineto 7.000 -3.000))
    \combine
    \with-color #(rgb-color 0.150 0.720 0.440) \path #0.44 #'((moveto 9.900 3.800) (lineto 12.800 0.900) (lineto 11.200 0.500) (lineto 15.000 -3.400))
    \combine
    \combine
    \translate #'(2.240 . -2.640) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #8.0 \sans \bold \fontsize #1.4 "ZAP!"
    \translate #'(2.000 . -2.400) \with-color #(rgb-color 0.900 0.220 0.270) \rotate #8.0 \sans \bold \fontsize #1.4 "ZAP!"
    \combine
    \translate #'(10.040 . -2.640) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-6.0 \sans \bold \fontsize #1.3 "TZZZ!"
    \translate #'(9.800 . -2.400) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #-6.0 \sans \bold \fontsize #1.3 "TZZZ!"
  } d''16 e''16 f''16 g''4-> r16 c'''16 b''16 a''16 g''4-> | % m.26 (ZAP! TZZZ!)
  g''4\fff->^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "1:44"
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((3.929 . 3.006) (3.972 . 1.915) (1.821 . 2.240) (3.788 . 1.043) (1.770 . 0.420) (3.509 . 0.132) (2.982 . -0.964) (4.588 . -0.295) (4.696 . -2.286) (5.629 . -0.525) (6.781 . -1.322) (6.750 . -0.232) (8.823 . -0.518) (6.901 . 0.659) (9.005 . 1.289) (7.178 . 1.563) (7.676 . 2.632) (6.127 . 2.018) (6.007 . 3.998) (5.076 . 2.196))
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \polygon #'((3.579 . 3.356) (3.622 . 2.265) (1.471 . 2.590) (3.438 . 1.393) (1.420 . 0.770) (3.159 . 0.482) (2.632 . -0.614) (4.238 . 0.055) (4.346 . -1.936) (5.279 . -0.175) (6.431 . -0.972) (6.400 . 0.118) (8.473 . -0.168) (6.551 . 1.009) (8.655 . 1.639) (6.828 . 1.913) (7.326 . 2.982) (5.777 . 2.368) (5.657 . 4.348) (4.726 . 2.546))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 3.579 3.356) (lineto 3.622 2.265) (lineto 1.471 2.590) (lineto 3.438 1.393) (lineto 1.420 0.770) (lineto 3.159 0.482) (lineto 2.632 -0.614) (lineto 4.238 0.055) (lineto 4.346 -1.936) (lineto 5.279 -0.175) (lineto 6.431 -0.972) (lineto 6.400 0.118) (lineto 8.473 -0.168) (lineto 6.551 1.009) (lineto 8.655 1.639) (lineto 6.828 1.913) (lineto 7.326 2.982) (lineto 5.777 2.368) (lineto 5.657 4.348) (lineto 4.726 2.546) (closepath))
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((9.566 . 0.839) (10.934 . -0.709) (9.448 . -0.890) (10.581 . -1.495) (8.914 . -2.470) (11.314 . -2.098) (10.414 . -3.658) (11.878 . -2.843) (12.393 . -3.882) (12.950 . -2.619) (14.621 . -4.109) (13.838 . -2.295) (15.385 . -2.474) (14.520 . -1.642) (16.382 . -1.069) (14.004 . -0.902) (15.504 . 0.437) (13.731 . -0.075) (13.611 . 1.007) (12.632 . -0.018) (11.572 . 1.752) (11.679 . -0.189))
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \polygon #'((9.216 . 1.189) (10.584 . -0.359) (9.098 . -0.540) (10.231 . -1.145) (8.564 . -2.120) (10.964 . -1.748) (10.064 . -3.308) (11.528 . -2.493) (12.043 . -3.532) (12.600 . -2.269) (14.271 . -3.759) (13.488 . -1.945) (15.035 . -2.124) (14.170 . -1.292) (16.032 . -0.719) (13.654 . -0.552) (15.154 . 0.787) (13.381 . 0.275) (13.261 . 1.357) (12.282 . 0.332) (11.222 . 2.102) (11.329 . 0.161))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 9.216 1.189) (lineto 10.584 -0.359) (lineto 9.098 -0.540) (lineto 10.231 -1.145) (lineto 8.564 -2.120) (lineto 10.964 -1.748) (lineto 10.064 -3.308) (lineto 11.528 -2.493) (lineto 12.043 -3.532) (lineto 12.600 -2.269) (lineto 14.271 -3.759) (lineto 13.488 -1.945) (lineto 15.035 -2.124) (lineto 14.170 -1.292) (lineto 16.032 -0.719) (lineto 13.654 -0.552) (lineto 15.154 0.787) (lineto 13.381 0.275) (lineto 13.261 1.357) (lineto 12.282 0.332) (lineto 11.222 2.102) (lineto 11.329 0.161) (closepath))
    \combine
    \combine
    \translate #'(2.440 . 0.560) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #7.0 \sans \bold \fontsize #0.5 "WHAM!"
    \translate #'(2.200 . 0.800) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #7.0 \sans \bold \fontsize #0.5 "WHAM!"
    \combine
    \translate #'(9.040 . -1.740) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-6.0 \sans \bold \fontsize #0.0 "KRAKK!"
    \translate #'(8.800 . -1.500) \with-color #(rgb-color 1.000 1.000 1.000) \rotate #-6.0 \sans \bold \fontsize #0.0 "KRAKK!"
  } r8 e'8\fff-> c''4-> r4 | % m.27 (WHAM! / KRAKK!)
  c'''4\ffff->^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "1:48"
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \path #0.16 #'((moveto 1.10 -3.15) (lineto 5.20 -3.15))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \path #0.16 #'((moveto 2.20 -2.10) (lineto 6.10 -2.10))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \path #0.16 #'((moveto 1.10 -1.05) (lineto 7.00 -1.05))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \path #0.16 #'((moveto 2.20 0.00) (lineto 5.20 0.00))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \path #0.16 #'((moveto 1.10 1.05) (lineto 6.10 1.05))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \path #0.16 #'((moveto 2.20 2.10) (lineto 7.00 2.10))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \path #0.16 #'((moveto 1.10 3.15) (lineto 5.20 3.15))
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((3.444 . 2.295) (6.597 . 0.416) (2.819 . 0.528) (5.454 . -0.343) (3.475 . -1.119) (6.380 . -1.164) (3.097 . -3.120) (6.953 . -1.940) (6.128 . -3.547) (7.888 . -2.686) (7.968 . -4.921) (9.342 . -2.330) (10.660 . -4.798) (10.819 . -2.732) (12.610 . -3.621) (11.662 . -1.899) (15.595 . -3.147) (12.405 . -1.200) (15.084 . -1.120) (13.193 . -0.357) (16.086 . 0.531) (12.094 . 0.402) (15.124 . 2.208) (12.058 . 1.446) (12.590 . 2.865) (10.639 . 1.709) (10.835 . 4.563) (9.358 . 1.812) (8.206 . 3.535) (7.874 . 2.043) (5.626 . 3.386) (7.251 . 1.056))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((3.094 . 2.645) (6.247 . 0.766) (2.469 . 0.878) (5.104 . 0.007) (3.125 . -0.769) (6.030 . -0.814) (2.747 . -2.770) (6.603 . -1.590) (5.778 . -3.197) (7.538 . -2.336) (7.618 . -4.571) (8.992 . -1.980) (10.310 . -4.448) (10.469 . -2.382) (12.260 . -3.271) (11.312 . -1.549) (15.245 . -2.797) (12.055 . -0.850) (14.734 . -0.770) (12.843 . -0.007) (15.736 . 0.881) (11.744 . 0.752) (14.774 . 2.558) (11.708 . 1.796) (12.240 . 3.215) (10.289 . 2.059) (10.485 . 4.913) (9.008 . 2.162) (7.856 . 3.885) (7.524 . 2.393) (5.276 . 3.736) (6.901 . 1.406))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 3.094 2.645) (lineto 6.247 0.766) (lineto 2.469 0.878) (lineto 5.104 0.007) (lineto 3.125 -0.769) (lineto 6.030 -0.814) (lineto 2.747 -2.770) (lineto 6.603 -1.590) (lineto 5.778 -3.197) (lineto 7.538 -2.336) (lineto 7.618 -4.571) (lineto 8.992 -1.980) (lineto 10.310 -4.448) (lineto 10.469 -2.382) (lineto 12.260 -3.271) (lineto 11.312 -1.549) (lineto 15.245 -2.797) (lineto 12.055 -0.850) (lineto 14.734 -0.770) (lineto 12.843 -0.007) (lineto 15.736 0.881) (lineto 11.744 0.752) (lineto 14.774 2.558) (lineto 11.708 1.796) (lineto 12.240 3.215) (lineto 10.289 2.059) (lineto 10.485 4.913) (lineto 9.008 2.162) (lineto 7.856 3.885) (lineto 7.524 2.393) (lineto 5.276 3.736) (lineto 6.901 1.406) (closepath))
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((5.671 . 0.280) (6.717 . -0.368) (4.892 . -1.179) (7.570 . -1.051) (6.228 . -2.475) (8.028 . -1.914) (8.380 . -2.865) (9.373 . -1.863) (10.682 . -3.533) (10.527 . -1.678) (12.095 . -2.143) (11.673 . -1.223) (13.751 . -1.104) (11.414 . -0.336) (13.733 . 0.465) (11.644 . 0.554) (12.037 . 1.479) (10.488 . 0.996) (10.584 . 2.851) (9.327 . 1.161) (8.302 . 2.154) (7.979 . 1.196) (6.168 . 1.729) (7.549 . 0.327))
    \combine
    \with-color #(rgb-color 1.000 0.420 0.000) \polygon #'((5.321 . 0.630) (6.367 . -0.018) (4.542 . -0.829) (7.220 . -0.701) (5.878 . -2.125) (7.678 . -1.564) (8.030 . -2.515) (9.023 . -1.513) (10.332 . -3.183) (10.177 . -1.328) (11.745 . -1.793) (11.323 . -0.873) (13.401 . -0.754) (11.064 . 0.014) (13.383 . 0.815) (11.294 . 0.904) (11.687 . 1.829) (10.138 . 1.346) (10.234 . 3.201) (8.977 . 1.511) (7.952 . 2.504) (7.629 . 1.546) (5.818 . 2.079) (7.199 . 0.677))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 5.321 0.630) (lineto 6.367 -0.018) (lineto 4.542 -0.829) (lineto 7.220 -0.701) (lineto 5.878 -2.125) (lineto 7.678 -1.564) (lineto 8.030 -2.515) (lineto 9.023 -1.513) (lineto 10.332 -3.183) (lineto 10.177 -1.328) (lineto 11.745 -1.793) (lineto 11.323 -0.873) (lineto 13.401 -0.754) (lineto 11.064 0.014) (lineto 13.383 0.815) (lineto 11.294 0.904) (lineto 11.687 1.829) (lineto 10.138 1.346) (lineto 10.234 3.201) (lineto 8.977 1.511) (lineto 7.952 2.504) (lineto 7.629 1.546) (lineto 5.818 2.079) (lineto 7.199 0.677) (closepath))
    \combine
    \translate #'(2.440 . -0.640) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-3.0 \sans \bold \fontsize #-0.5 "KA-POWWW!!"
    \translate #'(2.200 . -0.400) \with-color #(rgb-color 0.900 0.220 0.270) \rotate #-3.0 \sans \bold \fontsize #-0.5 "KA-POWWW!!"
  } c'''8-> b''8-> c'''2->\sfz | % m.28 (KA-POWWW!!)
  r1^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 1.000 0.840 0.040) \sans \bold \fontsize #-2.6 "1:52"
    \combine
    \combine
    \translate #'(2.040 . 1.060) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.0 "SAME BAT-TIME..."
    \translate #'(1.800 . 1.300) \with-color #(rgb-color 1.000 0.840 0.040) \sans \bold \fontsize #-2.0 "SAME BAT-TIME..."
    \combine
    \translate #'(1.540 . -1.940) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.5 "SAME BAT-CHANNEL..."
    \translate #'(1.300 . -1.700) \with-color #(rgb-color 0.840 0.930 0.990) \sans \bold \fontsize #-2.5 "SAME BAT-CHANNEL..."
  } | % m.29 (SAME BAT-TIME...)
  e''4-.\mp^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.990 0.960 0.860) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "1:56"
    \combine
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \polygon #'((3.500 . -3.400) (4.600 . -3.400) (4.600 . 3.400) (3.500 . 3.400))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.18 #'((moveto 3.500 -3.400) (lineto 4.600 -3.400) (lineto 4.600 3.400) (lineto 3.500 3.400) (closepath))
    \combine
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \polygon #'((12.000 . -3.400) (13.100 . -3.400) (13.100 . 3.400) (12.000 . 3.400))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.18 #'((moveto 12.000 -3.400) (lineto 13.100 -3.400) (lineto 13.100 3.400) (lineto 12.000 3.400) (closepath))
    \combine
    \translate #'(1.600 . 1.700) \with-color #(rgb-color 0.040 0.280 0.580) \sans \bold \fontsize #0.4 "TICK..."
    \translate #'(9.800 . -1.900) \with-color #(rgb-color 0.900 0.220 0.270) \sans \bold \fontsize #0.4 "TOCK..."
  } r4 e'4-.\mp r4 | % m.30 (TICK... TOCK...)
  c'8\mf^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 1.000 0.420 0.000) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "2:00"
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.32 #'((moveto 1.500 -1.200) (lineto 2.530 -3.020) (lineto 3.560 -0.440) (lineto 4.590 -2.260) (lineto 5.620 0.320) (lineto 6.650 -1.500) (lineto 7.680 1.080) (lineto 8.710 -0.740) (lineto 9.740 1.840) (lineto 10.770 0.020) (lineto 11.800 2.600) (lineto 12.830 0.780) (lineto 13.860 3.360) (lineto 14.890 1.540) (lineto 15.920 4.120))
    \combine
    \translate #'(3.440 . 2.760) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #5.0 \sans \bold \fontsize #0.8 "ZZZZ-SAW!"
    \translate #'(3.200 . 3.000) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #5.0 \sans \bold \fontsize #0.8 "ZZZZ-SAW!"
  } cis'8 d'8 dis'8 e'8 f'8 fis'8 g'8\f | % m.31 (ZZZZ-SAW!)
  g'8\mf^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 1.000 0.840 0.040) \sans \bold \fontsize #-2.6 "2:04"
    \combine
    \translate #'(2.600 . -3.100) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.420 #0.18 ##t
    \combine
    \translate #'(4.750 . -2.100) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.700 #0.18 ##t
    \combine
    \translate #'(6.900 . -1.100) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.980 #0.18 ##t
    \combine
    \translate #'(9.050 . -0.100) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.420 #0.18 ##t
    \combine
    \translate #'(11.200 . 0.900) \with-color #(rgb-color 0.150 0.720 0.440) \draw-circle #0.700 #0.18 ##t
    \combine
    \translate #'(13.350 . 1.900) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #0.980 #0.18 ##t
    \combine
    \translate #'(3.640 . -2.940) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #3.0 \sans \bold \fontsize #0.7 "GLUG-GLUG"
    \translate #'(3.400 . -2.700) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #3.0 \sans \bold \fontsize #0.7 "GLUG-GLUG"
  } a'8 b'8 c''8 d''8 e''8 f''8 g''8\f | % m.32 (GLUG-GLUG)
  a''8\ff^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.860 0.080 0.460) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "2:08"
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \path #0.32 #'((moveto 1.500 2.800) (lineto 1.929 4.050) (lineto 2.359 3.484) (lineto 2.788 1.924) (lineto 3.218 1.636) (lineto 3.647 3.039) (lineto 4.076 4.094) (lineto 4.506 3.270) (lineto 4.935 1.763) (lineto 5.365 1.763) (lineto 5.794 3.270) (lineto 6.224 4.094) (lineto 6.653 3.039) (lineto 7.082 1.636) (lineto 7.512 1.924) (lineto 7.941 3.484) (lineto 8.371 4.050) (lineto 8.800 2.800) (lineto 9.229 1.550) (lineto 9.659 2.116) (lineto 10.088 3.676) (lineto 10.518 3.964) (lineto 10.947 2.561) (lineto 11.376 1.506) (lineto 11.806 2.330) (lineto 12.235 3.837) (lineto 12.665 3.837) (lineto 13.094 2.330) (lineto 13.524 1.506) (lineto 13.953 2.561) (lineto 14.382 3.964) (lineto 14.812 3.676) (lineto 15.241 2.116) (lineto 15.671 1.550) (lineto 16.100 2.800))
    \combine
    \translate #'(4.440 . -2.440) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-4.0 \sans \bold \fontsize #1.8 "AIEEEE!"
    \translate #'(4.200 . -2.200) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #-4.0 \sans \bold \fontsize #1.8 "AIEEEE!"
  } b''8 c'''8 b''8 a''8 b''8 c'''4\fff | % m.33 (AIEEEE!)
  g''8-.\f^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "2:12"
    \combine
    \translate #'(2.000 . 1.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.400 #0.18 ##t
    \combine
    \translate #'(4.100 . 0.400) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.400 #0.18 ##t
    \combine
    \translate #'(6.200 . 1.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.400 #0.18 ##t
    \combine
    \translate #'(8.300 . 0.400) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.400 #0.18 ##t
    \combine
    \translate #'(10.400 . 1.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.400 #0.18 ##t
    \combine
    \translate #'(12.500 . 0.400) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.400 #0.18 ##t
    \combine
    \translate #'(14.600 . 1.800) \with-color #(rgb-color 0.900 0.220 0.270) \draw-circle #0.400 #0.18 ##t
    \combine
    \translate #'(1.640 . -2.940) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #2.0 \sans \bold \fontsize #-1.9 "BEEP-BEEP-BEEP!"
    \translate #'(1.400 . -2.700) \with-color #(rgb-color 0.040 0.280 0.580) \rotate #2.0 \sans \bold \fontsize #-1.9 "BEEP-BEEP-BEEP!"
  } r8 g''16-. r16 g''16-. r16 g''16-. g''16-. g''16-. g''16-. g''4\ff | % m.34 (BEEP-BEEP-BEEP!)
  e'8\f^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "2:16"
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.46 #'((moveto 1.700 -2.500) (curveto 6.000 4.200 11.600 4.200 16.100 -2.500))
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((6.200 . 1.649) (8.089 . 1.424) (7.680 . 0.499) (8.740 . 0.846) (9.391 . -0.240) (9.642 . 1.126) (11.226 . 0.513) (10.462 . 1.533) (11.443 . 2.006) (10.202 . 2.272) (11.052 . 3.598) (9.501 . 2.710) (8.945 . 3.630) (8.510 . 2.794) (7.099 . 3.171) (8.135 . 2.095))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((5.850 . 1.999) (7.739 . 1.774) (7.330 . 0.849) (8.390 . 1.196) (9.041 . 0.110) (9.292 . 1.476) (10.876 . 0.863) (10.112 . 1.883) (11.093 . 2.356) (9.852 . 2.622) (10.702 . 3.948) (9.151 . 3.060) (8.595 . 3.980) (8.160 . 3.144) (6.749 . 3.521) (7.785 . 2.445))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 5.850 1.999) (lineto 7.739 1.774) (lineto 7.330 0.849) (lineto 8.390 1.196) (lineto 9.041 0.110) (lineto 9.292 1.476) (lineto 10.876 0.863) (lineto 10.112 1.883) (lineto 11.093 2.356) (lineto 9.852 2.622) (lineto 10.702 3.948) (lineto 9.151 3.060) (lineto 8.595 3.980) (lineto 8.160 3.144) (lineto 6.749 3.521) (lineto 7.785 2.445) (closepath))
    \combine
    \translate #'(2.640 . -2.540) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #3.0 \sans \bold \fontsize #-0.6 "SHING! ZING!"
    \translate #'(2.400 . -2.300) \with-color #(rgb-color 0.900 0.220 0.270) \rotate #3.0 \sans \bold \fontsize #-0.6 "SHING! ZING!"
  } g'8 b'8 e''8 g''8 e''8 b'8 g'8 | % m.35 (SHING! ZING!)
  f'4\mp\>^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.480 0.180 0.740) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.860 0.080 0.460) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.840 0.930 0.990) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 1.000 0.840 0.040) \sans \bold \fontsize #-2.6 "2:20"
    \combine
    \translate #'(3.800 . -1.000) \with-color #(rgb-color 1.000 1.000 1.000) \draw-circle #2.000 #0.18 ##t
    \combine
    \translate #'(7.800 . 0.600) \with-color #(rgb-color 0.840 0.930 0.990) \draw-circle #2.400 #0.18 ##t
    \combine
    \translate #'(12.200 . -0.400) \with-color #(rgb-color 1.000 1.000 1.000) \draw-circle #2.200 #0.18 ##t
    \combine
    \translate #'(7.800 . 0.600) \with-color #(rgb-color 0.070 0.070 0.090) \draw-circle #2.400 #0.18 ##f
    \combine
    \translate #'(1.840 . 2.260) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-3.0 \sans \bold \fontsize #-1.5 "PFFFT-SMOKE!"
    \translate #'(1.600 . 2.500) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #-3.0 \sans \bold \fontsize #-1.5 "PFFFT-SMOKE!"
  } e'4 d'4 c'4\pp | % m.36 (PFFFT-SMOKE!)
  c'16\pp\<^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.990 0.960 0.860) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "2:24"
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \path #0.56 #'((moveto 1.700 -4.000) (curveto 6.000 -3.400 9.200 1.700 15.900 4.200))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \path #0.22 #'((moveto 1.900 -3.600) (curveto 6.200 -3.000 9.400 2.100 16.100 4.600))
    \combine
    \translate #'(2.440 . 1.160) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #11.0 \sans \bold \fontsize #-0.5 "WHOOSH-UP!"
    \translate #'(2.200 . 1.400) \with-color #(rgb-color 0.040 0.280 0.580) \rotate #11.0 \sans \bold \fontsize #-0.5 "WHOOSH-UP!"
  } d'16 e'16 f'16 g'16 a'16 b'16 c''16 d''16 e''16 f''16 g''16 a''16 b''16 c'''8\ff | % m.37 (WHOOSH-UP!)
  d'8\ff^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 0.040 0.280 0.580) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "2:28"
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.46 #'((moveto 1.300 -1.400) (lineto 4.200 -1.400) (lineto 4.200 0.500) (lineto 7.500 0.500) (lineto 7.500 2.100) (lineto 11.000 2.100) (lineto 11.000 3.400) (lineto 16.200 3.400))
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \path #0.22 #'((moveto 1.300 -1.720) (lineto 4.200 -1.720) (lineto 4.200 0.180) (lineto 7.500 0.180) (lineto 7.500 1.780) (lineto 11.000 1.780) (lineto 11.000 3.080) (lineto 16.200 3.080))
    \combine
    \translate #'(1.840 . -3.340) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #3.0 \sans \bold \fontsize #-1.3 "NA-NA-NA-NA!"
    \translate #'(1.600 . -3.100) \with-color #(rgb-color 0.900 0.220 0.270) \rotate #3.0 \sans \bold \fontsize #-1.3 "NA-NA-NA-NA!"
  } f'8 e'8 d'8 g'8 f'8 a'4\fff | % m.38 (NA-NA-NA-NA!)
  a'4\fff^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 0.070 0.070 0.090) \sans \bold \fontsize #-2.6 "2:32"
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((4.313 . -1.836) (6.875 . -1.481) (4.507 . -3.838) (7.752 . -2.034) (7.410 . -3.837) (8.780 . -2.678) (9.580 . -4.691) (9.981 . -2.092) (12.087 . -4.384) (11.408 . -2.218) (13.351 . -2.819) (12.001 . -1.380) (15.999 . -1.960) (12.290 . -0.579) (14.987 . -0.111) (12.851 . 0.321) (15.093 . 1.559) (11.585 . 0.862) (13.919 . 3.134) (11.173 . 1.785) (11.242 . 3.248) (9.859 . 1.917) (9.098 . 4.619) (8.678 . 1.711) (6.964 . 3.353) (7.232 . 1.775) (4.825 . 2.655) (6.988 . 0.756) (2.970 . 1.391) (5.981 . 0.126) (3.975 . -0.382) (6.187 . -0.766))
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((3.963 . -1.486) (6.525 . -1.131) (4.157 . -3.488) (7.402 . -1.684) (7.060 . -3.487) (8.430 . -2.328) (9.230 . -4.341) (9.631 . -1.742) (11.737 . -4.034) (11.058 . -1.868) (13.001 . -2.469) (11.651 . -1.030) (15.649 . -1.610) (11.940 . -0.229) (14.637 . 0.239) (12.501 . 0.671) (14.743 . 1.909) (11.235 . 1.212) (13.569 . 3.484) (10.823 . 2.135) (10.892 . 3.598) (9.509 . 2.267) (8.748 . 4.969) (8.328 . 2.061) (6.614 . 3.703) (6.882 . 2.125) (4.475 . 3.005) (6.638 . 1.106) (2.620 . 1.741) (5.631 . 0.476) (3.625 . -0.032) (5.837 . -0.416))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 3.963 -1.486) (lineto 6.525 -1.131) (lineto 4.157 -3.488) (lineto 7.402 -1.684) (lineto 7.060 -3.487) (lineto 8.430 -2.328) (lineto 9.230 -4.341) (lineto 9.631 -1.742) (lineto 11.737 -4.034) (lineto 11.058 -1.868) (lineto 13.001 -2.469) (lineto 11.651 -1.030) (lineto 15.649 -1.610) (lineto 11.940 -0.229) (lineto 14.637 0.239) (lineto 12.501 0.671) (lineto 14.743 1.909) (lineto 11.235 1.212) (lineto 13.569 3.484) (lineto 10.823 2.135) (lineto 10.892 3.598) (lineto 9.509 2.267) (lineto 8.748 4.969) (lineto 8.328 2.061) (lineto 6.614 3.703) (lineto 6.882 2.125) (lineto 4.475 3.005) (lineto 6.638 1.106) (lineto 2.620 1.741) (lineto 5.631 0.476) (lineto 3.625 -0.032) (lineto 5.837 -0.416) (closepath))
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((6.278 . -2.298) (8.112 . -1.672) (8.368 . -2.616) (9.314 . -1.708) (10.471 . -3.344) (10.340 . -1.480) (11.893 . -2.065) (11.450 . -1.119) (13.321 . -1.034) (11.227 . -0.272) (13.570 . 0.477) (11.425 . 0.544) (11.889 . 1.443) (10.462 . 1.027) (10.618 . 2.804) (9.384 . 1.130) (8.447 . 2.242) (8.154 . 1.237) (6.539 . 1.756) (7.730 . 0.421) (5.101 . 0.589) (7.014 . -0.223) (5.948 . -0.836) (7.421 . -0.988))
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \polygon #'((5.928 . -1.948) (7.762 . -1.322) (8.018 . -2.266) (8.964 . -1.358) (10.121 . -2.994) (9.990 . -1.130) (11.543 . -1.715) (11.100 . -0.769) (12.971 . -0.684) (10.877 . 0.078) (13.220 . 0.827) (11.075 . 0.894) (11.539 . 1.793) (10.112 . 1.377) (10.268 . 3.154) (9.034 . 1.480) (8.097 . 2.592) (7.804 . 1.587) (6.189 . 2.106) (7.380 . 0.771) (4.751 . 0.939) (6.664 . 0.127) (5.598 . -0.486) (7.071 . -0.638))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 5.928 -1.948) (lineto 7.762 -1.322) (lineto 8.018 -2.266) (lineto 8.964 -1.358) (lineto 10.121 -2.994) (lineto 9.990 -1.130) (lineto 11.543 -1.715) (lineto 11.100 -0.769) (lineto 12.971 -0.684) (lineto 10.877 0.078) (lineto 13.220 0.827) (lineto 11.075 0.894) (lineto 11.539 1.793) (lineto 10.112 1.377) (lineto 10.268 3.154) (lineto 9.034 1.480) (lineto 8.097 2.592) (lineto 7.804 1.587) (lineto 6.189 2.106) (lineto 7.380 0.771) (lineto 4.751 0.939) (lineto 6.664 0.127) (lineto 5.598 -0.486) (lineto 7.071 -0.638) (closepath))
    \combine
    \translate #'(4.040 . -0.740) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-4.0 \sans \bold \fontsize #0.9 "BAT-MAN!!"
    \translate #'(3.800 . -0.500) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #-4.0 \sans \bold \fontsize #0.9 "BAT-MAN!!"
  } d''4\ffff~ d''2 | % m.39 (BAT-MAN!!)
  d''4\fff^\markup \with-dimensions #'(0 . 0) #'(-8.4 . 8.4) {
  \combine
    \combine
    \with-color #(rgb-color 0.090 0.140 0.280) \polygon #'((0.250 . -5.400) (17.850 . -5.400) (17.850 . 5.400) (0.250 . 5.400))
    \combine
    \translate #'(1.050 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(1.050 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(2.100 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(3.150 . 2.100) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(4.200 . 2.950) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(5.250 . 3.800) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \translate #'(6.300 . 4.650) \with-color #(rgb-color 1.000 0.840 0.040) \draw-circle #0.140 #0.00 ##t
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 -3.20) (lineto 17.650 -3.20))
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 0.00) (lineto 17.650 0.00))
    \combine
    \with-color #(rgb-color 0.040 0.280 0.580) \path #0.08 #'((moveto 0.450 3.20) (lineto 17.650 3.20))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.28 #'((moveto 0.250 -5.400) (lineto 17.850 -5.400) (lineto 17.850 5.400) (lineto 0.250 5.400) (closepath))
    \combine
    \translate #'(14.200 . 4.150) \with-color #(rgb-color 1.000 0.840 0.040) \sans \bold \fontsize #-2.6 "2:36"
    \combine
    \combine
    \combine
    \with-color #(rgb-color 1.000 0.840 0.040) \polygon #'((10.985 . 0.900) (10.880 . 1.426) (10.571 . 1.925) (10.072 . 2.373) (9.409 . 2.747) (8.616 . 3.029) (7.731 . 3.203) (6.800 . 3.263) (5.869 . 3.203) (4.984 . 3.029) (4.191 . 2.747) (3.528 . 2.373) (3.029 . 1.925) (2.720 . 1.426) (2.615 . 0.900) (2.720 . 0.374) (3.029 . -0.125) (3.528 . -0.573) (4.191 . -0.947) (4.984 . -1.229) (5.869 . -1.403) (6.800 . -1.463) (7.731 . -1.403) (8.616 . -1.229) (9.409 . -0.947) (10.072 . -0.573) (10.571 . -0.125) (10.880 . 0.374))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.22 #'((moveto 10.985 0.900) (lineto 10.880 1.426) (lineto 10.571 1.925) (lineto 10.072 2.373) (lineto 9.409 2.747) (lineto 8.616 3.029) (lineto 7.731 3.203) (lineto 6.800 3.263) (lineto 5.869 3.203) (lineto 4.984 3.029) (lineto 4.191 2.747) (lineto 3.528 2.373) (lineto 3.029 1.925) (lineto 2.720 1.426) (lineto 2.615 0.900) (lineto 2.720 0.374) (lineto 3.029 -0.125) (lineto 3.528 -0.573) (lineto 4.191 -0.947) (lineto 4.984 -1.229) (lineto 5.869 -1.403) (lineto 6.800 -1.463) (lineto 7.731 -1.403) (lineto 8.616 -1.229) (lineto 9.409 -0.947) (lineto 10.072 -0.573) (lineto 10.571 -0.125) (lineto 10.880 0.374) (closepath))
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((6.800 . 2.047) (7.124 . 2.453) (7.407 . 1.602) (8.217 . 1.643) (9.162 . 2.318) (10.107 . 1.508) (9.297 . 0.428) (8.488 . 0.698) (7.947 . 0.022) (7.232 . 0.333) (6.800 . -0.518) (6.368 . 0.333) (5.652 . 0.022) (5.112 . 0.698) (4.302 . 0.428) (3.492 . 1.508) (4.438 . 2.318) (5.382 . 1.643) (6.192 . 1.602) (6.476 . 2.453))
    \combine
    \combine
    \with-color #(rgb-color 0.070 0.070 0.090) \polygon #'((14.561 . -0.461) (14.533 . 1.017) (15.780 . 0.625) (15.236 . 1.425) (16.421 . 1.835) (14.906 . 2.066) (15.967 . 3.227) (14.536 . 2.650) (14.233 . 3.460) (13.688 . 2.697) (12.441 . 3.647) (13.104 . 2.270) (11.706 . 2.317) (12.598 . 1.703) (11.712 . 1.010) (13.178 . 1.185) (12.669 . -0.216) (13.787 . 0.762))
    \combine
    \with-color #(rgb-color 0.900 0.220 0.270) \polygon #'((14.211 . -0.111) (14.183 . 1.367) (15.430 . 0.975) (14.886 . 1.775) (16.071 . 2.185) (14.556 . 2.416) (15.617 . 3.577) (14.186 . 3.000) (13.883 . 3.810) (13.338 . 3.047) (12.091 . 3.997) (12.754 . 2.620) (11.356 . 2.667) (12.248 . 2.053) (11.362 . 1.360) (12.828 . 1.535) (12.319 . 0.134) (13.437 . 1.112))
    \with-color #(rgb-color 0.070 0.070 0.090) \path #0.20 #'((moveto 14.211 -0.111) (lineto 14.183 1.367) (lineto 15.430 0.975) (lineto 14.886 1.775) (lineto 16.071 2.185) (lineto 14.556 2.416) (lineto 15.617 3.577) (lineto 14.186 3.000) (lineto 13.883 3.810) (lineto 13.338 3.047) (lineto 12.091 3.997) (lineto 12.754 2.620) (lineto 11.356 2.667) (lineto 12.248 2.053) (lineto 11.362 1.360) (lineto 12.828 1.535) (lineto 12.319 0.134) (lineto 13.437 1.112) (closepath))
    \combine
    \combine
    \translate #'(1.640 . -3.540) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #2.0 \sans \bold \fontsize #-1.2 "HOLY FINALE!"
    \translate #'(1.400 . -3.300) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #2.0 \sans \bold \fontsize #-1.2 "HOLY FINALE!"
    \combine
    \translate #'(11.640 . 1.560) \with-color #(rgb-color 0.070 0.070 0.090) \rotate #-5.0 \sans \bold \fontsize #0.1 "PING!"
    \translate #'(11.400 . 1.800) \with-color #(rgb-color 1.000 0.840 0.040) \rotate #-5.0 \sans \bold \fontsize #0.1 "PING!"
  } r4 c'''4->\ffff r4 \bar "||" | % m.40 (HOLY FINALE! PING!)
  }
  >>
  \layout {
    \context {
      \Score
      proportionalNotationDuration = #(ly:make-moment 1/16)
      \override SpacingSpanner.uniform-stretching = ##t
      \override SpacingSpanner.strict-note-spacing = ##t
      \override SpacingSpanner.shortest-duration-space = #1.45
      \override MetronomeMark.padding = #6.2
      \omit BarNumber
    }
  }
  \midi { }
}
