
#!/bin/bash
set -e

echo "===== PERSONALIZARE LUCA ====="

FILE="padavan-ng/trunk/user/www/Makefile"

if [ ! -f "$FILE" ]; then
    echo "EROARE: Nu gasesc $FILE"
    exit 1
fi

python3 - "$FILE" <<'PY'
import sys
import re
from pathlib import Path

p = Path(sys.argv[1])
s = p.read_text()
original = s

# Numele afisat in interfata web
s = s.replace(
    "Web_Title=ZVMODELVZ Wireless Router",
    "Web_Title=Luca"
)

# Copyright
s, count = re.subn(
    r"(?m)^(\s*LABEL_COPYRIGHT_TEXT\s*=\s*).*$",
    r"\1'© 2026 Luca'",
    s
)

if s == original:
    print("EROARE: Nu am identificat modificarile asteptate.")
    raise SystemExit(1)

p.write_text(s)
print("Personalizare Luca aplicata.")
print("Copyright modificat:", count > 0)
PY

echo "===== VERIFICARE ====="
grep -nE 'LABEL_COPYRIGHT_TEXT|Web_Title' "$FILE" || true
echo "===== GATA ====="
echo "===== CAUTARE NUME IN INTERFATA ====="

grep -RIn \
  --include='*.asp' \
  --include='*.htm' \
  --include='*.html' \
  --include='*.js' \
  'Padavan\|padavan\|ZVMODELVZ' \
  padavan-ng/trunk/user/www 2>/dev/null | head -100

echo "===== SFARSIT CAUTARE ====="
