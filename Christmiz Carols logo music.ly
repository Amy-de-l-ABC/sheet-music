
\version "2.26.0"

\header {
  title = "Christmiz Carols"
  subtitle = "Logo Sequence"
  composer = "Amy"
  tagline = ##f
}

global = {
  \key f \major
  \time 4/4
  \tempo 4 = 84
}

% =========================
% BRASS
% =========================

trumpetMusic = \relative c'' {
  r2 r4 c4 | % 1
  a8. bes16 c4 c2 | % 2
  d8. e16 f4 f2 | % 3
  a,8. bes16 c4 f f | % 4
  d8. c16 bes4 bes c | % 5
  a c f, a | % 6
  g bes c e | % 7
  f1~ | % 8
  f~ | % 9
  f~
  f
}

hornMusic = \relative c' {
  r2 r4 a'8. g16| % 1
  f8. g16 a8. bes16 c4 \tuplet 3/2 {a8 g f} | % 2
  e8. d16 e8. f16 c4 \tuplet 3/2 {d8 c bes} | % 3
  a8. c16 f8. a16 g8. fis16 g8. d16 | % 4
  f8. e16 e8. f16 g4 a8. g16 | % 5
  f8. g16 a8. bes16 c4 \tuplet 3/2 {a8 g f} | % 6
  e8. d16 e8. f16 c4 \tuplet 3/2 {d8 c bes} | % 7
  a8. c16 f8. a16 \tuplet 3/2 {g8 fis g} bes8. e,16 | % 8
  f1~ | % 9
  f1~
  f1
}

tubaMusic = \relative c {
  f,2 c | % 1
  f2. c4 | % 2
  bes2 a | % 3
  a g' | % 4
  c, c' | % 5
  R1 | % 6
  R1 | % 7
  R1 | % 8
  R1 | % 9
  R1
  r1
}

% =========================
% PERCUSSION
% =========================

snareMusic = \drummode {
  R1 | % 1
  R1 | % 2
  R1 | % 3
  R1 | % 4
  R1 | % 5
  R1 | % 6
  R1 | % 7
  R1 | % 8
  R1 | % 9
  R1
  r1
}

cymbalMusic = \drummode {
  R1 | % 1
  R1 | % 2
  R1 | % 3
  R1 | % 4
  R1 | % 5
  R1 | % 6
  R1 | % 7
  R1 | % 8
  R1 | % 9
  R1
  r1
}

chimeMusic = \relative c'' {
  R1 | % 1
  r2 c2 | % 2
  bes a | % 3
  a f' | % 4
  c c | % 5
  a f | % 6
  g f | % 7
  a bes | % 8
  a8 a a4 a8 a a4 | % 9
  a8 c f, g a2~
  a1
}

sleighBellMusic = \drummode {
  R1 | % 1
  R1 | % 2
  R1 | % 3
  R1 | % 4
  R1 | % 5
  R1 | % 6
  R1 | % 7
  R1 | % 8
  R1 | % 9
  R1
  r1
}

% =========================
% PIANO
% =========================

pianoRight = \relative c' {
  <c f>4 <c f> <c f> <c f> | % 1
  R1 | % 2
  R1 | % 3
  R1 | % 4
  R1 | % 5
  R1 | % 6
  R1 | % 7
  R1 | % 8
  R1 | % 9
  R1
  r1
}

pianoLeft = \relative c {
  R1 | % 1
  R1 | % 2
  R1 | % 3
  R1 | % 4
  R1 | % 5
  R1 | % 6
  R1 | % 7
  R1 | % 8
  R1 | % 9
  R1
  r1
}

% =========================
% SCORE ASSEMBLY
% =========================

\score {
  <<
    \new StaffGroup <<
      \new Staff \with {
        instrumentName = "Trumpet"
        shortInstrumentName = "Tpt."
        midiInstrument = "trumpet"
      } {
        \global
        \trumpetMusic
      }

      \new Staff \with {
        instrumentName = "French Horn"
        shortInstrumentName = "Hn."
        midiInstrument = "french horn"
      } {
        \global
        \hornMusic
      }

      \new Staff \with {
        instrumentName = "Tuba"
        shortInstrumentName = "Tba."
        midiInstrument = "tuba"
      } {
        \global
        \clef bass
        \tubaMusic
      }
    >>

    \new StaffGroup <<
      \new DrumStaff \with {
        instrumentName = "Percussion"
        shortInstrumentName = "Perc."
      } <<
        \new DrumVoice {
          \voiceOne
          \time 4/4
          \snareMusic
        }
        \new DrumVoice {
          \voiceTwo
          \cymbalMusic
        }
      >>

      \new Staff \with {
        instrumentName = "Chimes"
        shortInstrumentName = "Ch."
        midiInstrument = "tubular bells"
      } {
        \global
        \chimeMusic
      }

      \new DrumStaff \with {
        instrumentName = "Sleigh Bells"
        shortInstrumentName = "Sl. B."
        drumStyleTable = #percussion-style
      } {
        \time 4/4
        \sleighBellMusic
      }
    >>

    \new PianoStaff \with {
      instrumentName = "Piano"
      shortInstrumentName = "Pno."
    } <<
      \new Staff \with {
        midiInstrument = "acoustic grand"
      } {
        \global
        \pianoRight
      }

      \new Staff \with {
        midiInstrument = "acoustic grand"
      } {
        \global
        \clef bass
        \pianoLeft
      }
    >>
  >>

  \layout {}
  \midi {}
}
