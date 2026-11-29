#!/bin/bash

# Automated file backup with timestamp

read -p "Enter source directory: " source
read -p "Enter backup destination: " destination

if [ ! -d "$source" ]; then
    echo "Source directory does not exist."
    exit 1
fi

mkdir -p "$destination" || exit 1

timestamp=$(date +%Y%m%d_%H%M%S)
backup_file="$destination/backup_$timestamp.tar.gz"

if tar -czf "$backup_file" -C "$source" .; then
    echo "Backup created successfully: $backup_file"
else
    echo "Backup failed."
    rm -f "$backup_file"
    exit 1
fi
