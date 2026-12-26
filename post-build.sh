
#!/bin/bash
set -e

echo "===== VERIFICARE FIRMWARE LUCA ====="

WWW="padavan-ng/trunk/user/www/Makefile"

if [ ! -f "$WWW" ]; then
    echo "EROARE: Makefile WWW lipseste!"
    exit 1
fi

echo "===== NUME SI COPYRIGHT ====="
grep -nE 'Web_Title|LABEL_COPYRIGHT_TEXT' "$WWW"

echo "===== VERIFICARE LUCA ====="
grep -q 'Web_Title=Luca' "$WWW" || {
    echo "EROARE: Titlul Luca nu a fost aplicat!"
    exit 1
}

echo "===== PERSONALIZARE LUCA CONFIRMATA ====="

