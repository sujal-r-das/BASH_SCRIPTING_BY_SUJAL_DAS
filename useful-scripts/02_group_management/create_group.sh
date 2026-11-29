#!/bin/bash

# Create a new Linux group

if [ "$EUID" -ne 0 ]; then
    echo "Please run using sudo."
    exit 1
fi

read -p "Enter group name: " group

if [ -z "$group" ]; then
    echo "Group name cannot be empty."
    exit 1
fi

if getent group "$group" > /dev/null; then
    echo "Group already exists."
    exit 1
fi

if groupadd "$group"; then
    echo "Group $group created successfully."
else
    echo "Failed to create group."
    exit 1
fi
