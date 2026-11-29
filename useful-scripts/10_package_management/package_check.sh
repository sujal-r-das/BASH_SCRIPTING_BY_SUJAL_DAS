#!/bin/bash

# Check whether a package is installed

read -p "Enter package name: " package

if [ -z "$package" ]; then
    echo "Package name cannot be empty."
    exit 1
fi

if dpkg-query -W -f='${db:Status-Status}' "$package" 2>/dev/null |
    grep -qx "installed"; then
    echo "$package is installed."
else
    echo "$package is not installed."
fi
