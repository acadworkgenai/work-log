# ravinotes: LaTeX notes -> foldable HTML

Copy of Ravi's converter, kept here so any Claude thread can run it.

- `B/`: format B, notes in chapters in one `.tex` file (`amsbook`, `\chapter`).
  Run: `sh tools/ravinotes/B/make-html.sh path/to/notes.tex`
  Output: `notes.html` next to `notes.tex`. Diagrams (tikz-cd) are embedded in the HTML;
  the `_figures/` folder it creates is only a cache and is not committed.

The `.tex` is the master; the `.html` is regenerated each time and never edited by hand.
On Windows the same files run with `make-html.bat` (see the original README in the Claude Project).
