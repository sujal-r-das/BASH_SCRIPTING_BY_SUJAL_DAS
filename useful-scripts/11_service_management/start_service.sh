#!/bin/bash

# Start a Linux service using systemctl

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

if systemctl start "$service"; then
    echo "$service started successfully."
else
    echo "Failed to start $service."
    exit 1
fi
