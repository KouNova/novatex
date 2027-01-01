# Nova

Nova is a set of LaTeX classes and packages for university reports, notes and homework. The classes define only the visual style of the document. Functional packages (mathematics, tables, bibliography, units, drawing) are independent and are loaded explicitly, either one by one or through the optional `novatex` bundle.

By default everything is black and white. Only links, references and citations are colored.

## Contents

| File | Purpose |
| --- | --- |
| `novareport.cls` | Class for reports, with a separate title page |
| `novacompact.cls` | Class for notes and homework, with a compact header block |
| `novatex.sty` | Optional bundle of general-purpose packages |
| `novascience.sty` | Units, symbols, circuits, chemistry, math macros and theorem environments |
| `novaextras.sty` | Drawing, boxes, Python listings and page layout tools |
| `novacolors.sty` | Sequential color palettes |
| `novastyle.sty` | Internal style shared by both classes |

## Requirements

- Linux and a recent TeX Live installation.
- `latexmk` and `biber`.
- The packages `babel`, `biblatex`, `siunitx`, `mhchem`, `circuitikz`, `starfont`, `listings`, `tcolorbox`, `pgfplots`, `fancyhdr`, `titlesec`, `geometry` and `cleveref`.

On Debian and Ubuntu, `texlive-full` provides all of them.

## Installation

```bash
git clone https://github.com/KouNova/novatex.git nova
cd nova
./install.sh
```

The script creates a symbolic link to `tex/latex/nova` inside `TEXMFHOME`, so the classes are available to every document and `git pull` updates them. To remove the link:

```bash
./install.sh --uninstall
```

## Quick start

```latex
\documentclass[12pt]{novareport}
\usepackage[spanish, science]{novatex}

\novasetup{
  title      = {Lecture Notes},
  subtitle   = {First semester},
  author     = {Author Name},
  date       = {\today},
  university = {Universidad de Concepción},
  department = {Departamento de Astronomía},
  city       = {Concepción, Chile},
  course     = {General Astrophysics},
}

\begin{document}
\maketitle
\section{Introduction}
...
\end{document}
```

Compile with:

```bash
latexmk -pdf main.tex
```

The order of the preamble is always the same: `\documentclass`, then the packages, then `\novasetup`.

## Classes

| Class | Description |
| --- | --- |
| `novareport` | Title page with letterhead, title, subtitle and author block. A4, 2.5 cm margins. Equations are numbered by section. |
| `novacompact` | Header block at the top of the first page instead of a title page. A4, 2 cm margins. |

Both classes accept the standard options of `article` (`11pt`, `12pt`, `twocolumn`, and so on).

## `\novasetup`

All configuration is done in `main.tex` with `\novasetup{key = {value}, ...}`. Braces around the value are always valid and are required when the value contains a comma. The command can be called more than once. An unknown key produces an error that lists the valid keys.

### Document data

| Key | Description |
| --- | --- |
| `title`, `subtitle` | Title and subtitle. `\\` is allowed in the title. |
| `author` | Author. |
| `date` | Date. Default: `\today`. |
| `university`, `faculty`, `department`, `city` | Institution data. `city` is printed by `novareport` only. |
| `course`, `professor`, `assistant` | Course, professor and teaching assistant. |
| `logo-left`, `logo-right`, `logo-bottom` | Logo names, without extension, separated by commas. |

Logos are searched in `images/logos/` with the extensions `pdf`, `png`, `jpg` and `jpeg`. Several logos in the same position are placed side by side.

### Style

| Key | Description |
| --- | --- |
| `palette` | Palette for the headings: `viridis`, `plasma`, `inferno`, `magma` or `cividis`. Requires `novacolors`. |
| `primary` | Color of `\section`. Default: black. |
| `secondary` | Color of `\subsection` and `\subsubsection`. Default: black. |
| `links` | Color of links, references and citations. Default: `NavyBlue`. |
| `theorem-color`, `definition-color`, `problem-color` | Color of the rules and titles of the environments. Default: black. |
| `margin` | Page margin. Default: `2.5cm` for `novareport`, `2cm` for `novacompact`. |
| `paper` | Paper size. Default: `a4`. |
| `header` | `on` or `off`. The running header shows the document title and the current section. Default: `on`. |

## Packages

### `novatex`

Optional bundle. Its options are:

| Option | Effect |
| --- | --- |
| a language (`spanish`, `french`, ...) | Loads `babel` with that language. Without a language the document is in English and `babel` is not loaded. With `spanish` it also enables `es-tabla`, `es-lcroman` and the decimal point. |
| `science` | Also loads `novascience`. |
| `extras` | Also loads `novaextras`. |
| `colors` | Also loads `novacolors`. |

The bundle always loads:

