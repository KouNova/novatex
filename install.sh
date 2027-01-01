#!/usr/bin/env bash
# Installs Nova in the personal TeX tree (symbolic link).
# Usage: ./install.sh [--uninstall]
set -euo pipefail
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
command -v kpsewhich >/dev/null || { echo "Error: TeX was not found (kpsewhich)." >&2; exit 1; }
home_tree="$(kpsewhich -var-value=TEXMFHOME)"
link="$home_tree/tex/latex/nova"

if [[ "${1:-}" == "--uninstall" ]]; then
  if [[ -L "$link" ]]; then rm "$link"; echo "Link removed."; else echo "Nothing to remove."; fi
  exit 0
fi

if [[ -e "$link" && ! -L "$link" ]]; then
  echo "Error: $link already exists and is not a link. Move it and try again." >&2
  exit 1
fi
mkdir -p "$(dirname "$link")"
ln -sfn "$repo/tex/latex/nova" "$link"
echo "Nova installed in $link"

for p in starfont.sty siunitx.sty listings.sty biblatex.sty spanish.ldf mhchem.sty \
         tcolorbox.sty cleveref.sty braket.sty circuitikz.sty pgfplots.sty titlesec.sty \
         fancyhdr.sty geometry.sty graphbox.sty imakeidx.sty xltabular.sty; do
  kpsewhich "$p" >/dev/null || echo "Warning: $p is missing"
done
command -v biber >/dev/null || echo "Warning: biber is missing"
command -v latexmk >/dev/null || echo "Warning: latexmk is missing"
