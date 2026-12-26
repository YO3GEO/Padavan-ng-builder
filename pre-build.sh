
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
echo "===== COD LED MT7620 ====="

grep -RIn \
  --include='*.c' \
  --include='*.h' \
  'cpu_gpio_set_pin\|ralink_gpio_write\|gpio_write\|GPIO_LED' \
  padavan-ng/trunk/user \
  padavan-ng/trunk/linux-3.4.x \
  2>/dev/null | head -100

echo "===== SFARSIT COD LED MT7620 ====="
