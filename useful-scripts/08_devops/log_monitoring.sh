#!/bin/bash

# Monitor application logs in real time

read -p "Enter log file path: " logfile

if [ ! -f "$logfile" ]; then
    echo "Log file does not exist."
    exit 1
fi

echo "Monitoring logs: $logfile"
echo "Press Ctrl+C to stop."

tail -f "$logfile"
