#!/bin/bash

# Create a new Linux user

if [ "$EUID" -ne 0 ]; then
    echo "Please run as root using sudo."
    exit 1
fi

read -p "Enter username: " username

if [ -z "$username" ]; then
    echo "Username cannot be empty."
    exit 1
fi

if id "$username" &>/dev/null; then
    echo "User already exists."
    exit 1
fi

useradd -m -s /bin/bash "$username"

if [ $? -eq 0 ]; then
    echo "User $username created successfully."
    passwd "$username"
else
    echo "Failed to create user."
    exit 1
fi
