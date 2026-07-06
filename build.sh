#!/usr/bin/env bash
#
# Build the reader-facing website into ./_site.
#
# Concatenates book1's chapters into a single self-contained HTML page
# using the title/author metadata from book1/pandoc.yaml. Run it locally
# to preview (`./build.sh && open _site/index.html`); CI runs the same
# script, so what you see locally is what gets published.
set -euo pipefail

cd "$(dirname "$0")"

OUT=_site
BOOK=book1

rm -rf "$OUT"
mkdir -p "$OUT"

cp web/style.css "$OUT/style.css"

# Sort naturally so chapter2 precedes chapter10, not chapter1, chapter10, chapter2.
mapfile -t chapters < <(ls "$BOOK"/chapters/*.md | sort -V)

pandoc \
  --standalone \
  --toc \
  --toc-depth=1 \
  --metadata-file="$BOOK/pandoc.yaml" \
  --metadata lang=en-GB \
  --css=style.css \
  --output "$OUT/index.html" \
  "${chapters[@]}"

echo "Built $OUT/index.html from ${#chapters[@]} chapter(s)."
