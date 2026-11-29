#!/bin/bash

# Check Linux service status

read -p "Enter service name: " service

if [ -z "$service" ]; then
    echo "Service name cannot be empty."
    exit 1
fi

if ! systemctl cat "$service" &>/dev/null; then
    echo "Service does not exist."
    exit 1
fi

echo "===== Service Status ====="

systemctl status "$service" --no-pager

echo "=========================="
