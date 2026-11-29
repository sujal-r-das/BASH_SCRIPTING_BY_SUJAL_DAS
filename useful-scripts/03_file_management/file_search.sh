#!/bin/bash

# Search for files by name

read -p "Enter directory to search: " search_dir
read -p "Enter filename or pattern: " pattern

if [ ! -d "$search_dir" ]; then
    echo "Directory does not exist."
    exit 1
fi

if [ -z "$pattern" ]; then
    echo "Search pattern cannot be empty."
    exit 1
fi

echo "===== Search Results ====="

find "$search_dir" -type f -name "$pattern"

echo "=========================="
