#!/usr/bin/env bash

WORK_TIME=1200
BREAK_TIME=25
BREAK_TIME_MILISECONDS=25000

while true; do
    sleep "$WORK_TIME"

    notify-send \
        -u normal \
        -e \
        "Eye break" \
        -t $BREAK_TIME_MILISECONDS \
        "Look at something at least 6 meters away for 20 seconds."

    sleep "$BREAK_TIME"

    notify-send \
    -u normal \
    -e \
    "Eye break complete" \
    "Enjoy your fresh eyes!"

    sleep "1"
    noctalia msg wallpaper-random
done
