\version "2.24.0"

\header {
  title = "Outro Endereço da Vida"
  subtitle = "Linha de Baixo (Transcrição Didática)"
  composer = "Fellini (O Adeus de Fellini, 1985)"
  instrument = "Baixo (4 cordas - Afinação E A D G)"
  tagline = "Gerado em formato LilyPond - 4/4"
}

% Riff Principal em Mi menor (Em) - Modo absoluto (sem \relative)
riffPrincipal = {
  % Compasso 1 (4/4): Mi(1) + Mi(1) + Mi(0.5) + Mi(0.5) + Si(0.5) + Sol(0.5) = 4 tempos
  e,4^\markup { \bold "Em" } e,4 e,8 e,8 b,8 g,8 |
  % Compasso 2 (4/4): Mi(1) + Mi(0.5) + Sol(0.5) + Lá(1) + Sol(1) = 4 tempos
  e,4 e,8 g,8 a,4 g,4 |
}

% Seção do Refrão ("Outro endereço, outra vida") - 4 tempos por compasso
refrao = {
  e,2^\markup { \bold "Em" } g,2^\markup { \bold "G" } |
  a,2^\markup { \bold "A" } b,2^\markup { \bold "B" } |
}

% Música completa estruturada
linhaDeBaixo = {
  \tempo 4 = 120
  \key e \minor
  \time 4/4

  % Introdução falada (00:00 - 00:51)
  \mark \markup { \box "Intro (00:00–00:51)" }
  R1^\markup { \italic "Sem baixo (efeitos e voz)" } |
  \bar "||"
  \break

  % Entrada do Groove / Seção "A guerra acabou" (00:52 - 01:16)
  \mark \markup { \box "Riff Principal (00:52)" }
  \repeat volta 4 {
    \riffPrincipal
  }
  \break

  % Refrão (01:17)
  \mark \markup { \box "Refrão (01:17)" }
  \repeat volta 2 {
    \refrao
  }
  \break

  % Retorno ao Groove
  \mark \markup { \box "Groove / Ponte (02:44)" }
  \repeat volta 2 {
    \riffPrincipal
  }

  % Final (03:11)
  \mark \markup { \box "Final" }
  e,1^\markup { \bold "Em" } \fermata |
  \bar "|."
}

\score {
  \new StaffGroup <<
    % Pauta Tradicional em Clave de Fá
    \new Staff \with {
      instrumentName = "Baixo"
    } {
      \clef bass
      \linhaDeBaixo
    }

    % Tablatura de 4 cordas sincronizada automaticamente
    \new TabStaff \with {
      stringTunings = #bass-tuning
    } {
      \linhaDeBaixo
    }
  >>

  \layout { }
  \midi { }
}