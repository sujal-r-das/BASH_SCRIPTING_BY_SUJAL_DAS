#!/bin/bash

# Update Ubuntu package lists and installed packages

if [ "$EUID" -ne 0 ]; then
    echo "Please run using sudo."
    exit 1
fi

echo "Updating package lists..."

if ! apt-get update; then
    echo "Package list update failed."
    exit 1
fi

echo
echo "Upgrading installed packages..."

if apt-get upgrade -y; then
    echo "System update completed successfully."
else
    echo "System upgrade failed."
    exit 1
fi
