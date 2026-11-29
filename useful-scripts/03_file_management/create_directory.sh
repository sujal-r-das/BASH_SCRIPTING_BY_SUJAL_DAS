#!/bin/bash

# Create a new directory

read -p "Enter directory name: " dirname

if [ -z "$dirname" ]; then
    echo "Directory name cannot be empty."
    exit 1
fi

if [ -e "$dirname" ]; then
    echo "Path already exists."
    exit 1
fi

if mkdir -p "$dirname"; then
    echo "Directory created successfully: $dirname"
else
    echo "Failed to create directory."
    exit 1
fi
