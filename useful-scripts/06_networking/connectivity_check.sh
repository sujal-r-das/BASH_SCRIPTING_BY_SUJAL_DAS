#!/bin/bash

# Check internet connectivity

read -p "Enter hostname or IP address: " target

if [ -z "$target" ]; then
    echo "Target cannot be empty."
    exit 1
fi

echo "Checking connectivity to $target..."

if ping -c 4 -W 2 "$target" &>/dev/null; then
    echo "Connectivity successful."
else
    echo "Unable to reach $target."
    exit 1
fi
