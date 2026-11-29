#!/bin/bash

# Change file or directory permissions

read -p "Enter file or directory path: " path
read -p "Enter permission (e.g. 755, 644): " permission

if [ ! -e "$path" ]; then
    echo "Path does not exist."
    exit 1
fi

if [[ ! "$permission" =~ ^[0-7]{3,4}$ ]]; then
    echo "Invalid permission. Use values like 755 or 644."
    exit 1
fi

if chmod "$permission" -- "$path"; then
    echo "Permissions updated successfully."
    ls -ld -- "$path"
else
    echo "Failed to change permissions."
    exit 1
fi
