#!/bin/bash

echo "===== LED LAN DUPA COMPILARE ====="

grep -nE 'BOARD_PID|BOARD_GPIO_LED_LAN|BOARD_GPIO_LED_WAN|BOARD_NUM_ETH_LEDS' \
padavan-ng/trunk/user/shared/include/ralink_board.h

echo "===== SFARSIT VERIFICARE ====="
echo "===== CAUTARE CONTROL LED LAN ====="

grep -RIn \
  --include='*.c' \
  --include='*.h' \
  --include='*.cpp' \
  'BOARD_GPIO_LED_LAN\|LED_CONTROL\|front_led_lan\|GPIO_LED_LAN' \
  padavan-ng/trunk/user padavan-ng/trunk/linux-3.4.x/drivers/net/ethernet/raeth \
  2>/dev/null | head -150

echo "===== CAUTARE GPIO 39 ====="

grep -RIn \
  --include='*.c' \
  --include='*.h' \
  'gpio.*39\|39.*gpio\|GPIO.*39' \
  padavan-ng/trunk/user padavan-ng/trunk/linux-3.4.x/drivers \
  2>/dev/null | head -100

echo "===== SFARSIT CAUTARE LED ====="
