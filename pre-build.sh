
#!/bin/bash
set -e

WWW="padavan-ng/trunk/user/www"

echo "===== CAUTARE LOGO PADAVAN ====="

find "$WWW" -type f \( \
  -iname '*.png' -o \
  -iname '*.jpg' -o \
  -iname '*.jpeg' -o \
  -iname '*.gif' -o \
  -iname '*.svg' \
\) | grep -Ei 'logo|padavan|header|brand|asus' || true

echo "===== REFERINTE LOGO IN CSS SI HTML ====="

grep -RInE \
  --include='*.css' \
  --include='*.html' \
  --include='*.htm' \
  --include='*.js' \
  'PADAVAN|Padavan|padavan|logo' \
  "$WWW/n56u_ribbon_fixed" 2>/dev/null | head -100 || true

echo "===== SFARSIT CAUTARE ====="

exit 1
