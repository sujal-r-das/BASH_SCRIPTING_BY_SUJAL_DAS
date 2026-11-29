#!/bin/bash

# Remove an installed package using APT

if [ "$EUID" -ne 0 ]; then
    echo "Please run using sudo."
    exit 1
fi

read -p "Enter package name to remove: " package

if [ -z "$package" ]; then
    echo "Package name cannot be empty."
    exit 1
fi

if ! dpkg-query -W -f='${db:Status-Status}' "$package" 2>/dev/null |
    grep -qx "installed"; then
    echo "Package is not installed."
    exit 1
fi

read -p "Remove $package? (yes/no): " confirm

if [ "$confirm" = "yes" ]; then
    if apt-get remove -y "$package"; then
        echo "$package removed successfully."
    else
        echo "Package removal failed."
        exit 1
    fi
else
    echo "Removal cancelled."
fi
