#!/bin/bash

# MySQL or MariaDB database backup

if ! command -v mysqldump &>/dev/null; then
    echo "mysqldump is not installed."
    exit 1
fi

read -p "Enter database name: " database
read -p "Enter backup directory: " destination

if [ -z "$database" ] || [ -z "$destination" ]; then
    echo "Database and destination cannot be empty."
    exit 1
fi

mkdir -p "$destination" || exit 1

timestamp=$(date +%Y%m%d_%H%M%S)
backup_file="$destination/${database}_${timestamp}.sql"

# mysqldump prompts for password if required
if mysqldump -u root -p "$database" > "$backup_file"; then
    echo "Database backup created: $backup_file"
else
    echo "Database backup failed."
    rm -f "$backup_file"
    exit 1
fi
