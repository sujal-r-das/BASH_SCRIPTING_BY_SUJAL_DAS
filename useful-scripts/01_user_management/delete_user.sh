#!/bin/bash

# Delete a Linux user

if [ "$EUID" -ne 0 ]; then
    echo "Please run as root using sudo."
    exit 1
fi

read -p "Enter username to delete: " username

if ! id "$username" &>/dev/null; then
    echo "User does not exist."
    exit 1
fi

read -p "Are you sure? (yes/no): " confirm

if [ "$confirm" = "yes" ]; then
    userdel -r "$username"

    if [ $? -eq 0 ]; then
        echo "User deleted successfully."
    else
        echo "Failed to delete user."
    fi
else
    echo "Deletion cancelled."
fi
