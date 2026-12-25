#!/bin/sh
# Copia o site que está no ar (o código-fonte completo ainda está só na Vercel).
set -eu
ORIGEM=https://tatielly-albernaz-advocacia.vercel.app
mkdir -p public
for f in index.html style.css app.js logo-oficial.webp favicon-ta.png og-oficial.jpg hero-480.webp hero-854.webp about-480.webp about-854.webp; do
  curl -fsS "$ORIGEM/$f" -o "public/$f"
done
# A estatística da Vercel não existe fora dela.
sed -i '/_vercel\/insights/d' public/index.html
cat > public/_headers <<'H'
/*
  X-Content-Type-Options: nosniff
  X-Frame-Options: DENY
  Referrer-Policy: strict-origin-when-cross-origin
  Permissions-Policy: camera=(), microphone=(), geolocation=(), payment=()
  Strict-Transport-Security: max-age=63072000; includeSubDomains; preload
  Content-Security-Policy: default-src 'self'; base-uri 'self'; object-src 'none'; frame-ancestors 'none'; form-action 'self'; img-src 'self' data:; font-src 'self' https://fonts.gstatic.com; style-src 'self' https://fonts.googleapis.com; script-src 'self'; connect-src 'self'; upgrade-insecure-requests
H
