#!/bin/sh
CHOICE=$(printf " Lock\n󰍃 Logout\n󰜉 Reboot\n⏻ Shutdown" | wofi --dmenu -i -p "Power" --width 220 --lines 5)

case "$CHOICE" in
    *"Lock") loginctl lock-session ;;
    *"Logout") loginctl terminate-user "$USER" ;;
    *"Reboot") systemctl reboot ;;
    *"Shutdown") systemctl poweroff ;;
esac
