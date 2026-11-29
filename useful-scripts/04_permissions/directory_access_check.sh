#!/bin/bash

# Check directory access permissions

read -p "Enter directory path: " directory

if [ ! -d "$directory" ]; then
    echo "Directory does not exist."
    exit 1
fi

echo "===== Directory Access Check ====="

if [ -r "$directory" ]; then
    echo "Read permission: Yes"
else
    echo "Read permission: No"
fi

if [ -w "$directory" ]; then
    echo "Write permission: Yes"
else
    echo "Write permission: No"
fi

if [ -x "$directory" ]; then
    echo "Execute/Search permission: Yes"
else
    echo "Execute/Search permission: No"
fi

echo "==================================="
