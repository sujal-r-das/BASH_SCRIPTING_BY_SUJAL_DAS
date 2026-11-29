#!/bin/bash

# Monitor Linux service status

read -p "Enter service name (e.g. nginx): " service

if [ -z "$service" ]; then
    echo "Service name cannot be empty."
    exit 1
fi

if ! systemctl list-unit-files "${service}.service" --no-legend |
    grep -q "^${service}.service"; then
    echo "Service not found."
    exit 1
fi

echo "===== Service Status ====="

if systemctl is-active --quiet "$service"; then
    echo "$service is RUNNING."
else
    echo "$service is NOT RUNNING."
fi

systemctl status "$service" --no-pager

echo "=========================="
