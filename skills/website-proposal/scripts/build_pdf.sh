#!/bin/zsh
# Build the branded proposal PDF and render each page to PNG for checking.
# Usage: build_pdf.sh <proposal.html> <output.pdf> [preview_dir]
# The HTML's folder must hold logo-top.png and mike.jpg (this script copies them in if missing).
set -e
HTML="$1"; OUT="$2"; PREV="${3:-${TMPDIR:-/tmp}/proposal-pages}"
[[ -f "$HTML" && -n "$OUT" ]] || { echo "usage: build_pdf.sh <proposal.html> <output.pdf> [preview_dir]"; exit 1; }
SKILL="${0:A:h:h}"
DIR="${HTML:A:h}"
for f in logo-top.png mike.jpg; do [[ -f "$DIR/$f" ]] || cp "$SKILL/assets/$f" "$DIR/"; done
if grep -qE '\{\{[A-Z_]+' "$HTML"; then echo "Unfilled placeholders:"; grep -oE '\{\{[A-Z_][^}]*\}\}' "$HTML" | sort -u; exit 1; fi
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
"$CHROME" --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=8000 \
  --print-to-pdf="${OUT:A}" "file://${HTML:A}" 2>/dev/null
mkdir -p "$PREV"; rm -f "$PREV"/p*.png(N)
swift "$SKILL/scripts/render_pages.swift" "${OUT:A}" "$PREV"
echo "PDF: ${OUT:A}"
echo "Page previews: $PREV/p1.png ..."
