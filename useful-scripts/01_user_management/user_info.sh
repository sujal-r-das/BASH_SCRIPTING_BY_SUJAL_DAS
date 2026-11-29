#!/bin/bash

# Display Linux user information

read -p "Enter username: " username

if ! id "$username" &>/dev/null; then
    echo "User does not exist."
    exit 1
fi

echo "===== User Information ====="

id "$username"

echo "Home Directory:"
getent passwd "$username" | cut -d: -f6

echo "Login Shell:"
getent passwd "$username" | cut -d: -f7

echo "Groups:"
groups "$username"

echo "============================"
