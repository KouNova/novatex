% novareport.cls: part of the Nova LaTeX classes and packages
%
% This work may be distributed and/or modified under the conditions of the
% LaTeX Project Public License, version 1.3c or (at your option) any later
% version: https://www.latex-project.org/lppl.txt
% LPPL maintenance status: maintained. Current Maintainer: Nova
% This work consists of the files listed in MANIFEST.txt.
%
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{novareport}[2027/01/01 Formal report with title page]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass{article}
\RequirePackage{novastyle}

\geometry{a4paper, margin=2.5cm, headheight=14pt}
\setlength{\parindent}{0pt}
\setlength{\parskip}{4pt}
\@addtoreset{equation}{section}
\renewcommand{\theequation}{\thesection.\arabic{equation}}

% Title page
\newcommand{\nova@reportinst}{%
  \ifx\nova@university\@empty\else{\scshape\nova@university\par}\fi
  \ifx\nova@faculty\@empty\else{\small\nova@faculty\par}\fi
  \ifx\nova@department\@empty\else{\small\nova@department\par}\fi}

\renewcommand{\maketitle}{%
  \begingroup
    \newpage\thispagestyle{empty}\setcounter{page}{0}%
    \nova@headblock{\nova@reportinst}
    \vspace{\stretch{1}}
    \begin{center}
      {\huge\bfseries\@title\par}
      \ifx\nova@subtitle\@empty\else\vspace{0.6em}{\large\nova@subtitle\par}\fi
    \end{center}
    \vspace{\stretch{1.2}}
    \begin{center}
      \@author\par
      \ifx\nova@course\@empty\else\nova@course\par\fi
      \ifx\nova@professor\@empty\else\nova@profl\ \nova@professor\par\fi
      \ifx\nova@assistant\@empty\else\nova@assistl\ \nova@assistant\par\fi
      \ifx\nova@city\@empty\else\nova@city\par\fi
      \@date\par
      \ifx\nova@logosbottom\@empty\else\vspace{1.2em}\nova@logorow{\nova@logosbottom}\par\fi
    \end{center}
    \newpage
  \endgroup
  \setcounter{page}{1}%
  \setcounter{footnote}{0}%
  \global\let\maketitle\relax}

\endinput
