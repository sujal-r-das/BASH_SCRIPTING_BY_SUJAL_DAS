#!/bin/bash

# Keep recent backups and remove older ones

read -p "Enter backup directory: " backup_dir
read -p "How many recent backups should be kept? " keep

if [ ! -d "$backup_dir" ]; then
    echo "Backup directory does not exist."
    exit 1
fi

if [[ ! "$keep" =~ ^[1-9][0-9]*$ ]]; then
    echo "Enter a valid positive number."
    exit 1
fi

mapfile -t backups < <(
    find "$backup_dir" -maxdepth 1 -type f -name "*.tar.gz" \
        -printf '%T@ %p\n' | sort -rn | cut -d' ' -f2-
)

total=${#backups[@]}

echo "Total backups: $total"

if [ "$total" -le "$keep" ]; then
    echo "No old backups to remove."
    exit 0
fi

echo "===== Backups to Remove ====="

for ((i=keep; i<total; i++))
do
    echo "${backups[$i]}"
done

read -p "Delete these old backups? (yes/no): " confirm

if [ "$confirm" = "yes" ]; then
    for ((i=keep; i<total; i++))
    do
        rm -- "${backups[$i]}"
    done

    echo "Backup rotation completed."
else
    echo "Operation cancelled."
fi
