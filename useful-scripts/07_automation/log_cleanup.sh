#!/bin/bash

# Find and remove old log files

read -p "Enter log directory: " log_dir
read -p "Delete logs older than how many days? " days

if [ ! -d "$log_dir" ]; then
    echo "Directory does not exist."
    exit 1
fi

if [[ ! "$days" =~ ^[0-9]+$ ]]; then
    echo "Enter a valid number of days."
    exit 1
fi

echo "===== Old Log Files ====="

find "$log_dir" -type f -name "*.log" -mtime +"$days" -print

read -p "Delete these files? (yes/no): " confirm

if [ "$confirm" = "yes" ]; then
    find "$log_dir" -type f -name "*.log" -mtime +"$days" -delete
    echo "Old log files cleaned."
else
    echo "Cleanup cancelled."
fi
