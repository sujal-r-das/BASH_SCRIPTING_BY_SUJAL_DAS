#!/bin/bash

# Enable a service to start automatically at boot

if [ "$EUID" -ne 0 ]; then
    echo "Please run using sudo."
    exit 1
fi

read -p "Enter service name: " service

if [ -z "$service" ]; then
    echo "Service name cannot be empty."
    exit 1
fi

if ! systemctl cat "$service" &>/dev/null; then
    echo "Service does not exist."
    exit 1
fi

if systemctl enable "$service"; then
    echo "$service enabled successfully."
else
    echo "Failed to enable $service."
    exit 1
fi
