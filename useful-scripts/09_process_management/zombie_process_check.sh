#!/bin/bash

# Identify zombie processes

echo "===== Zombie Process Check ====="

zombies=$(ps -eo pid,ppid,stat,comm | awk '$3 ~ /^Z/')

if [ -z "$zombies" ]; then
    echo "No zombie processes found."
else
    echo "Zombie processes detected:"
    echo "$zombies"
fi

echo "================================"
