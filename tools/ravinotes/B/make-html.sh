#!/bin/sh
# Format B: notes in chapters, one .tex file  ->  foldable HTML next to the .tex
# Usage:  sh make-html.sh path/to/notes.tex
# Needs pandoc; diagrams need pdflatex + pdftocairo (or latex + dvisvgm).
# Diagrams are embedded in the .html; "_figures" next to the .tex is only a cache.
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
TEX=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
DIR=$(dirname "$TEX")
NAME=$(basename "$TEX" .tex)
cd "$DIR"
pandoc -f "$HERE/ravinotes.lua" "$NAME.tex" -s \
  --mathjax=https://cdn.jsdelivr.net/npm/mathjax@3/es5/tex-chtml-full.js \
  -H "$HERE/ravinotes-style.html" -o "$NAME.html"
echo "Wrote $DIR/$NAME.html"
