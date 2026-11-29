#!/bin/bash

# Add a user to an existing group

if [ "$EUID" -ne 0 ]; then
    echo "Please run using sudo."
    exit 1
fi

read -p "Enter username: " username
read -p "Enter group name: " group

if ! id "$username" &>/dev/null; then
    echo "User does not exist."
    exit 1
fi

if ! getent group "$group" > /dev/null; then
    echo "Group does not exist."
    exit 1
fi

if usermod -aG "$group" "$username"; then
    echo "User added to group successfully."
    echo "User may need to log out and log in again."
else
    echo "Failed to add user to group."
    exit 1
fi
