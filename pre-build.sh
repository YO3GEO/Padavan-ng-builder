

#!/bin/bash
set -e

python3 - <<'PY'
from pathlib import Path

p = Path("padavan-ng/trunk/user/www/Makefile")
s = p.read_text()

old = "Web_Title=ZVMODELVZ Wireless Router"
new = "Web_Title=Luca"

count = s.count(old)

if count != 1:
    print(f"EROARE: Am găsit {count} apariții, trebuia exact una.")
    raise SystemExit(1)

s = s.replace(old, new)
p.write_text(s)

print("OK: Titlul interfeței a fost schimbat în Luca.")
PY
