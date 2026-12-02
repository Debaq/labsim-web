#!/usr/bin/env bash
# Tarjetas de vista previa (og:image, 1200×630) desde og/tarjeta.html.
# Uso: ./hacer_og.sh   → sitio/img/og-labsim.jpg, og-orl.jpg, og-fisioaccess.jpg
set -euo pipefail
cd "$(dirname "$0")"
CHROME=$(command -v chromium || command -v chromium-browser || command -v google-chrome-stable)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
for t in labsim orl fisioaccess; do
  "$CHROME" --headless=new --hide-scrollbars --allow-file-access-from-files \
    --window-size=1200,630 --virtual-time-budget=3000 \
    --screenshot="$tmp/$t.png" "file://$PWD/og/tarjeta.html?t=$t" 2>/dev/null
  magick "$tmp/$t.png" -crop 1200x630+0+0 +repage -strip -quality 86 "sitio/img/og-$t.jpg"
  echo "sitio/img/og-$t.jpg"
done
