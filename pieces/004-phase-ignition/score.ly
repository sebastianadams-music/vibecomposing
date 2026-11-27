\version "2.24.4"

\header {
  title = "Phase Ignition"
  subtitle = "Minimalist Study for Two Pianos, Vibraphone, and Electric Guitar"
  instrument = "2 Pianos, Vibraphone, Electric Guitar (dist.)"
  composer = "Sebastian Adams (2026-11-27, gemini-2.5-pro)"
  copyright = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
  tagline = "Dedicated to the public domain under The Unlicense (https://unlicense.org/)"
}

\score {
  <<
  \new StaffGroup <<
    \new Staff \with {
    instrumentName = "Vibraphone"
    shortInstrumentName = "Vib."
    midiInstrument = "vibraphone"
  } {
  \clef treble
  \tempo "Allegro con fuoco" 4 = 160
  \time 4/4
  d''8->\mp r8 a''8 r8 c'''8 a''8 r4 | % m.1
  g''8 r8 a''8 r8 g''8 c'''8 r4 | % m.2
  g''8 r8 g''8-> r8 a''8 f''8 r4 | % m.3
  f''8 r8 d''8 r8 a''8 g''8 r4 | % m.4
  g''8 r8 f''8 r8 f''8-> g''8 r4 | % m.5
  a''8 r8 g''8-> r8 f''8 a''8 r4 | % m.6
  f''8 r8 g''8 r8 a''8 f''8 r4 | % m.7
  g''8 r8 a''8-> r8 c'''8 a''8 r4 | % m.8
  d''8 r8 g''8-> r8 a''8 f''8 r4 | % m.9
  c'''8-> r8 f''8 r8 d''8 f''8 r4 | % m.10
  g''8 r8 f''8 r8 g''8 d''8 r4 | % m.11
  g''8 r8 g''8-> r8 f''8 a''8 r4 | % m.12
  a''8 r8 c'''8 r8 f''8 g''8 r4 | % m.13
  g''8 r8 a''8 r8 a''8-> g''8 r4 | % m.14
  f''8 r8 g''8-> r8 a''8 f''8 r4 | % m.15
  a''8 r8 g''8 r8 f''8 a''8 r4 | % m.16
  g''8 r8 f''8-> r8 d''8 f''8 r4 | % m.17
  c'''8 r8 g''8-> r8 f''8 a''8 r4 | % m.18
  d''8-> r8 a''8 r8 c'''8 a''8 r4 | % m.19
  g''8 r8 a''8 r8 g''8 c'''8 r4 | % m.20
  g''8 r8 g''8-> r8 a''8 f''8 r4 | % m.21
  f''8 r8 d''8 r8 a''8 g''8 r4 | % m.22
  g''8 r8 f''8 r8 f''8-> g''8 r4 | % m.23
  a''8 r8 g''8-> r8 f''8 a''8 r4 | % m.24
  f''8\mf r8 g''8 r8 a''8 f''8 r4 | % m.25
  g''8 r8 a''8-> r8 c'''8 a''8 r4 | % m.26
  d''8 r8 g''8-> r8 a''8 f''8 r4 | % m.27
  c'''8-> r8 f''8 r8 d''8 f''8 r4 | % m.28
  g''8 r8 f''8 r8 g''8 d''8 r4 | % m.29
  g''8 r8 g''8-> r8 f''8 a''8 r4 | % m.30
  a''8 r8 c'''8 r8 f''8 g''8 r4 | % m.31
  g''8 r8 a''8 r8 a''8-> g''8 r4 | % m.32
  f''8 r8 g''8-> r8 a''8 f''8 r4 | % m.33
  a''8 r8 g''8 r8 f''8 a''8 r4 | % m.34
  g''8 r8 f''8-> r8 d''8 f''8 r4 | % m.35
  c'''8 r8 g''8-> r8 f''8 a''8 r4 | % m.36
  d''8-> r8 a''8 r8 c'''8 a''8 r4 | % m.37
  g''8 r8 a''8 r8 g''8 c'''8 r4 | % m.38
  g''8 r8 g''8-> r8 a''8 f''8 r4 | % m.39
  f''8 r8 d''8 r8 a''8 g''8 r4 | % m.40
  g''8 r8 f''8 r8 f''8-> g''8 r4 | % m.41
  a''8 r8 g''8-> r8 f''8 a''8 r4 | % m.42
  f''8 r8 g''8 r8 a''8 f''8 r4 | % m.43
  g''8 r8 a''8-> r8 c'''8 a''8 r4 | % m.44
  d''8 r8 g''8-> r8 a''8 f''8 r4 | % m.45
  c'''8-> r8 f''8 r8 d''8 f''8 r4 | % m.46
  g''8 r8 f''8 r8 g''8 d''8 r4 | % m.47
  g''8 r8 g''8-> r8 f''8 a''8 r4 | % m.48
  a''8 r8 c'''8 r8 f''8 g''8 r4 | % m.49
  g''8 r8 a''8 r8 a''8-> g''8 r4 | % m.50
  f''8 r8 g''8-> r8 a''8 f''8 r4 | % m.51
  a''8 r8 g''8 r8 dis''8 a''8 r4 | % m.52
  g''8 r8 f''8-> r8 d''8 dis''8 r4 | % m.53
  c'''8 r8 g''8-> r8 dis''8 a''8 r4 | % m.54
  d''8-> r8 a''8 r8 c'''8 a''8 r4 | % m.55
  g''8 r8 a''8 r8 g''8 c'''8 r4 | % m.56
  g''8 r8 g''8-> r8 a''8 f''8 r4 | % m.57
  f''8 r8 d''8 r8 fis''8 g''8 r4 | % m.58
  g''8 r8 dis''8 r8 f''8-> g''8 r4 | % m.59
  fis''8 r8 g''8-> r8 dis''8 fis''8 r4 | % m.60
  dis''8 r8 g''8 r8 a''8 f''8 r4 | % m.61
  g''8 r8 fis''8-> r8 c'''8 a''8 r4 | % m.62
  d''8 r8 g''8-> r8 a''8 f''8 r4 | % m.63
  c'''8-> r8 f''8 r8 d''8 dis''8 r4 | % m.64
  g''8 r8 dis''8 r8 g''8 d''8 r4 | % m.65
  g''8 r8 g''8-> r8 dis''8 fis''8 r4 | % m.66
  fis''8 r8 gis''8 r8 f''8 g''8 r4 | % m.67
  g''8 r8 a''8 r8 fis''8-> g''8 r4 | % m.68
  f''8 r8 g''8-> r8 b''8 f''8 r4 | % m.69
  b''8 r8 g''8 r8 dis''8 fis''8 r4 | % m.70
  g''8\f r8 f''8-> r8 d''8 dis''8 r4 | % m.71
  gis''8 r8 g''8-> r8 dis''8 fis''8 r4 | % m.72
  d''8-> r8 fis''8 r8 gis''8 b''8 r4 | % m.73
  g''8 r8 b''8 r8 g''8 gis''8 r4 | % m.74
  g''8 r8 g''8-> r8 b''8 ais''8 r4 | % m.75
  ais''8 r8 d''8 r8 fis''8 g''8 r4 | % m.76
  g''8 r8 dis''8 r8 ais''8-> g''8 r4 | % m.77
  fis''8 r8 cis'''8-> r8 dis''8 fis''8 r4 | % m.78
  dis''8 r8 g''8 r8 b''8 ais''8 r4 | % m.79
  g''8 r8 fis''8-> r8 gis''8 b''8 r4 | % m.80
  d''8 r8 g''8-> r8 b''8 ais''8 r4 | % m.81
  gis''8-> r8 ais''8 r8 d''8 dis''8 r4 | % m.82
  cis'''8 r8 dis''8 r8 cis'''8 a''8 r4 | % m.83
  g''8 r8 cis'''8-> r8 dis''8 fis''8 r4 | % m.84
  fis''8 r8 gis''8 r8 ais''8 cis'''8 r4 | % m.85
  g''8 r8 b''8 r8 fis''8-> g''8 r4 | % m.86
  ais''8 r8 g''8-> r8 b''8 ais''8 r4 | % m.87
  b''8 r8 cis'''8 r8 c'''8 fis''8 r4 | % m.88
  cis'''8 r8 ais''8-> r8 a''8 c'''8 r4 | % m.89
  gis''8 r8 cis'''8-> r8 c'''8 fis''8 r4 | % m.90
  a''8-> r8 e'''8 r8 gis''8 b''8 r4 | % m.91
  g''8 r8 b''8 r8 g''8 gis''8 r4 | % m.92
  cis'''8 r8 g''8-> r8 b''8 ais''8 r4 | % m.93
  ais''8 r8 a''8 r8 e'''8 g''8 r4 | % m.94
  cis'''8 r8 c'''8 r8 ais''8-> cis'''8 r4 | % m.95
  e'''8 r8 cis'''8-> r8 c'''8 e'''8 r4 | % m.96
  c'''8 r8 d'''8 r8 b''8 ais''8 r4 | % m.97
  d'''8 r8 e'''8-> r8 gis''8 b''8 r4 | % m.98
  a''8 r8 d'''8-> r8 b''8 ais''8 r4 | % m.99
  g'''8-> r8 ais''8 r8 a''8 c'''8 r4 | % m.100
  cis'''8 r8 c'''8 r8 cis'''8 a''8 r4 | % m.101
  d'''8 r8 cis'''8-> r8 c'''8 e'''8 r4 | % m.102
  e'''8 r8 g'''8 r8 ais''8 cis'''8 r4 | % m.103
  d'''8 r8 b''8 r8 e'''8-> d'''8 r4 | % m.104
  ais''8 r8 d'''8-> r8 e'''8 ais''8 r4 | % m.105
  e'''8 r8 cis'''8 r8 c'''8 e'''8 r4 | % m.106
  cis'''8 r8 ais''8-> r8 a''8 c'''8 r4 | % m.107
  g'''8 r8 cis'''8-> r8 c'''8 e'''8 r4 | % m.108
  a''8-> r8 e'''8 r8 g'''8 e'''8 r4 | % m.109
  d'''8 r8 e'''8 r8 d'''8 g'''8 r4 | % m.110
  cis'''8 r8 d'''8-> r8 e'''8 c'''8 r4 | % m.111
  c'''8 r8 a''8 r8 e'''8 d'''8 r4 | % m.112
  cis'''8 r8 c'''8 r8 c'''8-> d'''8 r4 | % m.113
  e'''8 r8 d'''8-> r8 c'''8 e'''8 r4 | % m.114
  c'''8 r8 d'''8 r8 e'''8 c'''8 r4 | % m.115
  <e'' a''>1\mp^"Chorale (subito)" | % m.116
  <d'' a''>1 | % m.117
  <c'' f''>1 | % m.118
  <d'' g''>1 | % m.119
  <d'' e''>1 | % m.120
  <e'' a''>1 | % m.121
  <e'' c'''>1 | % m.122
  <d'' a''>1 | % m.123
  <d'' a''>1 | % m.124
  <e'' a''>1 | % m.125
  a''8-> r8 e'''8 r8 g'''8 e'''8 r4 | % m.126
  d'''8 r8 e'''8 r8 d'''8 g'''8 r4 | % m.127
  d'''8 r8 d'''8-> r8 e'''8 c'''8 r4 | % m.128
  c'''8 r8 a''8 r8 e'''8 d'''8 r4 | % m.129
  d'''8 r8 c'''8 r8 c'''8-> d'''8 r4 | % m.130
  e'''8 r8 d'''8-> r8 c'''8 e'''8 r4 | % m.131
  c'''8 r8 d'''8 r8 e'''8 c'''8 r4 | % m.132
  d'''8 r8 e'''8-> r8 g'''8 e'''8 r4 | % m.133
  a''8 r8 d'''8-> r8 e'''8 c'''8 r4 | % m.134
  g'''8-> r8 c'''8 r8 a''8 c'''8 r4 | % m.135
  d'''8 r8 c'''8 r8 d'''8 a''8 r4 | % m.136
  d'''8 r8 d'''8-> r8 c'''8 e'''8 r4 | % m.137
  e'''8 r8 g'''8 r8 c'''8 d'''8 r4 | % m.138
  d'''8 r8 e'''8 r8 e'''8-> d'''8 r4 | % m.139
  c'''8 r8 d'''8-> r8 e'''8 c'''8 r4 | % m.140
  e'''8 r8 d'''8 r8 c'''8 e'''8 r4 | % m.141
  d'''8 r8 c'''8-> r8 a''8 c'''8 r4 | % m.142
  g'''8 r8 d'''8-> r8 c'''8 e'''8 r4 | % m.143
  a''8-> r8 e'''8 r8 g'''8 e'''8 r4 | % m.144
  d'''8 r8 e'''8 r8 d'''8 g'''8 r4 | % m.145
  d'''8 r8 d'''8-> r8 e'''8 c'''8 r4 | % m.146
  c'''8 r8 a''8 r8 e'''8 d'''8 r4 | % m.147
  d'''8 r8 c'''8 r8 c'''8-> d'''8 r4 | % m.148
  e'''8 r8 d'''8-> r8 c'''8 e'''8 r4 | % m.149
  c'''8 r8 d'''8 r8 e'''8 c'''8 r4 | % m.150
  d'''8 r8 e'''8-> r8 g'''8 e'''8 r4 | % m.151
  a''8 r8 d'''8-> r8 e'''8 c'''8 r4 | % m.152
  g'''8-> r8 c'''8 r8 a''8 c'''8 r4 | % m.153
  d'''8 r8 c'''8 r8 d'''8 a''8 r4 | % m.154
  d'''8 r8 d'''8-> r8 c'''8 e'''8 r4 | % m.155
  e'''8 r8 g'''8 r8 c'''8 d'''8 r4 | % m.156
  d'''8 r8 e'''8 r8 e'''8-> d'''8 r4 | % m.157
  c'''8 r8 d'''8-> r8 e'''8 c'''8 r4 | % m.158
  e'''8 r8 d'''8 r8 c'''8 e'''8 r4 | % m.159
  <e'' a''>1\mf^"Chorale" | % m.160
  <d'' a''>1 | % m.161
  a''8-> r8 e'''8 r8 g'''8 e'''8 r4 | % m.162
  d'''8 r8 e'''8 r8 d'''8 g'''8 r4 | % m.163
  d'''8 r8 d'''8-> r8 e'''8 c'''8 r4 | % m.164
  c'''8 r8 d''8 r8 e'''8 d'''8 r4 | % m.165
  d'''8 r8 c'''8 r8 c'''8-> d'''8 r4 | % m.166
  e'''8 r8 d'''8-> r8 c'''8 e'''8 r4 | % m.167
  c'''8 r8 d'''8 r8 e'''8 c'''8 r4 | % m.168
  d'''8 r8 e'''8-> r8 g'''8 e'''8 r4 | % m.169
  d''8 r8 d'''8-> r8 e'''8 c'''8 r4 | % m.170
  g'''8-> r8 c'''8 r8 d''8 f''8 r4 | % m.171
  d'''8 r8 f''8 r8 d'''8 d''8 r4 | % m.172
  d'''8 r8 d'''8-> r8 f''8 a''8 r4 | % m.173
  a''8 r8 g'''8 r8 c'''8 d'''8 r4 | % m.174
  d'''8 r8 e'''8 r8 a''8-> d'''8 r4 | % m.175
  c'''8 r8 g''8-> r8 e'''8 c'''8 r4 | % m.176
  e'''8 r8 d'''8 r8 f''8 a''8 r4 | % m.177
  d'''8 r8 c'''8-> r8 d''8 f''8 r4 | % m.178
  g'''8 r8 d'''8-> r8 f''8 a''8 r4 | % m.179
  d''8-> r8 a''8 r8 c'''8 e'''8 r4 | % m.180
  g''8 r8 e'''8 r8 g''8 c'''8 r4 | % m.181
  d'''8 r8 g''8-> r8 e'''8 c'''8 r4 | % m.182
  c'''8 r8 d''8 r8 a''8 g''8 r4 | % m.183
  d'''8 r8 f''8 r8 c'''8-> d'''8 r4 | % m.184
  a''8 r8 d'''8-> r8 f''8 a''8 r4 | % m.185
  f''8 r8 g''8 r8 a''8 c'''8 r4 | % m.186
  g''8 r8 a''8-> r8 c'''8 a''8 r4 | % m.187
  d''8 r8 g''8-> r8 a''8 f''8 r4 | % m.188
  c'''8-> r8 f''8 r8 d''8 f''8 r4 | % m.189
  d'''8 r8 f''8 r8 d'''8 d''8 r4 | % m.190
  g''8 r8 d'''8-> r8 f''8 a''8 r4 | % m.191
  a''8 r8 c'''8 r8 f''8 d'''8 r4 | % m.192
  g''8 r8 a''8 r8 a''8-> g''8 r4 | % m.193
  <c'' f''>1\mf^"Chorale" | % m.194
  <d'' g''>1 | % m.195
  d''8->\mf r8 a''8 r8 c'''8 a''8 r4 | % m.196
  g''8 r8 a''8 r8 g''8 c'''8 r4 | % m.197
  g''8 r8 g''8-> r8 a''8 f''8 r4 | % m.198
  f''8 r8 d''8 r8 a''8 g''8 r4 | % m.199
  g''8 r8 f''8 r8 f''8-> g''8 r4 | % m.200
  a''8 r8 g''8-> r8 f''8 a''8 r4 | % m.201
  f''8 r8 g''8 r8 a''8 f''8 r4 | % m.202
  g''8 r8 a''8-> r8 c'''8 a''8 r4 | % m.203
  d''8 r8 g''8-> r8 a''8 f''8 r4 | % m.204
  c'''8-> r8 f''8 r8 d''8 f''8 r4 | % m.205
  g''8 r8 f''8 r8 g''8 d''8 r4 | % m.206
  g''8 r8 g''8-> r8 f''8 a''8 r4 | % m.207
  a''8 r8 c'''8 r8 f''8 g''8 r4 | % m.208
  g''8 r8 a''8 r8 a''8-> g''8 r4 | % m.209
  f''8 r8 g''8-> r8 a''8 f''8 r4 | % m.210
  a''8 r8 g''8 r8 f''8 a''8 r4 | % m.211
  g''8 r8 f''8-> r8 d''8 f''8 r4 | % m.212
  c'''8 r8 g''8-> r8 f''8 a''8 r4 | % m.213
  d''8-> r8 a''8 r8 c'''8 a''8 r4 | % m.214
  g''8 r8 a''8 r8 g''8 c'''8 r4 | % m.215
  g''8 r8 g''8-> r8 a''8 f''8 r4 | % m.216
  f''8 r8 d''8 r8 a''8 g''8 r4 | % m.217
  g''8 r8 f''8 r8 f''8-> g''8 r4 | % m.218
  a''8 r8 g''8-> r8 f''8 a''8 r4 | % m.219
  f''8 r8 g''8 r8 a''8 f''8 r4 | % m.220
  g''8 r8 a''8-> r8 c'''8 a''8 r4 | % m.221
  d''8 r8 g''8-> r8 a''8 f''8 r4 | % m.222
  c'''8-> r8 f''8 r8 d''8 f''8 r4 | % m.223
  g''8 r8 f''8 r8 g''8 d''8 r4 | % m.224
  g''8 r8 g''8-> r8 f''8 a''8 r4 | % m.225
  d''8->\ff r8 a''8 r8 c'''8 a''8 r4 | % m.226
  a''8 r8 c'''8 r8 f''8 g''8 r4 | % m.227
  c'''8 r8 f''8 r8 c'''8 a''8 r4 | % m.228
  d''8 r8 a''8 r8 g''8 a''8-> r4 | % m.229
  d''8 r8 g''8 r8 f''8 a''8 r4 | % m.230
  f''8 r8 g''8 r8 f''8 a''8 r4 | % m.231
  g''8 r8 g''8 r8 a''8 g''8-> r4 | % m.232
  f''8 r8 a''8 r8 a''8-> f''8 r4 | % m.233
  g''8\fff d''8 g''8-> d''8 d''8-> f''8 f''8-> a''8 | % m.234
  a''8-> g''8 c'''8 g''8-> c'''8 a''8 c'''8-> a''8 | % m.235
  f''8 a''8-> f''8 f''8-> g''8 g''8-> d''8 d''8-> | % m.236
  f''8 f''8-> a''8 a''8-> g''8 g''8-> c'''8 c'''8-> | % m.237
  a''8 a''8-> f''8 f''8-> g''8 g''8-> d''8 d''8-> | % m.238
  d''8->\fff a''8-> d''8-> r2 r8 | % m.239
  R1 \bar "||" | % m.240
  }
    \new Staff \with {
    instrumentName = "Electric Guitar (dist.)"
    shortInstrumentName = "E. Gtr."
    midiInstrument = "distortion guitar"
  } {
  \clef treble
  \time 4/4
  r8 a'8\mp r8 c''8 r4 c''8 a'8 | % m.1
  r8 g''8 r8 f''8 r4 g''8 d''8 | % m.2
  r8 a'8 r8 d''8 r4 g''8 c''8 | % m.3
  r8 f''8 r8 a'8 r4 g''8-> c''8 | % m.4
  r8 f''8 r8 a'8-> r4 d''8 f''8 | % m.5
  r8 d''8 r8 a'8 r4 a'8 f''8-> | % m.6
  r8 g''8 r8 a'8 r4 c''8 a'8 | % m.7
  r8 g''8 r8 f''8 r4 f''8 g''8 | % m.8
  r8 g''8-> r8 f''8 r4 f''8-> a'8 | % m.9
  r8 c''8 r8 g''8-> r4 f''8 g''8 | % m.10
  r8 f''8 r8 f''8 r4 f''8 a'8 | % m.11
  r8 d''8 r8 a'8 r4 a'8 f''8 | % m.12
  r8 a'8 r8 c''8 r4 a'8 f''8 | % m.13
  r8 a'8-> r8 g''8 r4 g''8-> d''8 | % m.14
  r8 a'8 r8 c''8 r4 a'8 g''8 | % m.15
  r8 a'8 r8 g''8-> r4 f''8 g''8 | % m.16
  r8 f''8 r8 a'8-> r4 d''8 g''8-> | % m.17
  r8 f''8 r8 g''8 r4 g''8 c''8 | % m.18
  r8 g''8-> r8 a'8 r4 d''8 f''8 | % m.19
  r8 f''8 r8 d''8 r4 g''8-> d''8 | % m.20
  r8 a'8 r8 c''8 r4 f''8-> a'8 | % m.21
  r8 c''8 r8 c''8 r4 g''8 a'8-> | % m.22
  r8 g''8 r8 f''8 r4 f''8 a'8 | % m.23
  r8 c''8 r8 f''8-> r4 c''8 a'8 | % m.24
  r8 g''8->\mf r8 a'8 r4 d''8 f''8 | % m.25
  r8 a'8-> r8 g''8 r4 d''8 f''8 | % m.26
  r8 g''8 r8 a'8 r4 a'8 g''8-> | % m.27
  r8 a'8 r8 g''8 r4 a'8-> f''8 | % m.28
  r8 d''8 r8 a'8 r4 f''8 a'8 | % m.29
  r8 c''8 r8 f''8 r4 g''8 c''8 | % m.30
  r8 c''8 r8 f''8 r4 f''8 g''8 | % m.31
  r8 f''8 r8 d''8 r4 g''8 c''8 | % m.32
  r8 f''8-> r8 g''8 r4 f''8 g''8-> | % m.33
  r8 a'8 r8 g''8 r4 a'8 a'8-> | % m.34
  r8 g''8 r8 g''8-> r4 a'8 g''8 | % m.35
  r8 a'8 r8 c''8 r4 c''8 a'8 | % m.36
  r8 g''8 r8 f''8 r4 g''8 d''8 | % m.37
  r8 a'8 r8 d''8 r4 g''8 c''8 | % m.38
  r8 f''8 r8 a'8 r4 g''8-> c''8 | % m.39
  r8 f''8 r8 a'8-> r4 d''8 f''8 | % m.40
  r8 d''8 r8 a'8 r4 a'8 f''8-> | % m.41
  r8 g''8 r8 a'8 r4 c''8 a'8 | % m.42
  r8 g''8 r8 f''8 r4 f''8 g''8 | % m.43
  r8 g''8-> r8 f''8 r4 f''8-> a'8 | % m.44
  r8 c''8 r8 g''8-> r4 f''8 g''8 | % m.45
  r8 f''8 r8 f''8 r4 f''8 a'8 | % m.46
  r8 d''8 r8 a'8 r4 a'8 f''8 | % m.47
  r8 a'8 r8 c''8 r4 a'8 f''8 | % m.48
  r8 a'8-> r8 g''8 r4 g''8-> d''8 | % m.49
  r8 a'8 r8 c''8 r4 a'8 g''8 | % m.50
  r8 a'8 r8 g''8-> r4 f''8 g''8 | % m.51
  r8 dis''8 r8 a'8-> r4 d''8 g''8-> | % m.52
  r8 dis''8 r8 g''8 r4 g''8 c''8 | % m.53
  r8 g''8-> r8 a'8 r4 d''8 dis''8 | % m.54
  r8 f''8 r8 d''8 r4 g''8-> d''8 | % m.55
  r8 a'8 r8 c''8 r4 dis''8-> fis''8 | % m.56
  r8 c''8 r8 c''8 r4 g''8 a'8-> | % m.57
  r8 g''8 r8 dis''8 r4 dis''8 fis''8 | % m.58
  r8 c''8 r8 dis''8-> r4 c''8 a'8 | % m.59
  r8 g''8-> r8 a'8 r4 d''8 dis''8 | % m.60
  r8 a'8-> r8 g''8 r4 d''8 dis''8 | % m.61
  r8 g''8 r8 fis''8 r4 a'8 g''8-> | % m.62
  r8 a'8 r8 g''8 r4 a'8-> f''8 | % m.63
  r8 d''8 r8 fis''8 r4 dis''8 fis''8 | % m.64
  r8 c''8 r8 f''8 r4 g''8 gis'8 | % m.65
  r8 gis'8 r8 f''8 r4 f''8 g''8 | % m.66
  r8 dis''8 r8 d''8 r4 g''8 gis'8 | % m.67
  r8 dis''8-> r8 g''8 r4 f''8 g''8-> | % m.68
  r8 a'8 r8 g''8 r4 fis''8 b'8-> | % m.69
  r8 g''8 r8 g''8-> r4 fis''8 g''8 | % m.70
  r8 fis''8\f r8 gis'8 r4 gis'8 b'8 | % m.71
  r8 g''8 r8 dis''8 r4 g''8 d''8 | % m.72
  r8 fis''8 r8 d''8 r4 g''8 gis'8 | % m.73
  r8 f''8 r8 fis''8 r4 g''8-> gis'8 | % m.74
  r8 ais'8 r8 b'8-> r4 d''8 dis''8 | % m.75
  r8 d''8 r8 fis''8 r4 b'8 dis''8-> | % m.76
  r8 g''8 r8 b'8 r4 gis'8 b'8 | % m.77
  r8 g''8 r8 dis''8 r4 ais'8 cis''8 | % m.78
  r8 cis''8-> r8 dis''8 r4 dis''8-> fis''8 | % m.79
  r8 gis'8 r8 g''8-> r4 ais'8 cis''8 | % m.80
  r8 dis''8 r8 ais'8 r4 dis''8 fis''8 | % m.81
  r8 d''8 r8 fis''8 r4 b'8 ais'8 | % m.82
  r8 fis''8 r8 gis'8 r4 b'8 ais'8 | % m.83
  r8 b'8-> r8 cis''8 r4 cis''8-> a'8 | % m.84
  r8 fis''8 r8 gis'8 r4 fis''8 g''8 | % m.85
  r8 b'8 r8 g''8-> r4 ais'8 cis''8 | % m.86
  r8 dis''8 r8 b'8-> r4 a'8 cis''8-> | % m.87
  r8 c''8 r8 g''8 r4 g''8 gis'8 | % m.88
  r8 g''8-> r8 b'8 r4 a'8 c''8 | % m.89
  r8 ais'8 r8 a'8 r4 cis''8-> a'8 | % m.90
  r8 fis''8 r8 gis'8 r4 c''8-> e''8 | % m.91
  r8 gis'8 r8 gis'8 r4 cis''8 b'8-> | % m.92
  r8 cis''8 r8 c''8 r4 c''8 e''8 | % m.93
  r8 gis'8 r8 c''8-> r4 gis'8 b'8 | % m.94
  r8 g''8-> r8 b'8 r4 a'8 c''8 | % m.95
  r8 b'8-> r8 cis''8 r4 a'8 c''8 | % m.96
  r8 d''8 r8 e''8 r4 b'8 d''8-> | % m.97
  r8 b'8 r8 cis''8 r4 b'8-> ais'8 | % m.98
  r8 a'8 r8 e''8 r4 c''8 e''8 | % m.99
  r8 gis'8 r8 ais'8 r4 d''8 g''8 | % m.100
  r8 g''8 r8 ais'8 r4 ais'8 cis''8 | % m.101
  r8 c''8 r8 a'8 r4 d''8 g''8 | % m.102
  r8 c''8-> r8 d''8 r4 ais'8 d''8-> | % m.103
  r8 b'8 r8 cis''8 r4 e''8 b'8-> | % m.104
  r8 cis''8 r8 cis''8-> r4 e''8 d''8 | % m.105
  r8 e''8 r8 g''8 r4 g''8 e''8 | % m.106
  r8 cis''8 r8 c''8 r4 cis''8 a'8 | % m.107
  r8 e''8 r8 a'8 r4 d''8 g''8 | % m.108
  r8 ais'8 r8 e''8 r4 d''8-> g''8 | % m.109
  r8 c''8 r8 e''8-> r4 a'8 c''8 | % m.110
  r8 a'8 r8 e''8 r4 e''8 c''8-> | % m.111
  r8 d''8 r8 e''8 r4 g''8 e''8 | % m.112
  r8 cis''8 r8 c''8 r4 c''8 d''8 | % m.113
  r8 d''8-> r8 c''8 r4 c''8-> e''8 | % m.114
  r8 g''8 r8 d''8-> r4 c''8 d''8 | % m.115
  <d'>1\mp | % m.116
  <f'>1 | % m.117
  <d'>1 | % m.118
  <c'>1 | % m.119
  <a>1 | % m.120
  <d'>1 | % m.121
  <f'>1 | % m.122
  <g'>1 | % m.123
  <f'>1 | % m.124
  <e'>1 | % m.125
  r8 a'8 r8 c''8 r4 c''8 a'8 | % m.126
  r8 g''8 r8 f''8 r4 g''8 d''8 | % m.127
  r8 a'8 r8 d''8 r4 g''8 c''8 | % m.128
  r8 f''8 r8 a'8 r4 g''8-> c''8 | % m.129
  r8 f''8 r8 a'8-> r4 d''8 f''8 | % m.130
  r8 d''8 r8 a'8 r4 a'8 f''8-> | % m.131
  r8 g''8 r8 a'8 r4 c''8 a'8 | % m.132
  r8 g''8 r8 f''8 r4 f''8 g''8 | % m.133
  r8 g''8-> r8 dis''8 r4 dis''8-> a'8 | % m.134
  r8 c''8 r8 g''8-> r4 f''8 g''8 | % m.135
  r8 dis''8 r8 f''8 r4 dis''8 a'8 | % m.136
  r8 d''8 r8 fis''8 r4 a'8 f''8 | % m.137
  r8 fis''8 r8 c''8 r4 a'8 f''8 | % m.138
  r8 a'8-> r8 g''8 r4 g''8-> d''8 | % m.139
  r8 fis''8 r8 c''8 r4 fis''8 g''8 | % m.140
  r8 a'8 r8 g''8-> r4 f''8 g''8 | % m.141
  r8 dis''8 r8 a'8-> r4 d''8 g''8-> | % m.142
  r8 dis''8 r8 g''8 r4 g''8 c''8 | % m.143
  r8 g''8-> r8 a'8 r4 d''8 dis''8 | % m.144
  r8 f''8 r8 d''8 r4 g''8-> d''8 | % m.145
  r8 fis''8 r8 gis'8 r4 dis''8-> fis''8 | % m.146
  r8 gis'8 r8 gis'8 r4 g''8 a'8-> | % m.147
  r8 g''8 r8 dis''8 r4 dis''8 fis''8 | % m.148
  r8 gis'8 r8 dis''8-> r4 gis'8 b'8 | % m.149
  r8 g''8-> r8 b'8 r4 d''8 dis''8 | % m.150
  r8 b'8-> r8 g''8 r4 d''8 dis''8 | % m.151
  r8 g''8 r8 fis''8 r4 b'8 g''8-> | % m.152
  r8 b'8 r8 g''8 r4 b'8-> ais'8 | % m.153
  r8 d''8 r8 fis''8 r4 dis''8 fis''8 | % m.154
  r8 gis'8 r8 ais'8 r4 g''8 gis'8 | % m.155
  r8 gis'8 r8 ais'8 r4 ais'8 g''8 | % m.156
  r8 dis''8 r8 d''8 r4 g''8 gis'8 | % m.157
  r8 dis''8-> r8 g''8 r4 ais'8 g''8-> | % m.158
  r8 b'8 r8 cis''8 r4 fis''8 b'8-> | % m.159
  <d'>1\mf | % m.160
  <f'>1 | % m.161
  r8 fis''8 r8 gis'8 r4 gis'8 b'8 | % m.162
  r8 cis''8 r8 dis''8 r4 cis''8 d''8 | % m.163
  r8 fis''8 r8 d''8 r4 g''8 gis'8 | % m.164
  r8 ais'8 r8 fis''8 r4 g''8-> gis'8 | % m.165
  r8 ais'8 r8 b'8-> r4 d''8 dis''8 | % m.166
  r8 d''8 r8 fis''8 r4 b'8 dis''8-> | % m.167
  r8 g''8 r8 b'8 r4 gis'8 b'8 | % m.168
  r8 cis''8 r8 dis''8 r4 ais'8 cis''8 | % m.169
  r8 cis''8-> r8 dis''8 r4 dis''8-> fis''8 | % m.170
  r8 gis'8 r8 g''8-> r4 ais'8 cis''8 | % m.171
  r8 dis''8 r8 ais'8 r4 dis''8 fis''8 | % m.172
  r8 d''8 r8 fis''8 r4 b'8 ais'8 | % m.173
  r8 fis''8 r8 gis'8 r4 b'8 ais'8 | % m.174
  r8 b'8-> r8 cis''8 r4 cis''8-> d''8 | % m.175
  r8 fis''8 r8 gis'8 r4 fis''8 g''8 | % m.176
  r8 b'8 r8 g''8-> r4 ais'8 cis''8 | % m.177
  r8 dis''8 r8 b'8-> r4 d''8 cis''8-> | % m.178
  r8 dis''8 r8 g''8 r4 g''8 gis'8 | % m.179
  r8 g''8-> r8 b'8 r4 d''8 dis''8 | % m.180
  r8 ais'8 r8 d''8 r4 cis''8-> d''8 | % m.181
  r8 fis''8 r8 gis'8 r4 dis''8-> fis''8 | % m.182
  r8 gis'8 r8 gis'8 r4 cis''8 b'8-> | % m.183
  r8 cis''8 r8 dis''8 r4 dis''8 fis''8 | % m.184
  r8 gis'8 r8 dis''8-> r4 gis'8 b'8 | % m.185
  r8 g''8-> r8 b'8 r4 d''8 dis''8 | % m.186
  r8 b'8-> r8 cis''8 r4 d''8 dis''8 | % m.187
  r8 g''8 r8 fis''8 r4 b'8 g''8-> | % m.188
  r8 b'8 r8 cis''8 r4 b'8-> ais'8 | % m.189
  r8 d''8 r8 fis''8 r4 dis''8 fis''8 | % m.190
  r8 gis'8 r8 ais'8 r4 g''8 gis'8 | % m.191
  r8 gis'8 r8 ais'8 r4 ais'8 cis''8 | % m.192
  r8 dis''8 r8 d''8 r4 g''8 gis'8 | % m.193
  <d'>1\mf | % m.194
  <c'>1 | % m.195
  <d a d'>1\ff^"Solo (distorted power chords)" | % m.196
  <ais, f ais>1 | % m.197
  <g, d g>1 | % m.198
  <c g c'>1 | % m.199
  <a, e a>1 | % m.200
  <d a d'>1 | % m.201
  <f, c f>1 | % m.202
  <g, d g>1 | % m.203
  <ais, f ais>1 | % m.204
  <a, e a>1 | % m.205
  <d a d'>1 | % m.206
  <ais, f ais>1 | % m.207
  <g, d g>1 | % m.208
  <c g c'>1 | % m.209
  <a, e a>1 | % m.210
  <d a d'>1 | % m.211
  <f, c f>1 | % m.212
  <g, d g>1 | % m.213
  <ais, f ais>1 | % m.214
  <a, e a>1 | % m.215
  <d a d'>1 | % m.216
  <ais, f ais>1 | % m.217
  <g, d g>1 | % m.218
  <c g c'>1 | % m.219
  <a, e a>1 | % m.220
  <d a d'>1 | % m.221
  <f, c f>1 | % m.222
  <g, d g>1 | % m.223
  <ais, f ais>1 | % m.224
  <a, e a>1 | % m.225
  r8 a'8\ff r8 c''8 r4 g''8 g''8-> | % m.226
  r8 a'8 r8 g''8 r4 a'8-> f''8 | % m.227
  r8 d''8 r8 g''8-> r4 a'8 g''8 | % m.228
  r8 f''8-> r8 g''8 r4 c''8 a'8 | % m.229
  r8 a'8-> r8 g''8 r4 g''8-> d''8 | % m.230
  r8 a'8 r8 f''8-> r4 g''8-> c''8 | % m.231
  r8 a'8-> r8 g''8 r4 d''8 f''8 | % m.232
  r8 f''8-> r8 g''8 r4 a'8 a'8-> | % m.233
  f''8\fff g''8 g''8-> d''8 f''8-> a'8 g''8-> c''8 | % m.234
  a'8-> f''8 g''8 g''8-> d''8 f''8 f''8-> a'8 | % m.235
  g''8 g''8-> c''8 a'8-> f''8 g''8-> d''8 f''8-> | % m.236
  a'8 g''8-> c''8 a'8-> f''8 g''8-> d''8 f''8-> | % m.237
  a'8 g''8-> c''8 a'8-> f''8 g''8-> d''8 f''8-> | % m.238
  d'8->\fff a'8-> <d a d'>2.->\fff^"let ring into silence"~ | % m.239
  <d a d'>1\fermata \bar "||" | % m.240
  }
    \new PianoStaff \with {
    instrumentName = "Piano I"
    shortInstrumentName = "Pno. I"
    midiInstrument = "acoustic grand"
  } <<
    \new Staff {
      \clef treble
      \time 4/4
      a''8->\mp r4 a''8 f''8 r4 g''8-> | % m.1
      c'''8 r4 g''8 d''8 r4 f''8 | % m.2
      g''8 r4 a''8 g''8 r4 g''8 | % m.3
      d''8 r4 g''8 d''8 r4 d''8 | % m.4
      f''8 r4 c'''8 d''8-> r4 g''8 | % m.5
      c'''8 r4 f''8-> a''8 r4 a''8 | % m.6
      f''8 r4 c'''8 a''8 r4 d''8 | % m.7
      f''8 r4 a''8 f''8 r4 a''8 | % m.8
      f''8 r4 f''8 g''8 r4 a''8 | % m.9
      f''8-> r4 f''8 a''8 r4 g''8-> | % m.10
      d''8 r4 g''8 c'''8 r4 a''8 | % m.11
      g''8 r4 f''8 g''8 r4 g''8 | % m.12
      c'''8 r4 g''8 c'''8 r4 c'''8 | % m.13
      a''8 r4 d''8 c'''8-> r4 g''8 | % m.14
      d''8 r4 a''8-> f''8 r4 f''8 | % m.15
      a''8 r4 d''8 f''8 r4 c'''8 | % m.16
      a''8 r4 f''8 a''8 r4 f''8 | % m.17
      a''8 r4 a''8 g''8 r4 f''8 | % m.18
      a''8-> r4 a''8 f''8 r4 g''8-> | % m.19
      c'''8 r4 g''8 d''8 r4 f''8 | % m.20
      g''8 r4 a''8 g''8 r4 g''8 | % m.21
      d''8 r4 g''8 d''8 r4 d''8 | % m.22
      f''8 r4 c'''8 d''8-> r4 g''8 | % m.23
      c'''8 r4 f''8-> a''8 r4 a''8 | % m.24
      f''8\mf r4 c'''8 a''8 r4 d''8 | % m.25
      f''8 r4 a''8 f''8 r4 a''8 | % m.26
      f''8 r4 f''8 g''8 r4 a''8 | % m.27
      f''8-> r4 f''8 a''8 r4 g''8-> | % m.28
      d''8 r4 g''8 c'''8 r4 a''8 | % m.29
      g''8 r4 f''8 g''8 r4 g''8 | % m.30
      c'''8 r4 g''8 c'''8 r4 c'''8 | % m.31
      a''8 r4 d''8 c'''8-> r4 g''8 | % m.32
      d''8 r4 a''8-> f''8 r4 f''8 | % m.33
      a''8 r4 d''8 f''8 r4 c'''8 | % m.34
      a''8 r4 f''8 a''8 r4 f''8 | % m.35
      a''8 r4 a''8 g''8 r4 f''8 | % m.36
      a''8-> r4 a''8 f''8 r4 g''8-> | % m.37
      c'''8 r4 g''8 d''8 r4 f''8 | % m.38
      g''8 r4 a''8 g''8 r4 g''8 | % m.39
      d''8 r4 g''8 d''8 r4 d''8 | % m.40
      f''8 r4 c'''8 d''8-> r4 g''8 | % m.41
      c'''8 r4 f''8-> a''8 r4 a''8 | % m.42
      f''8 r4 c'''8 a''8 r4 d''8 | % m.43
      f''8 r4 a''8 f''8 r4 a''8 | % m.44
      f''8 r4 f''8 g''8 r4 a''8 | % m.45
      f''8-> r4 f''8 a''8 r4 g''8-> | % m.46
      d''8 r4 g''8 c'''8 r4 a''8 | % m.47
      g''8 r4 f''8 g''8 r4 g''8 | % m.48
      c'''8 r4 g''8 c'''8 r4 c'''8 | % m.49
      a''8 r4 d''8 c'''8-> r4 g''8 | % m.50
      d''8 r4 a''8-> f''8 r4 dis''8 | % m.51
      a''8 r4 d''8 dis''8 r4 c'''8 | % m.52
      a''8 r4 dis''8 a''8 r4 dis''8 | % m.53
      a''8 r4 a''8 g''8 r4 f''8 | % m.54
      a''8-> r4 a''8 f''8 r4 g''8-> | % m.55
      c'''8 r4 g''8 d''8 r4 f''8 | % m.56
      g''8 r4 fis''8 g''8 r4 g''8 | % m.57
      d''8 r4 g''8 d''8 r4 d''8 | % m.58
      dis''8 r4 c'''8 d''8-> r4 g''8 | % m.59
      c'''8 r4 dis''8-> fis''8 r4 a''8 | % m.60
      f''8 r4 c'''8 a''8 r4 d''8 | % m.61
      dis''8 r4 a''8 f''8 r4 a''8 | % m.62
      f''8 r4 f''8 g''8 r4 fis''8 | % m.63
      f''8-> r4 dis''8 fis''8 r4 g''8-> | % m.64
      d''8 r4 g''8 c'''8 r4 fis''8 | % m.65
      g''8 r4 f''8 g''8 r4 g''8 | % m.66
      gis''8 r4 g''8 gis''8 r4 gis''8 | % m.67
      a''8 r4 d''8 gis''8-> r4 g''8 | % m.68
      d''8 r4 b''8-> f''8 r4 dis''8 | % m.69
      fis''8 r4 d''8 dis''8 r4 gis''8 | % m.70
      b''8\f r4 dis''8 fis''8 r4 dis''8 | % m.71
      fis''8 r4 fis''8 g''8 r4 f''8 | % m.72
      fis''8-> r4 b''8 f''8 r4 g''8-> | % m.73
      gis''8 r4 g''8 d''8 r4 ais''8 | % m.74
      g''8 r4 fis''8 g''8 r4 g''8 | % m.75
      d''8 r4 g''8 d''8 r4 d''8 | % m.76
      dis''8 r4 gis''8 d''8-> r4 g''8 | % m.77
      gis''8 r4 dis''8-> fis''8 r4 b''8 | % m.78
      ais''8 r4 gis''8 b''8 r4 d''8 | % m.79
      dis''8 r4 b''8 ais''8 r4 b''8 | % m.80
      ais''8 r4 ais''8 cis'''8 r4 fis''8 | % m.81
      ais''8-> r4 dis''8 fis''8 r4 cis'''8-> | % m.82
      d''8 r4 g''8 gis''8 r4 fis''8 | % m.83
      g''8 r4 ais''8 cis'''8 r4 g''8 | % m.84
      gis''8 r4 g''8 gis''8 r4 gis''8 | % m.85
      b''8 r4 a''8 gis''8-> r4 cis'''8 | % m.86
      a''8 r4 b''8-> ais''8 r4 c'''8 | % m.87
      fis''8 r4 a''8 c'''8 r4 gis''8 | % m.88
      b''8 r4 c'''8 fis''8 r4 c'''8 | % m.89
      fis''8 r4 fis''8 g''8 r4 ais''8 | % m.90
      e'''8-> r4 b''8 ais''8 r4 g''8-> | % m.91
      gis''8 r4 cis'''8 a''8 r4 ais''8 | % m.92
      cis'''8 r4 e'''8 g''8 r4 cis'''8 | % m.93
      a''8 r4 cis'''8 a''8 r4 a''8 | % m.94
      c'''8 r4 gis''8 a''8-> r4 g''8 | % m.95
      gis''8 r4 c'''8-> e'''8 r4 b''8 | % m.96
      ais''8 r4 gis''8 b''8 r4 a''8 | % m.97
      c'''8 r4 b''8 ais''8 r4 b''8 | % m.98
      ais''8 r4 ais''8 cis'''8 r4 e'''8 | % m.99
      ais''8-> r4 c'''8 e'''8 r4 cis'''8-> | % m.100
      a''8 r4 d'''8 g'''8 r4 e'''8 | % m.101
      d'''8 r4 ais''8 cis'''8 r4 d'''8 | % m.102
      g'''8 r4 d'''8 g'''8 r4 g'''8 | % m.103
      b''8 r4 a''8 g'''8-> r4 cis'''8 | % m.104
      a''8 r4 e'''8-> ais''8 r4 c'''8 | % m.105
      e'''8 r4 a''8 c'''8 r4 g'''8 | % m.106
      e'''8 r4 c'''8 e'''8 r4 c'''8 | % m.107
      e'''8 r4 e'''8 d'''8 r4 ais''8 | % m.108
      e'''8-> r4 e'''8 c'''8 r4 d'''8-> | % m.109
      g'''8 r4 cis'''8 a''8 r4 c'''8 | % m.110
      cis'''8 r4 e'''8 d'''8 r4 cis'''8 | % m.111
      a''8 r4 cis'''8 a''8 r4 a''8 | % m.112
      c'''8 r4 g'''8 a''8-> r4 d'''8 | % m.113
      g'''8 r4 c'''8-> e'''8 r4 e'''8 | % m.114
      c'''8 r4 g'''8 e'''8 r4 a''8 | % m.115
      <f' a' e''>1\mp | % m.116
      <d' a' f''>1 | % m.117
      <d' g' c''>1 | % m.118
      <d' g' d''>1 | % m.119
      <d' e' a'>1 | % m.120
      <f' a' e''>1 | % m.121
      <e' a' f''>1 | % m.122
      <d' a' d''>1 | % m.123
      <d' a' f''>1 | % m.124
      <e' a' e''>1 | % m.125
      e'''8-> r4 e'''8 c'''8 r4 d'''8-> | % m.126
      g'''8 r4 d'''8 a''8 r4 c'''8 | % m.127
      d'''8 r4 e'''8 d'''8 r4 d'''8 | % m.128
      a''8 r4 d'''8 d''8 r4 d''8 | % m.129
      c'''8 r4 g'''8 d''8-> r4 d'''8 | % m.130
      g'''8 r4 c'''8-> e'''8 r4 e'''8 | % m.131
      c'''8 r4 g'''8 e'''8 r4 d''8 | % m.132
      c'''8 r4 e'''8 c'''8 r4 e'''8 | % m.133
      c'''8 r4 c'''8 d'''8 r4 e'''8 | % m.134
      c'''8-> r4 f''8 e'''8 r4 d'''8-> | % m.135
      d''8 r4 d'''8 g'''8 r4 e'''8 | % m.136
      d'''8 r4 c'''8 d'''8 r4 d'''8 | % m.137
      g'''8 r4 d'''8 g'''8 r4 g'''8 | % m.138
      e'''8 r4 d''8 g'''8-> r4 d'''8 | % m.139
      d''8 r4 e'''8-> c'''8 r4 f''8 | % m.140
      a''8 r4 d''8 f''8 r4 g'''8 | % m.141
      e'''8 r4 f''8 a''8 r4 f''8 | % m.142
      a''8 r4 a''8 g''8 r4 c'''8 | % m.143
      a''8-> r4 e'''8 c'''8 r4 g''8-> | % m.144
      g'''8 r4 d'''8 d''8 r4 c'''8 | % m.145
      d'''8 r4 a''8 g''8 r4 d'''8 | % m.146
      d''8 r4 d'''8 d''8 r4 d''8 | % m.147
      f''8 r4 c'''8 d''8-> r4 g''8 | % m.148
      c'''8 r4 f''8-> a''8 r4 a''8 | % m.149
      c'''8 r4 c'''8 a''8 r4 d''8 | % m.150
      f''8 r4 a''8 c'''8 r4 a''8 | % m.151
      c'''8 r4 c'''8 d'''8 r4 a''8 | % m.152
      f''8-> r4 f''8 a''8 r4 d'''8-> | % m.153
      d''8 r4 g''8 c'''8 r4 a''8 | % m.154
      g''8 r4 f''8 d'''8 r4 g''8 | % m.155
      c'''8 r4 g''8 c'''8 r4 c'''8 | % m.156
      a''8 r4 d''8 c'''8-> r4 g''8 | % m.157
      d''8 r4 a''8-> f''8 r4 f''8 | % m.158
      a''8 r4 d''8 f''8 r4 c'''8 | % m.159
      <f' a' e''>1\mf | % m.160
      <d' a' f''>1 | % m.161
      a''8-> r4 a''8 f''8 r4 g''8-> | % m.162
      c'''8 r4 g''8 d''8 r4 f''8 | % m.163
      g''8 r4 a''8 g''8 r4 g''8 | % m.164
      d''8 r4 g''8 d''8 r4 d''8 | % m.165
      f''8 r4 c'''8 d''8-> r4 g''8 | % m.166
      c'''8 r4 f''8-> a''8 r4 a''8 | % m.167
      f''8 r4 c'''8 a''8 r4 d''8 | % m.168
      f''8 r4 a''8 f''8 r4 a''8 | % m.169
      f''8 r4 f''8 g''8 r4 a''8 | % m.170
      f''8-> r4 f''8 a''8 r4 g''8-> | % m.171
      d''8 r4 g''8 c'''8 r4 a''8 | % m.172
      g''8 r4 f''8 g''8 r4 g''8 | % m.173
      c'''8 r4 g''8 c'''8 r4 c'''8 | % m.174
      a''8 r4 d''8 c'''8-> r4 g''8 | % m.175
      d''8 r4 a''8-> f''8 r4 f''8 | % m.176
      a''8 r4 d''8 f''8 r4 c'''8 | % m.177
      a''8 r4 f''8 a''8 r4 f''8 | % m.178
      a''8 r4 a''8 g''8 r4 f''8 | % m.179
      a''8-> r4 a''8 f''8 r4 g''8-> | % m.180
      c'''8 r4 g''8 d''8 r4 f''8 | % m.181
      g''8 r4 a''8 g''8 r4 g''8 | % m.182
      d''8 r4 g''8 d''8 r4 d''8 | % m.183
      f''8 r4 c'''8 d''8-> r4 g''8 | % m.184
      c'''8 r4 f''8-> a''8 r4 a''8 | % m.185
      f''8 r4 c'''8 a''8 r4 d''8 | % m.186
      f''8 r4 a''8 f''8 r4 a''8 | % m.187
      f''8 r4 f''8 g''8 r4 a''8 | % m.188
      f''8-> r4 f''8 a''8 r4 g''8-> | % m.189
      d''8 r4 g''8 c'''8 r4 a''8 | % m.190
      g''8 r4 f''8 g''8 r4 g''8 | % m.191
      c'''8 r4 g''8 c'''8 r4 c'''8 | % m.192
      a''8 r4 d''8 c'''8-> r4 g''8 | % m.193
      <d' g' c''>1\mf | % m.194
      <d' g' d''>1 | % m.195
      a''8->\mf r4 a''8 f''8 r4 g''8-> | % m.196
      c'''8 r4 g''8 d''8 r4 f''8 | % m.197
      g''8 r4 a''8 g''8 r4 g''8 | % m.198
      a''8 r4 g''8 a''8 r4 a''8 | % m.199
      f''8 r4 c'''8 a''8-> r4 g''8 | % m.200
      c'''8 r4 f''8-> a''8 r4 a''8 | % m.201
      f''8 r4 c'''8 a''8 r4 a''8 | % m.202
      c'''8 r4 a''8 f''8 r4 a''8 | % m.203
      f''8 r4 f''8 g''8 r4 a''8 | % m.204
      f''8-> r4 c'''8 a''8 r4 g''8-> | % m.205
      a''8 r4 g''8 c'''8 r4 e'''8 | % m.206
      g''8 r4 f''8 g''8 r4 g''8 | % m.207
      c'''8 r4 g''8 c'''8 r4 c'''8 | % m.208
      a''8 r4 a''8 c'''8-> r4 g''8 | % m.209
      a''8 r4 a''8-> f''8 r4 c'''8 | % m.210
      e'''8 r4 a''8 c'''8 r4 c'''8 | % m.211
      a''8 r4 c'''8 e'''8 r4 c'''8 | % m.212
      e'''8 r4 e'''8 d'''8 r4 f''8 | % m.213
      e'''8-> r4 a''8 f''8 r4 d'''8-> | % m.214
      g'''8 r4 g''8 a''8 r4 f''8 | % m.215
      g''8 r4 e'''8 d'''8 r4 g''8 | % m.216
      a''8 r4 g''8 a''8 r4 a''8 | % m.217
      c'''8 r4 g'''8 a''8-> r4 d'''8 | % m.218
      g'''8 r4 c'''8-> e'''8 r4 e'''8 | % m.219
      f''8 r4 g'''8 e'''8 r4 a''8 | % m.220
      c'''8 r4 e'''8 c'''8 r4 e'''8 | % m.221
      c'''8 r4 c'''8 g''8 r4 e'''8 | % m.222
      c'''8-> r4 c'''8 e'''8 r4 g''8-> | % m.223
      a''8 r4 d'''8 g'''8 r4 e'''8 | % m.224
      d'''8 r4 c'''8 d'''8 r4 d'''8 | % m.225
      a''8->\ff r4 a''8 f''8 r4 g''8-> | % m.226
      c'''8 r4 g''8 d''8 r4 a''8 | % m.227
      f''8 r4 a''8-> f''8 r4 f''8 | % m.228
      a''8 r4 d''8 f''8 r4 f''8 | % m.229
      a''8 r4 a''8 g''8 r4 a''8 | % m.230
      g''8 r4 a''8-> g''8 r4 c'''8 | % m.231
      a''8 r4 f''8 g''8 r4 g''8 | % m.232
      d''8 r4 d''8 g''8-> r4 d''8-> | % m.233
      f''8\fff a''8 f''8-> a''8 a''8-> g''8 g''8-> c'''8 | % m.234
      c'''8-> a''8 f''8 a''8-> f''8 g''8 f''8-> g''8 | % m.235
      d''8 g''8-> d''8 d''8-> f''8 f''8-> a''8 a''8-> | % m.236
      g''8 g''8-> c'''8 c'''8-> a''8 a''8-> f''8 f''8-> | % m.237
      g''8 g''8-> d''8 d''8-> f''8 f''8-> a''8 a''8-> | % m.238
      d''8->\fff a''8-> d''8-> r2 r8 | % m.239
      R1 \bar "||" | % m.240
    }
    \new Staff {
      \clef bass
      \time 4/4
      d8->\mp r8 a8 r4 a8 g8 r8 | % m.1
      a8 r8 a8-> r4 a8 f8 r8 | % m.2
      c'8 r8 f8 r4 f8 c'8-> r8 | % m.3
      f8 r8 d8 r4 f8 g8 r8 | % m.4
      f8-> r8 d8 r4 d8 f8 r8 | % m.5
      g8 r8 d8-> r4 g8 c'8 r8 | % m.6
      a8 r8 c'8 r4 g8 a8-> r8 | % m.7
      c'8 r8 f8 r4 c'8 a8 r8 | % m.8
      c'8-> r8 f8 r4 f8 g8 r8 | % m.9
      f8 r8 f8-> r4 f8 a8 r8 | % m.10
      d8 r8 a8 r4 a8 d8-> r8 | % m.11
      a8 r8 c'8 r4 a8 g8 r8 | % m.12
      a8-> r8 c'8 r4 c'8 a8 r8 | % m.13
      g8 r8 c'8-> r4 g8 d8 r8 | % m.14
      f8 r8 d8 r4 g8 f8-> r8 | % m.15
      d8 r8 a8 r4 d8 f8 r8 | % m.16
      d8-> r8 a8 r4 a8 g8 r8 | % m.17
      a8 r8 a8-> r4 a8 f8 r8 | % m.18
      c'8 r8 f8 r4 f8 c'8-> r8 | % m.19
      f8 r8 d8 r4 f8 g8 r8 | % m.20
      f8-> r8 d8 r4 d8 f8 r8 | % m.21
      g8 r8 d8-> r4 g8 c'8 r8 | % m.22
      a8 r8 c'8 r4 g8 a8-> r8 | % m.23
      c'8 r8 f8 r4 c'8 a8 r8 | % m.24
      c'8->\mf r8 f8 r4 f8 g8 r8 | % m.25
      f8 r8 f8-> r4 f8 a8 r8 | % m.26
      d8 r8 a8 r4 a8 d8-> r8 | % m.27
      a8 r8 c'8 r4 a8 g8 r8 | % m.28
      a8-> r8 c'8 r4 c'8 a8 r8 | % m.29
      g8 r8 c'8-> r4 g8 d8 r8 | % m.30
      f8 r8 d8 r4 g8 f8-> r8 | % m.31
      d8 r8 a8 r4 d8 f8 r8 | % m.32
      d8-> r8 a8 r4 a8 g8 r8 | % m.33
      a8 r8 a8-> r4 a8 f8 r8 | % m.34
      c'8 r8 f8 r4 f8 c'8-> r8 | % m.35
      f8 r8 d8 r4 f8 g8 r8 | % m.36
      f8-> r8 d8 r4 d8 f8 r8 | % m.37
      g8 r8 d8-> r4 g8 c'8 r8 | % m.38
      a8 r8 c'8 r4 g8 a8-> r8 | % m.39
      c'8 r8 f8 r4 c'8 a8 r8 | % m.40
      c'8-> r8 f8 r4 f8 g8 r8 | % m.41
      f8 r8 f8-> r4 f8 a8 r8 | % m.42
      d8 r8 a8 r4 a8 d8-> r8 | % m.43
      a8 r8 c'8 r4 a8 g8 r8 | % m.44
      a8-> r8 c'8 r4 c'8 a8 r8 | % m.45
      g8 r8 c'8-> r4 g8 d8 r8 | % m.46
      f8 r8 d8 r4 g8 f8-> r8 | % m.47
      d8 r8 a8 r4 d8 f8 r8 | % m.48
      d8-> r8 a8 r4 a8 g8 r8 | % m.49
      a8 r8 a8-> r4 a8 f8 r8 | % m.50
      c'8 r8 f8 r4 f8 c'8-> r8 | % m.51
      f8 r8 d8 r4 f8 g8 r8 | % m.52
      f8-> r8 d8 r4 d8 dis8 r8 | % m.53
      g8 r8 d8-> r4 g8 c'8 r8 | % m.54
      a8 r8 c'8 r4 g8 a8-> r8 | % m.55
      c'8 r8 f8 r4 c'8 a8 r8 | % m.56
      c'8-> r8 f8 r4 f8 g8 r8 | % m.57
      dis8 r8 f8-> r4 dis8 fis8 r8 | % m.58
      d8 r8 fis8 r4 a8 d8-> r8 | % m.59
      fis8 r8 c'8 r4 fis8 g8 r8 | % m.60
      fis8-> r8 c'8 r4 c'8 a8 r8 | % m.61
      g8 r8 c'8-> r4 g8 d8 r8 | % m.62
      f8 r8 d8 r4 g8 f8-> r8 | % m.63
      d8 r8 fis8 r4 d8 dis8 r8 | % m.64
      d8-> r8 fis8 r4 fis8 g8 r8 | % m.65
      a8 r8 fis8-> r4 a8 f8 r8 | % m.66
      gis8 r8 f8 r4 dis8 gis8-> r8 | % m.67
      f8 r8 d8 r4 f8 g8 r8 | % m.68
      f8-> r8 d8 r4 d8 dis8 r8 | % m.69
      g8 r8 d8-> r4 g8 gis8 r8 | % m.70
      fis8\f r8 gis8 r4 g8 fis8-> r8 | % m.71
      gis8 r8 f8 r4 gis8 b8 r8 | % m.72
      gis8-> r8 f8 r4 f8 g8 r8 | % m.73
      dis8 r8 ais8-> r4 dis8 fis8 r8 | % m.74
      d8 r8 fis8 r4 b8 d8-> r8 | % m.75
      fis8 r8 gis8 r4 fis8 g8 r8 | % m.76
      fis8-> r8 gis8 r4 gis8 b8 r8 | % m.77
      g8 r8 gis8-> r4 cis8 d8 r8 | % m.78
      ais8 r8 d8 r4 g8 ais8-> r8 | % m.79
      d8 r8 fis8 r4 d8 dis8 r8 | % m.80
      d8-> r8 fis8 r4 fis8 g8 r8 | % m.81
      b8 r8 fis8-> r4 b8 ais8 r8 | % m.82
      gis8 r8 ais8 r4 dis8 gis8-> r8 | % m.83
      ais8 r8 a8 r4 ais8 cis8 r8 | % m.84
      ais8-> r8 a8 r4 a8 dis8 r8 | % m.85
      g8 r8 a8-> r4 g8 gis8 r8 | % m.86
      fis8 r8 gis8 r4 cis8 fis8-> r8 | % m.87
      gis8 r8 ais8 r4 gis8 b8 r8 | % m.88
      gis8-> r8 ais8 r4 ais8 cis8 r8 | % m.89
      c'8 r8 ais8-> r4 c'8 fis8 r8 | % m.90
      a8 r8 fis8 r4 b8 a8-> r8 | % m.91
      e8 r8 gis8 r4 e8 g8 r8 | % m.92
      e8-> r8 gis8 r4 gis8 b8 r8 | % m.93
      cis8 r8 gis8-> r4 cis8 a8 r8 | % m.94
      ais8 r8 a8 r4 g8 ais8-> r8 | % m.95
      a8 r8 e8 r4 a8 c'8 r8 | % m.96
      a8-> r8 e8 r4 e8 d8 r8 | % m.97
      b8 r8 e8-> r4 b8 ais8 r8 | % m.98
      gis8 r8 ais8 r4 c'8 gis8-> r8 | % m.99
      ais8 r8 a8 r4 ais8 cis8 r8 | % m.100
      ais8-> r8 a8 r4 a8 c'8 r8 | % m.101
      d8 r8 a8-> r4 d8 g8 r8 | % m.102
      e8 r8 g8 r4 cis8 e8-> r8 | % m.103
      g8 r8 ais8 r4 g8 b8 r8 | % m.104
      g8-> r8 ais8 r4 ais8 cis8 r8 | % m.105
      c'8 r8 ais8-> r4 c'8 e8 r8 | % m.106
      a8 r8 e8 r4 e8 a8-> r8 | % m.107
      e8 r8 g8 r4 e8 d8 r8 | % m.108
      e8-> r8 g8 r4 g8 e8 r8 | % m.109
      cis8 r8 g8-> r4 cis8 a8 r8 | % m.110
      c'8 r8 a8 r4 d8 c'8-> r8 | % m.111
      a8 r8 e8 r4 a8 c'8 r8 | % m.112
      a8-> r8 e8 r4 e8 d8 r8 | % m.113
      e8 r8 e8-> r4 e8 c'8 r8 | % m.114
      g8 r8 c'8 r4 c'8 g8-> r8 | % m.115
      <d, a,>1 | % m.116
      <ais,, f,>1 | % m.117
      <g, d>1 | % m.118
      <c, g,>1 | % m.119
      <a,, e,>1 | % m.120
      <d, a,>1 | % m.121
      <f, c>1 | % m.122
      <g, d>1 | % m.123
      <ais,, f,>1 | % m.124
      <a,, e,>1 | % m.125
      a8-> r8 e8 r4 e8 d8 r8 | % m.126
      e8 r8 e8-> r4 e8 c'8 r8 | % m.127
      g8 r8 c'8 r4 c'8 g8-> r8 | % m.128
      c'8 r8 a8 r4 c'8 d8 r8 | % m.129
      c'8-> r8 d8 r4 d8 c'8 r8 | % m.130
      d8 r8 d8-> r4 d8 g8 r8 | % m.131
      e8 r8 g8 r4 d8 e8-> r8 | % m.132
      g8 r8 c'8 r4 g8 e8 r8 | % m.133
      g8-> r8 c'8 r4 c'8 d8 r8 | % m.134
      f8 r8 c'8-> r4 f8 e8 r8 | % m.135
      d8 r8 e8 r4 e8 d8-> r8 | % m.136
      e8 r8 g8 r4 a8 d8 r8 | % m.137
      a8-> r8 g8 r4 g8 e8 r8 | % m.138
      d8 r8 g8-> r4 d8 d8 r8 | % m.139
      c'8 r8 d8 r4 d8 c'8-> r8 | % m.140
      d8 r8 a8 r4 d8 f8 r8 | % m.141
      d8-> r8 a8 r4 a8 g8 r8 | % m.142
      e8 r8 a8-> r4 e8 c'8 r8 | % m.143
      g8 r8 c'8 r4 f8 g8-> r8 | % m.144
      c'8 r8 d8 r4 c'8 d8 r8 | % m.145
      c'8-> r8 d8 r4 d8 f8 r8 | % m.146
      g8 r8 d8-> r4 g8 c'8 r8 | % m.147
      a8 r8 c'8 r4 d8 a8-> r8 | % m.148
      c'8 r8 c'8 r4 c'8 a8 r8 | % m.149
      c'8-> r8 c'8 r4 c'8 d8 r8 | % m.150
      f8 r8 c'8-> r4 f8 a8 r8 | % m.151
      d8 r8 a8 r4 a8 d8-> r8 | % m.152
      a8 r8 c'8 r4 a8 g8 r8 | % m.153
      a8-> r8 c'8 r4 c'8 a8 r8 | % m.154
      d8 r8 c'8-> r4 d8 d8 r8 | % m.155
      f8 r8 d8 r4 g8 f8-> r8 | % m.156
      d8 r8 a8 r4 d8 f8 r8 | % m.157
      d8-> r8 a8 r4 a8 g8 r8 | % m.158
      a8 r8 a8-> r4 a8 f8 r8 | % m.159
      <d, a,>1 | % m.160
      <ais,, f,>1 | % m.161
      d8-> r8 a8 r4 a8 g8 r8 | % m.162
      a8 r8 a8-> r4 a8 f8 r8 | % m.163
      c'8 r8 f8 r4 f8 c'8-> r8 | % m.164
      f8 r8 d8 r4 f8 g8 r8 | % m.165
      f8-> r8 d8 r4 d8 f8 r8 | % m.166
      g8 r8 d8-> r4 g8 c'8 r8 | % m.167
      a8 r8 c'8 r4 g8 a8-> r8 | % m.168
      c'8 r8 f8 r4 c'8 a8 r8 | % m.169
      c'8-> r8 f8 r4 f8 g8 r8 | % m.170
      f8 r8 f8-> r4 f8 a8 r8 | % m.171
      d8 r8 a8 r4 a8 d8-> r8 | % m.172
      a8 r8 c'8 r4 a8 g8 r8 | % m.173
      a8-> r8 c'8 r4 c'8 a8 r8 | % m.174
      g8 r8 c'8-> r4 g8 d8 r8 | % m.175
      f8 r8 d8 r4 g8 f8-> r8 | % m.176
      d8 r8 a8 r4 d8 f8 r8 | % m.177
      d8-> r8 a8 r4 a8 g8 r8 | % m.178
      a8 r8 a8-> r4 a8 f8 r8 | % m.179
      c'8 r8 f8 r4 f8 c'8-> r8 | % m.180
      f8 r8 d8 r4 f8 g8 r8 | % m.181
      f8-> r8 d8 r4 d8 f8 r8 | % m.182
      g8 r8 d8-> r4 g8 c'8 r8 | % m.183
      a8 r8 c'8 r4 g8 a8-> r8 | % m.184
      c'8 r8 f8 r4 c'8 a8 r8 | % m.185
      c'8-> r8 f8 r4 f8 g8 r8 | % m.186
      f8 r8 f8-> r4 f8 a8 r8 | % m.187
      d8 r8 a8 r4 a8 d8-> r8 | % m.188
      a8 r8 c'8 r4 a8 g8 r8 | % m.189
      a8-> r8 c'8 r4 c'8 a8 r8 | % m.190
      g8 r8 c'8-> r4 g8 d8 r8 | % m.191
      f8 r8 d8 r4 g8 f8-> r8 | % m.192
      d8 r8 a8 r4 d8 f8 r8 | % m.193
      <g, d>1 | % m.194
      <c, g,>1 | % m.195
      d8->\mf r8 a8 r4 a8 g8 r8 | % m.196
      a8 r8 a8-> r4 a8 f8 r8 | % m.197
      c'8 r8 f8 r4 f8 c'8-> r8 | % m.198
      f8 r8 a8 r4 f8 g8 r8 | % m.199
      f8-> r8 a8 r4 a8 f8 r8 | % m.200
      g8 r8 a8-> r4 g8 c'8 r8 | % m.201
      a8 r8 c'8 r4 g8 a8-> r8 | % m.202
      c'8 r8 f8 r4 c'8 a8 r8 | % m.203
      c'8-> r8 f8 r4 f8 g8 r8 | % m.204
      c'8 r8 f8-> r4 c'8 a8 r8 | % m.205
      a8 r8 a8 r4 a8 a8-> r8 | % m.206
      e8 r8 c'8 r4 e8 g8 r8 | % m.207
      e8-> r8 c'8 r4 c'8 a8 r8 | % m.208
      g8 r8 c'8-> r4 g8 a8 r8 | % m.209
      f8 r8 a8 r4 d8 f8-> r8 | % m.210
      a8 r8 e8 r4 a8 c'8 r8 | % m.211
      a8-> r8 e8 r4 e8 d8 r8 | % m.212
      a8 r8 e8-> r4 a8 f8 r8 | % m.213
      g8 r8 f8 r4 c'8 g8-> r8 | % m.214
      f8 r8 a8 r4 f8 g8 r8 | % m.215
      f8-> r8 a8 r4 a8 c'8 r8 | % m.216
      d8 r8 a8-> r4 d8 g8 r8 | % m.217
      e8 r8 g8 r4 g8 e8-> r8 | % m.218
      g8 r8 f8 r4 g8 e8 r8 | % m.219
      g8-> r8 c'8 r4 c'8 g8 r8 | % m.220
      c'8 r8 c'8-> r4 c'8 e8 r8 | % m.221
      a8 r8 e8 r4 e8 a8-> r8 | % m.222
      e8 r8 g8 r4 e8 d8 r8 | % m.223
      e8-> r8 g8 r4 g8 e8 r8 | % m.224
      d8 r8 g8-> r4 d8 a8 r8 | % m.225
      d8->\ff r8 a8 r4 a8 f8 r8 | % m.226
      a8 r8 c'8 r4 g8 a8-> r8 | % m.227
      c'8 r8 f8 r4 a8 f8 r8 | % m.228
      d8 r8 a8 r4 a8-> f8 r8 | % m.229
      d8 r8 g8 r4 a8 g8-> r8 | % m.230
      f8 r8 g8 r4 a8 f8-> r8 | % m.231
      g8 r8 g8 r4 g8-> c'8 r8 | % m.232
      f8 r8 a8 r4 f8 g8 r8 | % m.233
      g8\fff d8 g8-> d8 d8-> f8 f8-> a8 | % m.234
      a8-> g8 c'8 g8-> c'8 a8 c'8-> a8 | % m.235
      f8 a8-> f8 f8-> g8 g8-> d8 d8-> | % m.236
      f8 f8-> a8 a8-> g8 g8-> c'8 c'8-> | % m.237
      a8 a8-> f8 f8-> g8 g8-> d8 d8-> | % m.238
      d8->\fff a8-> d8-> r2 r8 | % m.239
      R1 \bar "||" | % m.240
    }
  >>
    \new PianoStaff \with {
    instrumentName = "Piano II"
    shortInstrumentName = "Pno. II"
    midiInstrument = "acoustic grand"
  } <<
    \new Staff {
      \clef treble
      \time 4/4
      r8 c'''8\mp a''8 r4 d''8 f''8 r8 | % m.1
      r8 g''8 d''8 r4 f''8-> a''8 r8 | % m.2
      r8 a''8 f''8 r4 f''8 g''8 r8 | % m.3
      r8 a''8 g''8-> r4 a''8 a''8-> r8 | % m.4
      r8 a''8 f''8 r4 g''8 d''8 r8 | % m.5
      r8 g''8 c'''8 r4 a''8 g''8 r8 | % m.6
      r8 c'''8 a''8 r4 d''8 f''8-> r8 | % m.7
      r8 f''8 a''8 r4 f''8-> a''8 r8 | % m.8
      r8 c'''8-> a''8 r4 d''8 g''8-> r8 | % m.9
      r8 a''8 g''8 r4 f''8 a''8-> r8 | % m.10
      r8 a''8 f''8 r4 g''8 d''8 r8 | % m.11
      r8 d''8-> f''8 r4 c'''8 a''8 r8 | % m.12
      r8 c'''8 a''8 r4 g''8 d''8 r8 | % m.13
      r8 f''8-> a''8 r4 a''8 f''8 r8 | % m.14
      r8 c'''8-> a''8 r4 d''8 g''8-> r8 | % m.15
      r8 a''8 g''8 r4 g''8 c'''8 r8 | % m.16
      r8 g''8 d''8 r4 g''8 d''8 r8 | % m.17
      r8 a''8 g''8 r4 c'''8 a''8 r8 | % m.18
      r8 d''8 f''8 r4 g''8 d''8 r8 | % m.19
      r8 f''8-> a''8 r4 a''8 f''8 r8 | % m.20
      r8 f''8 g''8 r4 a''8 g''8-> r8 | % m.21
      r8 a''8 a''8-> r4 a''8 f''8 r8 | % m.22
      r8 g''8 d''8 r4 g''8 c'''8 r8 | % m.23
      r8 a''8 g''8 r4 c'''8 a''8 r8 | % m.24
      r8 d''8\mf f''8-> r4 f''8 a''8 r8 | % m.25
      r8 f''8-> a''8 r4 c'''8-> a''8 r8 | % m.26
      r8 d''8 g''8-> r4 a''8 g''8 r8 | % m.27
      r8 f''8 a''8-> r4 a''8 f''8 r8 | % m.28
      r8 g''8 d''8 r4 d''8-> f''8 r8 | % m.29
      r8 c'''8 a''8 r4 c'''8 a''8 r8 | % m.30
      r8 g''8 d''8 r4 f''8-> a''8 r8 | % m.31
      r8 a''8 f''8 r4 c'''8-> a''8 r8 | % m.32
      r8 d''8 g''8-> r4 a''8 g''8 r8 | % m.33
      r8 g''8 c'''8 r4 g''8 d''8 r8 | % m.34
      r8 g''8 d''8 r4 a''8 g''8 r8 | % m.35
      r8 c'''8 a''8 r4 d''8 f''8 r8 | % m.36
      r8 g''8 d''8 r4 f''8-> a''8 r8 | % m.37
      r8 a''8 f''8 r4 f''8 g''8 r8 | % m.38
      r8 a''8 g''8-> r4 a''8 a''8-> r8 | % m.39
      r8 a''8 f''8 r4 g''8 d''8 r8 | % m.40
      r8 g''8 c'''8 r4 a''8 g''8 r8 | % m.41
      r8 c'''8 a''8 r4 d''8 f''8-> r8 | % m.42
      r8 f''8 a''8 r4 f''8-> a''8 r8 | % m.43
      r8 c'''8-> a''8 r4 d''8 g''8-> r8 | % m.44
      r8 a''8 g''8 r4 f''8 a''8-> r8 | % m.45
      r8 a''8 f''8 r4 g''8 d''8 r8 | % m.46
      r8 d''8-> f''8 r4 c'''8 a''8 r8 | % m.47
      r8 c'''8 a''8 r4 g''8 d''8 r8 | % m.48
      r8 f''8-> a''8 r4 a''8 f''8 r8 | % m.49
      r8 c'''8-> a''8 r4 d''8 g''8-> r8 | % m.50
      r8 a''8 g''8 r4 g''8 c'''8 r8 | % m.51
      r8 g''8 d''8 r4 g''8 d''8 r8 | % m.52
      r8 a''8 g''8 r4 c'''8 a''8 r8 | % m.53
      r8 d''8 dis''8 r4 g''8 d''8 r8 | % m.54
      r8 dis''8-> a''8 r4 a''8 f''8 r8 | % m.55
      r8 f''8 g''8 r4 a''8 g''8-> r8 | % m.56
      r8 fis''8 fis''8-> r4 a''8 f''8 r8 | % m.57
      r8 g''8 d''8 r4 g''8 c'''8 r8 | % m.58
      r8 fis''8 g''8 r4 c'''8 a''8 r8 | % m.59
      r8 d''8 f''8-> r4 dis''8 fis''8 r8 | % m.60
      r8 dis''8-> fis''8 r4 c'''8-> a''8 r8 | % m.61
      r8 d''8 g''8-> r4 fis''8 g''8 r8 | % m.62
      r8 f''8 fis''8-> r4 a''8 f''8 r8 | % m.63
      r8 g''8 d''8 r4 d''8-> dis''8 r8 | % m.64
      r8 c'''8 a''8 r4 gis''8 a''8 r8 | % m.65
      r8 g''8 d''8 r4 dis''8-> fis''8 r8 | % m.66
      r8 a''8 f''8 r4 gis''8-> a''8 r8 | % m.67
      r8 d''8 g''8-> r4 fis''8 g''8 r8 | % m.68
      r8 g''8 gis''8 r4 g''8 d''8 r8 | % m.69
      r8 g''8 d''8 r4 fis''8 g''8 r8 | % m.70
      r8 gis''8\f b''8 r4 d''8 dis''8 r8 | % m.71
      r8 g''8 d''8 r4 dis''8-> fis''8 r8 | % m.72
      r8 b''8 f''8 r4 f''8 g''8 r8 | % m.73
      r8 fis''8 g''8-> r4 fis''8 fis''8-> r8 | % m.74
      r8 b''8 ais''8 r4 g''8 d''8 r8 | % m.75
      r8 g''8 gis''8 r4 fis''8 g''8 r8 | % m.76
      r8 gis''8 b''8 r4 d''8 ais''8-> r8 | % m.77
      r8 dis''8 fis''8 r4 dis''8-> fis''8 r8 | % m.78
      r8 gis''8-> b''8 r4 d''8 cis'''8-> r8 | % m.79
      r8 fis''8 g''8 r4 ais''8 fis''8-> r8 | % m.80
      r8 b''8 ais''8 r4 cis'''8 d''8 r8 | % m.81
      r8 d''8-> dis''8 r4 gis''8 b''8 r8 | % m.82
      r8 gis''8 b''8 r4 cis'''8 a''8 r8 | % m.83
      r8 dis''8-> fis''8 r4 b''8 ais''8 r8 | % m.84
      r8 gis''8-> b''8 r4 a''8 cis'''8-> r8 | % m.85
      r8 fis''8 g''8 r4 g''8 gis''8 r8 | % m.86
      r8 cis'''8 a''8 r4 cis'''8 a''8 r8 | % m.87
      r8 fis''8 g''8 r4 gis''8 b''8 r8 | % m.88
      r8 a''8 c'''8 r4 cis'''8 a''8 r8 | % m.89
      r8 c'''8-> fis''8 r4 b''8 ais''8 r8 | % m.90
      r8 ais''8 cis'''8 r4 fis''8 cis'''8-> r8 | % m.91
      r8 e'''8 e'''8-> r4 b''8 ais''8 r8 | % m.92
      r8 cis'''8 a''8 r4 g''8 gis''8 r8 | % m.93
      r8 e'''8 g''8 r4 gis''8 b''8 r8 | % m.94
      r8 a''8 ais''8-> r4 c'''8 e'''8 r8 | % m.95
      r8 c'''8-> e'''8 r4 gis''8-> b''8 r8 | % m.96
      r8 a''8 cis'''8-> r4 e'''8 d'''8 r8 | % m.97
      r8 ais''8 e'''8-> r4 b''8 ais''8 r8 | % m.98
      r8 cis'''8 a''8 r4 a''8-> c'''8 r8 | % m.99
      r8 gis''8 b''8 r4 g''8 b''8 r8 | % m.100
      r8 cis'''8 a''8 r4 c'''8-> e'''8 r8 | % m.101
      r8 b''8 ais''8 r4 g''8-> b''8 r8 | % m.102
      r8 a''8 cis'''8-> r4 e'''8 d'''8 r8 | % m.103
      r8 d'''8 g''8 r4 cis'''8 a''8 r8 | % m.104
      r8 cis'''8 a''8 r4 e'''8 d'''8 r8 | % m.105
      r8 g''8 e'''8 r4 a''8 c'''8 r8 | % m.106
      r8 cis'''8 a''8 r4 c'''8-> e'''8 r8 | % m.107
      r8 e'''8 ais''8 r4 ais''8 cis'''8 r8 | % m.108
      r8 e'''8 cis'''8-> r4 e'''8 e'''8-> r8 | % m.109
      r8 e'''8 c'''8 r4 cis'''8 a''8 r8 | % m.110
      r8 d'''8 g''8 r4 e'''8 d'''8 r8 | % m.111
      r8 g''8 e'''8 r4 a''8 c'''8-> r8 | % m.112
      r8 c'''8 e'''8 r4 c'''8-> e'''8 r8 | % m.113
      r8 g''8-> e'''8 r4 a''8 d'''8-> r8 | % m.114
      r8 e'''8 d'''8 r4 c'''8 e'''8-> r8 | % m.115
      <a' d'' f''>1\mp | % m.116
      <f' ais' d''>1 | % m.117
      <f' ais' d''>1 | % m.118
      <g' c'' d''>1 | % m.119
      <a' d'' e''>1 | % m.120
      <a' d'' f''>1 | % m.121
      <a' c'' e''>1 | % m.122
      <g' d'' g''>1 | % m.123
      <f' ais' d''>1 | % m.124
      <a' e'' a''>1 | % m.125
      r8 gis''8 b''8 r4 d''8 dis''8 r8 | % m.126
      r8 cis'''8 d''8 r4 dis''8-> fis''8 r8 | % m.127
      r8 b''8 ais''8 r4 ais''8 cis'''8 r8 | % m.128
      r8 fis''8 cis'''8-> r4 fis''8 fis''8-> r8 | % m.129
      r8 b''8 ais''8 r4 cis'''8 d''8 r8 | % m.130
      r8 g''8 gis''8 r4 fis''8 g''8 r8 | % m.131
      r8 gis''8 b''8 r4 d''8 ais''8-> r8 | % m.132
      r8 dis''8 fis''8 r4 dis''8-> fis''8 r8 | % m.133
      r8 gis''8-> b''8 r4 d''8 cis'''8-> r8 | % m.134
      r8 fis''8 g''8 r4 ais''8 fis''8-> r8 | % m.135
      r8 b''8 ais''8 r4 cis'''8 d''8 r8 | % m.136
      r8 d''8-> dis''8 r4 gis''8 b''8 r8 | % m.137
      r8 gis''8 b''8 r4 cis'''8 d''8 r8 | % m.138
      r8 dis''8-> fis''8 r4 b''8 ais''8 r8 | % m.139
      r8 gis''8-> b''8 r4 d''8 cis'''8-> r8 | % m.140
      r8 fis''8 g''8 r4 g''8 gis''8 r8 | % m.141
      r8 cis'''8 d''8 r4 cis'''8 d''8 r8 | % m.142
      r8 fis''8 g''8 r4 gis''8 b''8 r8 | % m.143
      r8 d''8 dis''8 r4 cis'''8 d''8 r8 | % m.144
      r8 dis''8-> fis''8 r4 b''8 ais''8 r8 | % m.145
      r8 ais''8 cis'''8 r4 fis''8 cis'''8-> r8 | % m.146
      r8 fis''8 fis''8-> r4 b''8 ais''8 r8 | % m.147
      r8 cis'''8 d''8 r4 g''8 gis''8 r8 | % m.148
      r8 fis''8 g''8 r4 gis''8 b''8 r8 | % m.149
      r8 d''8 ais''8-> r4 dis''8 fis''8 r8 | % m.150
      r8 dis''8-> fis''8 r4 gis''8-> b''8 r8 | % m.151
      r8 d''8 cis'''8-> r4 fis''8 g''8 r8 | % m.152
      r8 ais''8 fis''8-> r4 b''8 ais''8 r8 | % m.153
      r8 cis'''8 d''8 r4 d''8-> dis''8 r8 | % m.154
      r8 gis''8 b''8 r4 gis''8 b''8 r8 | % m.155
      r8 cis'''8 d''8 r4 dis''8-> fis''8 r8 | % m.156
      r8 b''8 ais''8 r4 gis''8-> b''8 r8 | % m.157
      r8 d''8 cis'''8-> r4 fis''8 g''8 r8 | % m.158
      r8 g''8 gis''8 r4 cis'''8 d''8 r8 | % m.159
      <a' d'' f''>1\mf | % m.160
      <f' ais' d''>1 | % m.161
      r8 gis''8 b''8 r4 d''8 dis''8 r8 | % m.162
      r8 cis'''8 d''8 r4 dis''8-> fis''8 r8 | % m.163
      r8 b''8 ais''8 r4 ais''8 cis'''8 r8 | % m.164
      r8 fis''8 cis'''8-> r4 fis''8 fis''8-> r8 | % m.165
      r8 b''8 ais''8 r4 cis'''8 a''8 r8 | % m.166
      r8 g''8 gis''8 r4 fis''8 g''8 r8 | % m.167
      r8 gis''8 b''8 r4 a''8 ais''8-> r8 | % m.168
      r8 c'''8 fis''8 r4 c'''8-> fis''8 r8 | % m.169
      r8 gis''8-> b''8 r4 a''8 cis'''8-> r8 | % m.170
      r8 fis''8 g''8 r4 ais''8 fis''8-> r8 | % m.171
      r8 b''8 ais''8 r4 cis'''8 a''8 r8 | % m.172
      r8 a''8-> c'''8 r4 gis''8 b''8 r8 | % m.173
      r8 gis''8 b''8 r4 cis'''8 a''8 r8 | % m.174
      r8 c'''8-> e'''8 r4 b''8 ais''8 r8 | % m.175
      r8 gis''8-> b''8 r4 a''8 cis'''8-> r8 | % m.176
      r8 e'''8 d'''8 r4 d'''8 gis''8 r8 | % m.177
      r8 cis'''8 a''8 r4 cis'''8 a''8 r8 | % m.178
      r8 e'''8 d'''8 r4 gis''8 b''8 r8 | % m.179
      r8 a''8 c'''8 r4 cis'''8 a''8 r8 | % m.180
      r8 c'''8-> e'''8 r4 b''8 ais''8 r8 | % m.181
      r8 ais''8 cis'''8 r4 e'''8 cis'''8-> r8 | % m.182
      r8 e'''8 e'''8-> r4 b''8 ais''8 r8 | % m.183
      r8 cis'''8 a''8 r4 d'''8 g''8 r8 | % m.184
      r8 e'''8 d'''8 r4 g''8 e'''8 r8 | % m.185
      r8 a''8 ais''8-> r4 c'''8 e'''8 r8 | % m.186
      r8 c'''8-> e'''8 r4 g''8-> e'''8 r8 | % m.187
      r8 a''8 cis'''8-> r4 e'''8 d'''8 r8 | % m.188
      r8 c'''8 e'''8-> r4 e'''8 c'''8 r8 | % m.189
      r8 cis'''8 a''8 r4 a''8-> c'''8 r8 | % m.190
      r8 g''8 e'''8 r4 g''8 e'''8 r8 | % m.191
      r8 d'''8 a''8 r4 c'''8-> e'''8 r8 | % m.192
      r8 e'''8 c'''8 r4 g''8-> e'''8 r8 | % m.193
      <f' ais' d''>1\mf | % m.194
      <g' c'' d''>1 | % m.195
      r8 gis''8\mf b''8 r4 d''8 dis''8 r8 | % m.196
      r8 cis'''8 d''8 r4 dis''8-> fis''8 r8 | % m.197
      r8 b''8 ais''8 r4 ais''8 cis'''8 r8 | % m.198
      r8 fis''8 cis'''8-> r4 fis''8 fis''8-> r8 | % m.199
      r8 b''8 ais''8 r4 cis'''8 d''8 r8 | % m.200
      r8 g''8 gis''8 r4 fis''8 g''8 r8 | % m.201
      r8 gis''8 b''8 r4 d''8 ais''8-> r8 | % m.202
      r8 f''8 fis''8 r4 f''8-> fis''8 r8 | % m.203
      r8 gis''8-> b''8 r4 d''8 cis'''8-> r8 | % m.204
      r8 fis''8 g''8 r4 ais''8 fis''8-> r8 | % m.205
      r8 b''8 ais''8 r4 cis'''8 d''8 r8 | % m.206
      r8 d''8-> f''8 r4 gis''8 b''8 r8 | % m.207
      r8 gis''8 b''8 r4 cis'''8 d''8 r8 | % m.208
      r8 f''8-> a''8 r4 b''8 ais''8 r8 | % m.209
      r8 gis''8-> b''8 r4 d''8 cis'''8-> r8 | % m.210
      r8 a''8 g''8 r4 g''8 gis''8 r8 | % m.211
      r8 cis'''8 d''8 r4 cis'''8 d''8 r8 | % m.212
      r8 a''8 g''8 r4 c'''8 b''8 r8 | % m.213
      r8 d''8 f''8 r4 cis'''8 d''8 r8 | % m.214
      r8 f''8-> a''8 r4 b''8 ais''8 r8 | % m.215
      r8 ais''8 cis'''8 r4 a''8 cis'''8-> r8 | % m.216
      r8 a''8 a''8-> r4 a''8 ais''8 r8 | % m.217
      r8 cis'''8 d''8 r4 g''8 c'''8 r8 | % m.218
      r8 a''8 g''8 r4 c'''8 a''8 r8 | % m.219
      r8 d''8 f''8-> r4 f''8 a''8 r8 | % m.220
      r8 f''8-> a''8 r4 c'''8-> a''8 r8 | % m.221
      r8 d''8 cis'''8-> r4 a''8 g''8 r8 | % m.222
      r8 f''8 a''8-> r4 a''8 f''8 r8 | % m.223
      r8 cis'''8 d''8 r4 d''8-> f''8 r8 | % m.224
      r8 c'''8 a''8 r4 c'''8 a''8 r8 | % m.225
      r8 gis''8\ff b''8 r4 d''8 dis''8 r8 | % m.226
      r8 d''8 dis''8 r4 gis''8 dis''8-> r8 | % m.227
      r8 gis''8 b''8 r4 ais''8 cis'''8 r8 | % m.228
      r8 cis'''8-> d''8 r4 fis''8-> g''8 r8 | % m.229
      r8 b''8-> ais''8 r4 f''8 d''8-> r8 | % m.230
      r8 g''8 gis''8 r4 b''8 ais''8-> r8 | % m.231
      r8 f''8-> a''8 r4 gis''8-> b''8 r8 | % m.232
      r8 cis'''8-> d''8 r4 g''8 gis''8 r8 | % m.233
      ais''8\fff cis'''8 d''8-> f''8 g''8-> c'''8 ais''8-> cis'''8 | % m.234
      f''8-> a''8 g''8 c'''8-> a''8 ais''8 cis'''8-> d''8 | % m.235
      f''8 a''8-> g''8 a''8-> ais''8 d''8-> f''8 g''8-> | % m.236
      c'''8 f''8-> cis'''8 f''8-> a''8 c'''8-> a''8 cis'''8-> | % m.237
      d''8 a''8-> g''8 a''8-> f''8 d''8-> f''8 g''8-> | % m.238
      d''8->\fff a''8-> d''8-> r2 r8 | % m.239
      R1 \bar "||" | % m.240
    }
    \new Staff {
      \clef bass
      \time 4/4
      r8 g8\mp r8 a8 f8 r4 f8 | % m.1
      r8 f8-> r8 d8 f8 r4 c8 | % m.2
      r8 f8 r8 g8 c8 r4 g8 | % m.3
      r8 a8 r8 c8-> a8 r4 d8 | % m.4
      r8 f8-> r8 d8 f8 r4 f8 | % m.5
      r8 g8 r8 g8 c8 r4 g8 | % m.6
      r8 c8-> r8 f8 g8 r4 f8-> | % m.7
      r8 d8 r8 a8 d8-> r4 g8 | % m.8
      r8 a8 r8 g8 c8 r4 c8-> | % m.9
      r8 f8 r8 f8-> g8 r4 a8 | % m.10
      r8 c8 r8 f8 a8 r4 a8 | % m.11
      r8 g8 r8 a8 f8 r4 f8 | % m.12
      r8 d8 r8 f8-> g8 r4 a8 | % m.13
      r8 f8 r8 g8 a8-> r4 a8 | % m.14
      r8 g8 r8 c8-> a8 r4 d8 | % m.15
      r8 f8-> r8 d8 f8 r4 f8 | % m.16
      r8 g8 r8 a8 a8-> r4 a8 | % m.17
      r8 c8-> r8 f8 g8 r4 d8 | % m.18
      r8 a8 r8 c8 d8-> r4 g8 | % m.19
      r8 a8 r8 g8 c8 r4 c8-> | % m.20
      r8 f8 r8 d8 f8 r4 d8 | % m.21
      r8 a8 r8 f8 a8 r4 g8 | % m.22
      r8 a8 r8 g8 d8 r4 f8 | % m.23
      r8 d8 r8 f8-> g8 r4 a8 | % m.24
      r8 f8\mf r8 g8 c8 r4 g8 | % m.25
      r8 a8 r8 c8-> a8 r4 f8-> | % m.26
      r8 d8 r8 a8 g8 r4 f8 | % m.27
      r8 g8 r8 a8 a8-> r4 a8 | % m.28
      r8 c8-> r8 f8 g8 r4 f8-> | % m.29
      r8 d8 r8 a8 d8-> r4 g8 | % m.30
      r8 g8 r8 a8 f8 r4 c8-> | % m.31
      r8 f8 r8 d8 f8 r4 d8 | % m.32
      r8 a8 r8 f8 a8 r4 a8 | % m.33
      r8 g8 r8 a8 f8 r4 f8 | % m.34
      r8 f8-> r8 d8 f8 r4 c8 | % m.35
      r8 f8 r8 g8 c8 r4 g8 | % m.36
      r8 a8 r8 c8-> a8 r4 d8 | % m.37
      r8 f8-> r8 d8 f8 r4 f8 | % m.38
      r8 g8 r8 g8 c8 r4 g8 | % m.39
      r8 c8-> r8 f8 g8 r4 f8-> | % m.40
      r8 d8 r8 a8 d8-> r4 g8 | % m.41
      r8 a8 r8 g8 c8 r4 c8-> | % m.42
      r8 f8 r8 f8-> g8 r4 a8 | % m.43
      r8 c8 r8 f8 a8 r4 a8 | % m.44
      r8 g8 r8 a8 f8 r4 f8 | % m.45
      r8 d8 r8 f8-> g8 r4 a8 | % m.46
      r8 f8 r8 g8 a8-> r4 a8 | % m.47
      r8 g8 r8 c8-> a8 r4 d8 | % m.48
      r8 f8-> r8 d8 f8 r4 f8 | % m.49
      r8 g8 r8 a8 a8-> r4 a8 | % m.50
      r8 c8-> r8 f8 g8 r4 d8 | % m.51
      r8 a8 r8 c8 d8-> r4 g8 | % m.52
      r8 a8 r8 g8 c8 r4 c8-> | % m.53
      r8 f8 r8 d8 dis8 r4 d8 | % m.54
      r8 a8 r8 dis8 a8 r4 g8 | % m.55
      r8 a8 r8 g8 d8 r4 f8 | % m.56
      r8 d8 r8 f8-> g8 r4 fis8 | % m.57
      r8 dis8 r8 g8 c8 r4 g8 | % m.58
      r8 a8 r8 c8-> a8 r4 f8-> | % m.59
      r8 d8 r8 fis8 g8 r4 dis8 | % m.60
      r8 g8 r8 a8 fis8-> r4 a8 | % m.61
      r8 c8-> r8 f8 g8 r4 f8-> | % m.62
      r8 d8 r8 fis8 d8-> r4 g8 | % m.63
      r8 g8 r8 a8 f8 r4 c8-> | % m.64
      r8 f8 r8 d8 dis8 r4 d8 | % m.65
      r8 fis8 r8 dis8 fis8 r4 a8 | % m.66
      r8 g8 r8 a8 f8 r4 f8 | % m.67
      r8 f8-> r8 d8 dis8 r4 gis8 | % m.68
      r8 dis8 r8 g8 gis8 r4 g8 | % m.69
      r8 b,8 r8 gis8-> b,8 r4 d8 | % m.70
      r8 f8->\f r8 d8 dis8 r4 dis8 | % m.71
      r8 g8 r8 g8 gis8 r4 g8 | % m.72
      r8 gis8-> r8 f8 g8 r4 f8-> | % m.73
      r8 d8 r8 fis8 d8-> r4 g8 | % m.74
      r8 b,8 r8 g8 gis8 r4 gis8-> | % m.75
      r8 ais8 r8 ais8-> g8 r4 fis8 | % m.76
      r8 gis8 r8 dis8 fis8 r4 b,8 | % m.77
      r8 g8 r8 b,8 ais8 r4 ais8 | % m.78
      r8 d8 r8 ais8-> cis8 r4 fis8 | % m.79
      r8 dis8 r8 g8 fis8-> r4 b,8 | % m.80
      r8 cis8 r8 gis8-> b,8 r4 d8 | % m.81
      r8 ais8-> r8 d8 dis8 r4 dis8 | % m.82
      r8 g8 r8 b,8 fis8-> r4 b,8 | % m.83
      r8 gis8-> r8 ais8 cis8 r4 a8 | % m.84
      r8 fis8 r8 gis8 a8-> r4 g8 | % m.85
      r8 b,8 r8 g8 gis8 r4 gis8-> | % m.86
      r8 ais8 r8 a8 dis8 r4 a8 | % m.87
      r8 fis8 r8 c8 fis8 r4 g8 | % m.88
      r8 b,8 r8 cis8 a8 r4 ais8 | % m.89
      r8 a8 r8 ais8-> cis8 r4 fis8 | % m.90
      r8 c8 r8 g8 gis8 r4 g8 | % m.91
      r8 b,8 r8 gis8-> b,8 r4 ais8-> | % m.92
      r8 a8 r8 e8 g8 r4 c8 | % m.93
      r8 g8 r8 b,8 e8-> r4 b,8 | % m.94
      r8 gis8-> r8 ais8 cis8 r4 ais8-> | % m.95
      r8 a8 r8 e8 a8-> r4 d8 | % m.96
      r8 d8 r8 b,8 ais8 r4 gis8-> | % m.97
      r8 ais8 r8 a8 c8 r4 a8 | % m.98
      r8 e8 r8 c8 e8 r4 b,8 | % m.99
      r8 d8 r8 b,8 ais8 r4 ais8 | % m.100
      r8 ais8-> r8 a8 c8 r4 g8 | % m.101
      r8 c8 r8 d8 g8 r4 d8 | % m.102
      r8 b,8 r8 g8-> b,8 r4 a8 | % m.103
      r8 ais8-> r8 a8 c8 r4 c8 | % m.104
      r8 d8 r8 d8 g8 r4 cis8 | % m.105
      r8 g8-> r8 ais8 cis8 r4 ais8-> | % m.106
      r8 a8 r8 e8 a8-> r4 d8 | % m.107
      r8 e8 r8 d8 g8 r4 g8-> | % m.108
      r8 ais8 r8 c8-> cis8 r4 e8 | % m.109
      r8 g8 r8 c8 e8 r4 e8 | % m.110
      r8 d8 r8 e8 c8 r4 c8 | % m.111
      r8 a8 r8 c8-> cis8 r4 e8 | % m.112
      r8 c8 r8 d8 e8-> r4 e8 | % m.113
      r8 d8 r8 g8-> e8 r4 a8 | % m.114
      r8 c8-> r8 a8 c8 r4 c8 | % m.115
      <d a>1 | % m.116
      <ais, f>1 | % m.117
      <g, d>1 | % m.118
      <c g>1 | % m.119
      <a, e>1 | % m.120
      <d a>1 | % m.121
      <f, c>1 | % m.122
      <g, d>1 | % m.123
      <ais, f>1 | % m.124
      <a, e>1 | % m.125
      r8 g8 r8 b,8 ais8 r4 ais8 | % m.126
      r8 ais8-> r8 d8 dis8 r4 gis8 | % m.127
      r8 dis8 r8 g8 gis8 r4 g8 | % m.128
      r8 b,8 r8 gis8-> b,8 r4 d8 | % m.129
      r8 ais8-> r8 d8 dis8 r4 dis8 | % m.130
      r8 g8 r8 g8 gis8 r4 cis8 | % m.131
      r8 gis8-> r8 ais8 cis8 r4 ais8-> | % m.132
      r8 d8 r8 fis8 d8-> r4 g8 | % m.133
      r8 b,8 r8 g8 gis8 r4 gis8-> | % m.134
      r8 ais8 r8 ais8-> cis8 r4 fis8 | % m.135
      r8 gis8 r8 dis8 fis8 r4 b,8 | % m.136
      r8 g8 r8 b,8 ais8 r4 ais8 | % m.137
      r8 d8 r8 ais8-> cis8 r4 fis8 | % m.138
      r8 dis8 r8 g8 fis8-> r4 b,8 | % m.139
      r8 cis8 r8 gis8-> b,8 r4 d8 | % m.140
      r8 ais8-> r8 d8 dis8 r4 dis8 | % m.141
      r8 g8 r8 b,8 fis8-> r4 b,8 | % m.142
      r8 gis8-> r8 ais8 cis8 r4 d8 | % m.143
      r8 fis8 r8 gis8 d8-> r4 g8 | % m.144
      r8 b,8 r8 g8 gis8 r4 gis8-> | % m.145
      r8 ais8 r8 d8 dis8 r4 d8 | % m.146
      r8 fis8 r8 dis8 fis8 r4 g8 | % m.147
      r8 b,8 r8 cis8 d8 r4 ais8 | % m.148
      r8 d8 r8 ais8-> cis8 r4 fis8 | % m.149
      r8 dis8 r8 g8 gis8 r4 g8 | % m.150
      r8 b,8 r8 gis8-> b,8 r4 ais8-> | % m.151
      r8 d8 r8 fis8 g8 r4 dis8 | % m.152
      r8 g8 r8 b,8 fis8-> r4 b,8 | % m.153
      r8 gis8-> r8 ais8 cis8 r4 ais8-> | % m.154
      r8 d8 r8 fis8 d8-> r4 g8 | % m.155
      r8 g8 r8 b,8 ais8 r4 gis8-> | % m.156
      r8 ais8 r8 d8 dis8 r4 d8 | % m.157
      r8 fis8 r8 dis8 fis8 r4 b,8 | % m.158
      r8 g8 r8 b,8 ais8 r4 ais8 | % m.159
      <d a>1 | % m.160
      <ais, f>1 | % m.161
      r8 g8 r8 b,8 ais8 r4 ais8 | % m.162
      r8 ais8-> r8 d8 dis8 r4 gis8 | % m.163
      r8 dis8 r8 g8 gis8 r4 g8 | % m.164
      r8 b,8 r8 gis8-> b,8 r4 a8 | % m.165
      r8 ais8-> r8 a8 dis8 r4 dis8 | % m.166
      r8 g8 r8 g8 gis8 r4 cis8 | % m.167
      r8 gis8-> r8 ais8 cis8 r4 ais8-> | % m.168
      r8 a8 r8 fis8 a8-> r4 g8 | % m.169
      r8 b,8 r8 g8 gis8 r4 gis8-> | % m.170
      r8 ais8 r8 ais8-> cis8 r4 fis8 | % m.171
      r8 gis8 r8 c8 e8 r4 b,8 | % m.172
      r8 g8 r8 b,8 ais8 r4 ais8 | % m.173
      r8 a8 r8 ais8-> cis8 r4 e8 | % m.174
      r8 c8 r8 g8 e8-> r4 b,8 | % m.175
      r8 cis8 r8 gis8-> b,8 r4 a8 | % m.176
      r8 ais8-> r8 a8 c8 r4 c8 | % m.177
      r8 d8 r8 b,8 e8-> r4 b,8 | % m.178
      r8 gis8-> r8 ais8 cis8 r4 a8 | % m.179
      r8 e8 r8 gis8 a8-> r4 d8 | % m.180
      r8 b,8 r8 d8 g8 r4 g8-> | % m.181
      r8 ais8 r8 a8 c8 r4 a8 | % m.182
      r8 e8 r8 c8 e8 r4 d8 | % m.183
      r8 b,8 r8 cis8 a8 r4 ais8 | % m.184
      r8 a8 r8 ais8-> cis8 r4 e8 | % m.185
      r8 c8 r8 d8 g8 r4 d8 | % m.186
      r8 e8 r8 g8-> e8 r4 ais8-> | % m.187
      r8 a8 r8 e8 d8 r4 c8 | % m.188
      r8 d8 r8 e8 e8-> r4 e8 | % m.189
      r8 g8-> r8 c8 cis8 r4 c8-> | % m.190
      r8 a8 r8 e8 a8-> r4 d8 | % m.191
      r8 d8 r8 e8 c8 r4 g8-> | % m.192
      r8 c8 r8 a8 c8 r4 a8 | % m.193
      <g, d>1 | % m.194
      <c g>1 | % m.195
      r8 g8\mf r8 b,8 ais8 r4 ais8 | % m.196
      r8 ais8-> r8 d8 dis8 r4 gis8 | % m.197
      r8 dis8 r8 g8 gis8 r4 g8 | % m.198
      r8 b,8 r8 gis8-> b,8 r4 d8 | % m.199
      r8 ais8-> r8 d8 dis8 r4 dis8 | % m.200
      r8 g8 r8 g8 gis8 r4 cis8 | % m.201
      r8 gis8-> r8 ais8 cis8 r4 ais8-> | % m.202
      r8 d8 r8 fis8 d8-> r4 g8 | % m.203
      r8 b,8 r8 g8 gis8 r4 gis8-> | % m.204
      r8 ais8 r8 ais8-> cis8 r4 fis8 | % m.205
      r8 gis8 r8 f8 a8 r4 b,8 | % m.206
      r8 g8 r8 b,8 ais8 r4 ais8 | % m.207
      r8 d8 r8 ais8-> cis8 r4 a8 | % m.208
      r8 f8 r8 g8 a8-> r4 b,8 | % m.209
      r8 cis8 r8 gis8-> b,8 r4 d8 | % m.210
      r8 ais8-> r8 d8 f8 r4 f8 | % m.211
      r8 g8 r8 b,8 a8-> r4 b,8 | % m.212
      r8 c8-> r8 ais8 cis8 r4 d8 | % m.213
      r8 a8 r8 c8 d8-> r4 g8 | % m.214
      r8 b,8 r8 g8 c8 r4 c8-> | % m.215
      r8 ais8 r8 d8 f8 r4 d8 | % m.216
      r8 a8 r8 f8 a8 r4 g8 | % m.217
      r8 a8 r8 cis8 d8 r4 ais8 | % m.218
      r8 d8 r8 ais8-> cis8 r4 a8 | % m.219
      r8 f8 r8 g8 c8 r4 g8 | % m.220
      r8 a8 r8 c8-> a8 r4 f8-> | % m.221
      r8 d8 r8 a8 g8 r4 f8 | % m.222
      r8 g8 r8 a8 a8-> r4 a8 | % m.223
      r8 c8-> r8 f8 g8 r4 f8-> | % m.224
      r8 d8 r8 a8 d8-> r4 g8 | % m.225
      r8 g8\ff r8 b,8 ais8 r4 gis8-> | % m.226
      r8 ais8 r8 d8 dis8 r4 cis8 | % m.227
      r8 dis8 r8 d8-> dis8 r4 gis8 | % m.228
      r8 fis8-> r8 gis8 b,8 r4 ais8 | % m.229
      r8 ais8-> r8 d8 f8 r4 f8 | % m.230
      r8 g8 r8 a8-> g8 r4 b,8 | % m.231
      r8 ais8-> r8 d8 f8 r4 a8 | % m.232
      r8 a8-> r8 gis8 gis8-> r4 ais8-> | % m.233
      cis8\fff d8 d8-> f8 a8-> g8 c8-> b,8 | % m.234
      ais8-> cis8 d8 d8-> f8 a8 a8-> g8 | % m.235
      c8 c8-> a8 ais8-> cis8 d8-> f8 a8-> | % m.236
      g8 c8-> a8 f8-> cis8 d8-> f8 a8-> | % m.237
      g8 c8-> a8 f8-> cis8 d8-> f8 a8-> | % m.238
      d8->\fff a8-> d8-> r2 r8 | % m.239
      R1 \bar "||" | % m.240
    }
  >>
  >>
  >>
  \layout {
}
  \midi { }
}
