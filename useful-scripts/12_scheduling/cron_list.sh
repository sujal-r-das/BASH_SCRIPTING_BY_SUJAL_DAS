#!/bin/bash

# Display scheduled cron jobs

echo "===== Current User Cron Jobs ====="

if ! command -v crontab &>/dev/null; then
    echo "Crontab is not installed."
    exit 1
fi

if crontab -l 2>/dev/null; then
    echo "=================================="
else
    echo "No cron jobs found."
fi
