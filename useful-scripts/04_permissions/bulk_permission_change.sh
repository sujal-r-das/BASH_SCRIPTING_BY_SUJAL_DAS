#!/bin/bash

# Change permissions of all files in a directory

read -p "Enter directory path: " directory
read -p "Enter permission (e.g. 755, 644): " permission

if [ ! -d "$directory" ]; then
    echo "Directory does not exist."
    exit 1
fi

if [[ ! "$permission" =~ ^[0-7]{3,4}$ ]]; then
    echo "Invalid permission."
    exit 1
fi

read -p "Apply permission to all files in this directory? (yes/no): " confirm

if [ "$confirm" = "yes" ]; then
    find "$directory" -maxdepth 1 -type f \
        -exec chmod "$permission" {} +

    echo "Bulk permission change completed."
else
    echo "Operation cancelled."
fi
