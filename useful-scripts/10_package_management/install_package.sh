#!/bin/bash

# Install a package using APT

if [ "$EUID" -ne 0 ]; then
    echo "Please run using sudo."
    exit 1
fi

read -p "Enter package name: " package

if [ -z "$package" ]; then
    echo "Package name cannot be empty."
    exit 1
fi

if apt-get install -y "$package"; then
    echo "$package installed successfully."
else
    echo "Package installation failed."
    exit 1
fi