| Area | Packages |
| --- | --- |
| Fonts | `fontenc` (T1), `microtype` |
| Mathematics | `amsmath`, `amssymb`, `mathtools`, `mathrsfs` |
| Tables | `booktabs`, `makecell`, `multirow`, `xltabular` (with the column type `C`) |
| Figures | `graphicx` (with `images/` as graphics path), `float`, `caption`, `subcaption` |
| Lists | `enumitem` |
| References | `hyperref`, `cleveref`, `xurl` |
| Quotes | `csquotes` |
| Bibliography | `biblatex` (backend `biber`, numeric style) |
| Index | `imakeidx` |

`novatex` does not call `\makeindex`, `\printindex`, `\addbibresource` or `\printbibliography`. These commands are written in the document:

```latex
\addbibresource{references.bib}
...
\printbibliography
```

The bundle is optional. Each Nova package loads its own dependencies, and `babel` can also be loaded directly; the classes detect the active language.

### `novascience`

```latex
\usepackage{novascience}
```

Loads `siunitx`, `mhchem`, `circuitikz`, `starfont`, `braket` and `gensymb`.

| Content | Commands |
| --- | --- |
| Units | `\solarmass`, `\year`, `\parsec`, `\erg`, `\sr`, `\mag` (for example `\SI{1}{\solarmass}`) |
| Symbols | `\mathSun`, `\mathMercury`, `\mathVenus`, `\mathTerra`, `\mathMoon`, `\mathMars`, `\mathJupiter`, `\mathSaturn`, `\mathUranus`, `\mathNeptune`, `\mathPluto` |
| Unit vectors | `\ui`, `\uj`, `\uk`, `\ur`, `\utheta`, `\uphi` |
| Calculus | `\derivative[n]{f}{x}`, `\pderivative[n]{f}{x}`, `\differential{x}` |
| Fourier transform | `\F[s]{f}`, `\invF[s]{f}` |
| Number sets | `\RR`, `\CC`, `\NN`, `\ZZ`, `\KK`, `\QQ` |
| Real and imaginary part | `\real`, `\imag` |
| Environments | `theorem`, `definition`, `problem` |

### `novaextras`

```latex
\usepackage{novaextras}
```

Loads `tikz`, `pgfplots`, `tcolorbox`, `listings`, `wrapfig`, `rotating`, `pdflscape`, `multicol`, `dcolumn` and `graphicx`. It also defines a Python style for `listings`, with alternating line backgrounds, which is applied by default:

```latex
\begin{lstlisting}
def f(x):
    return x ** 2
\end{lstlisting}
```

## Environments

`theorem`, `definition` and `problem` are numbered independently and accept an optional name:

```latex
\begin{theorem}[Pythagoras]
  $a^2 + b^2 = c^2$
\end{theorem}
```

Each one is delimited by a rule above and below, with a bold title on its own line. The names follow the language of the document (Theorem, Definition, Problem; Teorema, Definición, Problema).

## Colors

`novacolors` defines four colors per palette, sampled from the matplotlib colormaps: `viridis0` to `viridis3`, `plasma0` to `plasma3`, `inferno0` to `inferno3`, `magma0` to `magma3` and `cividis0` to `cividis3`.

```latex
\usepackage[spanish, colors]{novatex}
\novasetup{
  palette       = {viridis},
  theorem-color = {viridis0},
}
```

`palette` colors only the headings: `\section` with the first color and `\subsection` and `\subsubsection` with the second. The title, rules and boxes remain black unless set explicitly.

## Customization

Details that `\novasetup` does not cover are changed with the commands of the underlying packages, after `\novasetup`.

| To change | Command |
| --- | --- |
| Page geometry | `\geometry{...}` |
| Running header and footer | `\fancyhead`, `\fancyfoot` |
| Heading format | `\titleformat`, `\titlespacing` |
| Link behavior | `\hypersetup{...}` |
| Captions | `\captionsetup{...}` |

## Troubleshooting

**`Empty bibliography` warning.** The document calls `\printbibliography` before any reference is cited or before `biber` has run. Use `latexmk`, which runs every pass.

**`Option clash for package xcolor`.** Nova loads `xcolor` with the option `dvipsnames`. To add further options, declare them before the class:

```latex
\PassOptionsToPackage{table}{xcolor}
\documentclass{novareport}
```

**References or the index are missing.** Several passes are needed. Compile with `latexmk -pdf main.tex`.

**`\fancyhead` has no effect.** It must appear after `\novasetup`.

## Repository layout

```
tex/latex/nova/   classes and packages
editor/           snippets for editor previews
install.sh        installer
LICENSE
```

## License

LaTeX Project Public License, version 1.3c or later. See `LICENSE`.

Maintainer: `Nova`
