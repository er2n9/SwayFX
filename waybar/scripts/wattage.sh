#!/bin/sh
BAT=$(ls -d /sys/class/power_supply/BAT* 2>/dev/null | head -n 1)
[ -z "$BAT" ] && exit 0

if [ -f "$BAT/power_now" ]; then
    awk '{printf "%.1fW\n", $1 / 1000000}' "$BAT/power_now"
elif [ -f "$BAT/current_now" ] && [ -f "$BAT/voltage_now" ]; then
    paste "$BAT/current_now" "$BAT/voltage_now" | awk '{printf "%.1fW\n", ($1 * $2) / 1000000000000}'
fi
