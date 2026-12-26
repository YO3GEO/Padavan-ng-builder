#!/bin/bash

echo "===== CSS LOGO ====="
nl -ba padavan-ng/trunk/user/www/n56u_ribbon_fixed/bootstrap/css/main.css | head -40

echo "===== DIMENSIUNEA LOGO ====="
file padavan-ng/trunk/user/www/n56u_ribbon_fixed/bootstrap/img/logo.png

echo "===== REFERINTE HTML LOGO ====="
grep -RIn 'id="logo"' padavan-ng/trunk/user/www/n56u_ribbon_fixed 2>/dev/null | head -20

exit 1
