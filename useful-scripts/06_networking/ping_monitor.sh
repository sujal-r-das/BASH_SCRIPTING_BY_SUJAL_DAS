#!/bin/bash

# Continuously monitor network connectivity

read -p "Enter hostname or IP address: " target

if [ -z "$target" ]; then
    echo "Target cannot be empty."
    exit 1
fi

echo "Monitoring $target (Press Ctrl+C to stop)"

while true
do
    if ping -c 1 -W 2 "$target" &>/dev/null; then
        echo "$(date '+%H:%M:%S') - $target is reachable"
    else
        echo "$(date '+%H:%M:%S') - WARNING: $target is unreachable"
    fi

    sleep 5
done
