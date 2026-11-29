#!/bin/bash

# Display file permissions and ownership

read -p "Enter file or directory path: " path

if [ ! -e "$path" ]; then
    echo "Path does not exist."
    exit 1
fi

echo "===== Permission Information ====="

ls -ld -- "$path"

stat -c "Owner: %U | Group: %G | Permissions: %A (%a)" -- "$path"

echo "==================================="
