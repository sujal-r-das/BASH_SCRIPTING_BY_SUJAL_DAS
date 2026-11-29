#!/bin/bash

# Unlock a Linux user account

if [ "$EUID" -ne 0 ]; then
    echo "Please run as root using sudo."
    exit 1
fi

read -p "Enter username to unlock: " username

if ! id "$username" &>/dev/null; then
    echo "User does not exist."
    exit 1
fi

if passwd -u "$username"; then
    echo "User account unlocked successfully."
else
    echo "Failed to unlock user."
    exit 1
fi
