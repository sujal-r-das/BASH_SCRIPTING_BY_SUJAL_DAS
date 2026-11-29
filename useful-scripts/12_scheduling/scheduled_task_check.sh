#!/bin/bash

# Check cron service and scheduled tasks

echo "===== Scheduling Information ====="

# Check cron service
if systemctl is-active --quiet cron; then
    echo "Cron service: Running"
else
    echo "Cron service: Not running"
fi

echo
echo "===== Cron Service Status ====="

systemctl status cron --no-pager

echo
echo "===== Current User Scheduled Tasks ====="

crontab -l 2>/dev/null || echo "No scheduled tasks found."

echo "================================"
