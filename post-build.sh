#!/bin/bash
set -e

FILE="padavan-ng/trunk/user/www/Makefile"

echo "===== VERIFICARE TITLU LUCA ====="
grep -n 'Web_Title=' "$FILE"

grep -q 'Web_Title=Luca' "$FILE" || {
    echo "EROARE: Titlul Luca nu a fost găsit!"
    exit 1
}

echo "===== TITLU LUCA CONFIRMAT ====="
