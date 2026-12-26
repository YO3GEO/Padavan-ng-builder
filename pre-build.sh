
#!/bin/bash
set -e

python3 - <<'PY'
from pathlib import Path
import re

base = Path("padavan-ng/trunk/user/www")

# 1. Schimbam titlul interfetei
makefile = base / "Makefile"
s = makefile.read_text()

old = "Web_Title=ZVMODELVZ Wireless Router"
if s.count(old) != 1:
    raise SystemExit("EROARE: Titlul original nu a fost gasit exact o data.")

makefile.write_text(s.replace(old, "Web_Title=Luca"))

# 2. Inlocuim logo-ul grafic prin CSS
css = base / "n56u_ribbon_fixed/bootstrap/css/main.css"
s = css.read_text()

pattern = r'(#logo\s*\{)(.*?)(\})'
match = re.search(pattern, s, re.S)

if not match:
    raise SystemExit("EROARE: Regula #logo nu a fost gasita.")

new_rule = """#logo {
    background-image: none;
    width: 150px;
    height: 71px;
    margin-top: 40px;
    text-align: center;
}

#logo::before {
    content: "";
    display: block;
    width: 55px;
    height: 15px;
    margin: 0 auto -2px;
    border-top: 4px solid #159de0;
    border-radius: 50%;
}

#logo::after {
    content: "LUCA";
    display: block;
    color: #f5f5f5;
    font-family: Arial, sans-serif;
    font-size: 34px;
    font-weight: bold;
    letter-spacing: 4px;
    line-height: 45px;
    text-shadow: 0 0 5px #159de0;
}"""

s = s[:match.start()] + new_rule + s[match.end():]
css.write_text(s)

print("OK: Titlu Luca aplicat.")
print("OK: Logo LUCA aplicat.")
PY

