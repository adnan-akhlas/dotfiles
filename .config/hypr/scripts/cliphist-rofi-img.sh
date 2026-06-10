#!/usr/bin/env bash

# Temporary directory for cliphist image previews
tmpdir="/tmp/cliphist-rofi-img"
mkdir -p "$tmpdir"

# Fetch history, process binary data to extract images as icons for Rofi
cliphist list | awk -F '\t' -v tmp="$tmpdir" '
    {
        id = $1
        if ($0 ~ /\[\[ binary data/) {
            img_path = tmp "/" id ".png"
            if (system("test -f " img_path) != 0) {
                system("cliphist decode " id " > " img_path)
            }
            print $0 "\0icon\x1f" img_path
        } else {
            print $0
        }
    }
' | rofi -dmenu -l 5 -show-icons -theme-str 'element-icon { size: 60px; }' "$@" | cliphist decode | wl-copy
