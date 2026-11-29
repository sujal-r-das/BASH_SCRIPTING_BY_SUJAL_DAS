#!/bin/bash

# Create a new file

read -p "Enter file name: " filename

if [ -z "$filename" ]; then
    echo "Filename cannot be empty."
    exit 1
fi

if [ -e "$filename" ]; then
    echo "File or directory already exists."
    exit 1
fi

if touch "$filename"; then
    echo "File created successfully: $filename"
else
    echo "Failed to create file."
    exit 1
fi
