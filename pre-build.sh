
#!/bin/bash

echo "===== VERIFICARE LED LAN RT-N11P ====="

grep -RIn \
  --include='*.c' \
  --include='*.h' \
  --include='*.mk' \
  'BOARD_GPIO_LED_LAN' padavan-ng/trunk | head -100 || true

echo "===== VERIFICARE GPIO LED ====="

grep -RIn \
  --include='*.c' \
  --include='*.h' \
  'gpio.*led\|led.*gpio' padavan-ng/trunk | head -100 || true

echo "===== SFARSIT VERIFICARE ====="
