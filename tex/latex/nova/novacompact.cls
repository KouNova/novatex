% novacompact.cls: part of the Nova LaTeX classes and packages
%
% This work may be distributed and/or modified under the conditions of the
% LaTeX Project Public License, version 1.3c or (at your option) any later
% version: https://www.latex-project.org/lppl.txt
% LPPL maintenance status: maintained. Current Maintainer: Nova
% This work consists of the files listed in MANIFEST.txt.
%
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{novacompact}[2027/01/01 Compact header for notes and homework]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass{article}
\RequirePackage{novastyle}

\geometry{a4paper, margin=2cm, headheight=14pt}
\renewcommand{\nova@logoheight}{1.1cm}
\setlength{\parindent}{0pt}
\setlength{\parskip}{4pt}

% Header block: institution, title, and slots for course, author, date
\newcommand{\nova@slots}[3]{%
  \noindent\parbox[t]{0.33\linewidth}{\raggedright #1}\hfill
  \parbox[t]{0.33\linewidth}{\centering #2}\hfill
  \parbox[t]{0.33\linewidth}{\raggedleft #3}\par}
\newif\ifnova@first
\newcommand{\nova@printfield}[1]{%
  \ifx#1\@empty\else\ifnova@first\nova@firstfalse\else,\ \fi#1\fi}
\newcommand{\nova@instline}{%
  \protected@edef\nova@tmp{\nova@university\nova@faculty\nova@department}%
  \ifx\nova@tmp\@empty\else
    {\small\scshape
      \nova@firsttrue
      \nova@printfield\nova@university
      \nova@printfield\nova@faculty
      \nova@printfield\nova@department\par}%
    \vspace{1pt}%
  \fi}
\newcommand{\nova@profline}{\ifx\nova@professor\@empty\else\nova@profl\ \nova@professor\fi}
\newcommand{\nova@assistline}{\ifx\nova@assistant\@empty\else\nova@assistl\ \nova@assistant\fi}

\renewcommand{\maketitle}{%
  \par
  \nova@headblock{%
    \nova@instline
    {\large\bfseries\@title\par}%
    \ifx\nova@subtitle\@empty\else{\itshape\nova@subtitle\par}\fi
    \vspace{3pt}%
    {\small
      \nova@slots{\nova@course}{\@author}{\@date}%
      \protected@edef\nova@tmp{\nova@professor\nova@assistant}%
      \ifx\nova@tmp\@empty\else\nova@slots{\nova@profline}{}{\nova@assistline}\fi}}%
  \vspace{3pt}%
  \noindent\rule{\linewidth}{0.6pt}\par
  \vspace{6pt}%
  \ifx\nova@logosbottom\@empty
    \thispagestyle{plain}%
  \else
    \thispagestyle{empty}%
    \AddToHookNext{shipout/background}{%
      \setlength{\unitlength}{1pt}%
      \put(\strip@pt\dimexpr 0.5\paperwidth\relax,\strip@pt\dimexpr 0.8cm-\paperheight\relax){%
        \makebox(0,0)[b]{\nova@logorow{\nova@logosbottom}}}}%
  \fi
  \global\let\maketitle\relax}

\endinput
