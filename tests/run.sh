#!/bin/sh
# Run tests/card.test.html in headless Chrome and print the results.
# Exits non-zero if any check fails.
cd "$(dirname "$0")" || exit 1
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
OUT=$("$CHROME" --headless=new --disable-gpu --allow-file-access-from-files \
  --virtual-time-budget=10000 --dump-dom "file://$PWD/card.test.html" 2>/dev/null \
  | sed -n '/<pre id="out">/,/<\/pre>/p' | sed 's/<[^>]*>//g; s/&gt;/>/g; s/&lt;/</g; s/&amp;/\&/g')
echo "$OUT"
echo "$OUT" | grep -q '^ALL PASSED$'
