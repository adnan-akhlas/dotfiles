#!/usr/bin/env bash

# Check if waybar is already running
if pgrep -x "waybar" > /dev/null; then
    # If running, kill it
    pkill -x "waybar"
else
    # If not running, start it up detached
    waybar &
fi
