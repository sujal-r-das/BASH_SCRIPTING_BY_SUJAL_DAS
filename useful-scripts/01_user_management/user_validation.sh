#!/bin/bash

# Validate whether a user exists

read -p "Enter username: " username

if [ -z "$username" ]; then
    echo "Username cannot be empty."
    exit 1
fi

if id "$username" &>/dev/null; then
    echo "User $username exists."
else
    echo "User $username does not exist."
fi
