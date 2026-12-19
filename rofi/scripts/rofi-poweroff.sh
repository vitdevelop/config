#!/bin/bash
# Power menu.

choices=" Lock\n Logout\n Suspend\n󰒲 Hibernate\n Reboot\n Poweroff"

chosen=$(echo -e "$choices" | rofi -dmenu -i -p ' Computer')
lock() { swaylock -F -f -i /usr/share/backgrounds/archlinux/landscape.jpg 2>/dev/null || swaylock -F -f; }

case "$chosen" in
    *Lock) lock ;;
    *Logout) bspc quit ;;
    *Suspend) lock; systemctl suspend ;;
    *Hibernate) lock; systemctl hibernate ;;
    *Reboot) reboot ;;
    *Poweroff) poweroff ;;
esac
