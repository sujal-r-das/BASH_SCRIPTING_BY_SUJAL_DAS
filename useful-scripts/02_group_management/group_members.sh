#!/bin/bash

# Display members of a Linux group

read -p "Enter group name: " group

if ! getent group "$group" > /dev/null; then
    echo "Group does not exist."
    exit 1
fi

echo "===== Members of $group ====="

members=$(getent group "$group" | cut -d: -f4)

if [ -z "$members" ]; then
    echo "No supplementary members listed."
else
    echo "$members" | tr ',' '\n'
fi

echo "============================="
