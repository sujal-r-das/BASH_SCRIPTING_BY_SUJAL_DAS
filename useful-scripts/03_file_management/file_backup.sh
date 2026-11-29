#!/bin/bash

# Create a backup of a file

read -p "Enter file path: " filepath

if [ ! -f "$filepath" ]; then
    echo "File does not exist."
    exit 1
fi

backup="${filepath}.bak"

if [ -e "$backup" ]; then
    echo "Backup already exists: $backup"
    exit 1
fi

if cp -p -- "$filepath" "$backup"; then
    echo "Backup created: $backup"
else
    echo "Backup failed."
    exit 1
fi
