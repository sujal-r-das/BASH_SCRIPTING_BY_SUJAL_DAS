#!/bin/bash

# Display password expiry information

if [ "$EUID" -ne 0 ]; then
    echo "Please run as root using sudo."
    exit 1
fi

read -p "Enter username: " username

if ! id "$username" &>/dev/null; then
    echo "User does not exist."
    exit 1
fi

echo "===== Password Expiry Information ====="

chage -l "$username"

echo "========================================"
