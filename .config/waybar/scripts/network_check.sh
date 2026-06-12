#!/bin/bash

check_internet() {
    curl -s --max-time 2 --head https://1.1.1.1 &>/dev/null || \
    curl -s --max-time 2 --head https://8.8.8.8 &>/dev/null
}

if check_internet; then
    echo '{"text": "󰤨 Adnan_Akhlas_5G", "class": "online", "tooltip": "Internet OK"}'
else
    echo '{"text": "󰤭 No Internet", "class": "offline", "tooltip": "No internet access"}'
fi
