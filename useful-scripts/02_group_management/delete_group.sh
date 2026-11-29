#!/bin/bash

# Delete a Linux group

if [ "$EUID" -ne 0 ]; then
    echo "Please run using sudo."
    exit 1
fi

read -p "Enter group name to delete: " group

if ! getent group "$group" > /dev/null; then
    echo "Group does not exist."
    exit 1
fi

read -p "Are you sure? (yes/no): " confirm

if [ "$confirm" = "yes" ]; then
    if groupdel "$group"; then
        echo "Group deleted successfully."
    else
        echo "Failed to delete group."
        echo "Check whether it is a user's primary group."
        exit 1
    fi
else
    echo "Deletion cancelled."
fi
