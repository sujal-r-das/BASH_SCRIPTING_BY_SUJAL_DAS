#!/bin/bash

# Create multiple Linux users

if [ "$EUID" -ne 0 ]; then
    echo "Please run as root using sudo."
    exit 1
fi

read -p "Enter number of users to create: " count

if ! [[ "$count" =~ ^[1-9][0-9]*$ ]]; then
    echo "Please enter a valid positive number."
    exit 1
fi

for ((i=1; i<=count; i++))
do
    read -p "Enter username $i: " username

    if [[ ! "$username" =~ ^[a-z_][a-z0-9_-]*\$?$ ]]; then
        echo "Invalid username. Skipping."
        continue
    fi

    if id "$username" &>/dev/null; then
        echo "User $username already exists. Skipping."
        continue
    fi

    if useradd -m -s /bin/bash "$username"; then
        echo "User $username created successfully."
    else
        echo "Failed to create $username."
    fi
done

echo "Bulk user creation completed."
