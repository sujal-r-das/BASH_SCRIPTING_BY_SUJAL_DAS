#!/bin/bash

# Continuously monitor running processes

echo "===== Process Monitoring ====="

echo "Press Ctrl+C to stop monitoring."

while true
do
    clear

    echo "Process Monitoring - $(date)"

    echo
    ps -eo pid,ppid,stat,%cpu,%mem,comm --sort=-%cpu | head -11

    sleep 5
done
