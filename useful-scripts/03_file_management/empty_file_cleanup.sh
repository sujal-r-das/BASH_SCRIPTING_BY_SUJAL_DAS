#!/bin/bash

# Find and optionally remove empty files

read -p "Enter directory path: " search_dir

if [ ! -d "$search_dir" ]; then
    echo "Directory does not exist."
    exit 1
fi

echo "===== Empty Files ====="

find "$search_dir" -type f -empty -print

read -p "Delete these empty files? (yes/no): " confirm

if [ "$confirm" = "yes" ]; then
    find "$search_dir" -type f -empty -delete
    echo "Empty files removed."
else
    echo "Cleanup cancelled."
fi
