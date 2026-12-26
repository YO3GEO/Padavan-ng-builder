#!/bin/bash

echo "===== LED LAN DUPA COMPILARE ====="

grep -nE 'BOARD_PID|BOARD_GPIO_LED_LAN|BOARD_GPIO_LED_WAN|BOARD_NUM_ETH_LEDS' \
padavan-ng/trunk/user/shared/include/ralink_board.h

echo "===== SFARSIT VERIFICARE ====="
