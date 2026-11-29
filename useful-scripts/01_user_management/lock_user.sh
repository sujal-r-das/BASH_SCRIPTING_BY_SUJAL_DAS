#!/bin/bash

# Lock a Linux user account

if [ "$EUID" -ne 0 ]; then
    echo "Please run as root using sudo."
    exit 1
fi

read -p "Enter username to lock: " username

if ! id "$username" &>/dev/null; then
    echo "User does not exist."
    exit 1
fi

if passwd -l "$username"; then
    echo "User account locked successfully."
else
    echo "Failed to lock user."
    exit 1
fi
