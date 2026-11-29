#!/bin/bash

# Create compressed backup of a directory

read -p "Enter directory to backup: " source

if [ ! -d "$source" ]; then
    echo "Directory does not exist."
    exit 1
fi

directory_name=$(basename "$source")
timestamp=$(date +%Y%m%d_%H%M%S)

backup_file="${directory_name}_${timestamp}.tar.gz"

if tar -czf "$backup_file" -C "$(dirname "$source")" "$directory_name"; then
    echo "Directory backup created: $backup_file"
else
    echo "Backup failed."
    rm -f "$backup_file"
    exit 1
fi
