#!/bin/bash

# Add a scheduled task to the current user's crontab

read -p "Enter cron schedule (e.g. */5 * * * *): " schedule
read -p "Enter command or script path: " command

if [ -z "$schedule" ] || [ -z "$command" ]; then
    echo "Schedule and command cannot be empty."
    exit 1
fi

# Validate cron expression
if ! command -v crontab &>/dev/null; then
    echo "Crontab is not installed."
    exit 1
fi

if ! { echo "$schedule $command"; } | crontab -T - 2>/dev/null; then
    echo "Invalid cron schedule or command."
    exit 1
fi

read -p "Add this scheduled task? (yes/no): " confirm

if [ "$confirm" = "yes" ]; then
    (crontab -l 2>/dev/null; echo "$schedule $command") | crontab -

    if [ $? -eq 0 ]; then
        echo "Cron job added successfully."
    else
        echo "Failed to add cron job."
        exit 1
    fi
else
    echo "Operation cancelled."
fi
