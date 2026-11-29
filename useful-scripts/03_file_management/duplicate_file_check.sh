#!/bin/bash

# Find files with identical content using checksums

read -p "Enter directory path: " search_dir

if [ ! -d "$search_dir" ]; then
    echo "Directory does not exist."
    exit 1
fi

echo "===== Duplicate Files ====="

find "$search_dir" -type f -exec sha256sum {} + |
    sort |
    awk '
    {
        hash = $1
        file = substr($0, index($0, $2))

        if (hash == previous_hash) {
            if (!shown) {
                print previous_file
                shown = 1
            }
            print file
        } else {
            shown = 0
        }

        previous_hash = hash
        previous_file = file
    }'

echo "==========================="
