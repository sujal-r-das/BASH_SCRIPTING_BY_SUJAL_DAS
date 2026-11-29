#!/bin/bash

# Remove a user from a supplementary group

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

if [ "$(id -gn "$username")" = "$group" ]; then
    echo "Cannot remove the user's primary group using this script."
    exit 1
fi

if ! id -nG "$username" | tr ' ' '\n' | grep -Fxq "$group"; then
    echo "User is not a member of this group."
    exit 1
fi

if gpasswd -d "$username" "$group"; then
    echo "User removed from group successfully."
else
    echo "Failed to remove user from group."
    exit 1
fi
