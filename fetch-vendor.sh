#!/usr/bin/env bash
# Mengunduh library JS ke www/vendor agar aplikasi jalan OFFLINE, lalu mengganti tag <script> CDN.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p www/vendor
curl -fsSL https://cdn.tailwindcss.com -o www/vendor/tailwind.js
curl -fsSL https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js -o www/vendor/qrcode.min.js
curl -fsSL https://cdn.jsdelivr.net/npm/jsqr@1.4.0/dist/jsQR.min.js -o www/vendor/jsQR.min.js
sed -i \
  -e 's#https://cdn.tailwindcss.com#vendor/tailwind.js#' \
  -e 's#https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js#vendor/qrcode.min.js#' \
  -e 's#https://cdn.jsdelivr.net/npm/jsqr@1.4.0/dist/jsQR.min.js#vendor/jsQR.min.js#' \
  www/index.html
echo "Library lokal siap."
