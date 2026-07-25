#!/bin/bash

NOTIFIED=0

while true; do
    BAT=$(cat /sys/class/power_supply/BAT1/capacity)
    STATUS=$(cat /sys/class/power_supply/BAT1/status)

    if [ "$BAT" -le 15 ] && [ "$STATUS" = "Discharging" ]; then
        if [ "$NOTIFIED" -eq 0 ]; then
            notify-send "⚠ Low Battery" "Battery is at ${BAT}%"
            paplay /usr/share/sounds/freedesktop/stereo/message-new-instant.oga
            NOTIFIED=1
        fi
    else
        NOTIFIED=0
    fi

    sleep 60
done
