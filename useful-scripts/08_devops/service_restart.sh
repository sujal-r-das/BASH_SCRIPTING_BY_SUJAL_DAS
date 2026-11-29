#!/bin/bash

# Restart a Linux service

if [ "$EUID" -ne 0 ]; then
    echo "Please run using sudo."
    exit 1
fi

read -p "Enter service name: " service

if [ -z "$service" ]; then
    echo "Service name cannot be empty."
    exit 1
fi

if ! systemctl list-unit-files "${service}.service" --no-legend |
    grep -q "^${service}.service"; then
    echo "Service not found."
    exit 1
fi

if systemctl restart "$service"; then
    echo "$service restarted successfully."
    systemctl status "$service" --no-pager
else
    echo "Failed to restart $service."
    exit 1
fi
