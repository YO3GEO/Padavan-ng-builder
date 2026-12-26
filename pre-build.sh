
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
echo "===== LED_CONTROL ====="
grep -R -n -E '#define LED_CONTROL|LED_CONTROL[[:space:]]*\(' \
  padavan-ng/trunk/user/rc \
  padavan-ng/trunk/linux-3.4.x/include 2>/dev/null | head -60

echo "===== IMPLEMENTARE GPIO LED ====="
sed -n '60,120p' padavan-ng/trunk/user/rc/gpio_pins.c

echo "===== DETECT LINK ====="
sed -n '90,180p' padavan-ng/trunk/user/rc/detect_link.c
echo "===== DEFINITIE LED_CONTROL IN TOT PROIECTUL ====="
grep -RIn --include='*.h' --include='*.c' \
  'LED_CONTROL' padavan-ng/trunk/user/shared \
  padavan-ng/trunk/user/rc 2>/dev/null | head -100

echo "===== CONFIG RT-N11P ====="
cat padavan-ng/trunk/configs/boards/ASUS/RT-N11P/board.h
