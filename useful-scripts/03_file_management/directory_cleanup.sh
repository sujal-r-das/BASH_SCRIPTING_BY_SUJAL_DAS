#!/bin/bash

# Remove an empty directory

read -p "Enter directory path: " dirname

if [ ! -d "$dirname" ]; then
    echo "Directory does not exist."
    exit 1
fi

if [ -z "$(find "$dirname" -mindepth 1 -maxdepth 1 -print -quit)" ]; then
    if rmdir -- "$dirname"; then
        echo "Empty directory removed successfully."
    else
        echo "Failed to remove directory."
        exit 1
    fi
else
    echo "Directory is not empty. No files were removed."
fi
