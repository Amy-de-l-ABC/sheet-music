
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
  R1 | % 1
  R1 | % 2
  R1 | % 3
  R1 | % 4
  R1 | % 5
  R1 | % 6
  R1 | % 7
  R1 | % 8
  R1 | % 9
}

hornMusic = \relative c' {
  R1 | % 1
  R1 | % 2
  R1 | % 3
  R1 | % 4
  R1 | % 5
  R1 | % 6
  R1 | % 7
  R1 | % 8
  R1 | % 9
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
}

chimeMusic = \relative c'' {
  R1 | % 1
  R1 | % 2
  R1 | % 3
  R1 | % 4
  R1 | % 5
  R1 | % 6
  R1 | % 7
  R1 | % 8
  R1 | % 9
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
}

% =========================
% PIANO
% =========================

pianoRight = \relative c' {
  <c f>4 <c f> <c f> <c f> | % 1
  <a c> <bes f'> <f' a> c| % 2
  R1 | % 3
  R1 | % 4
  R1 | % 5
  R1 | % 6
  R1 | % 7
  R1 | % 8
  R1 | % 9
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
