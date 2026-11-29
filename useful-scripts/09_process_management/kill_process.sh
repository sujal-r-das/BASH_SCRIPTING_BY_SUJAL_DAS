#!/bin/bash

# Terminate a process using its PID

read -p "Enter process ID (PID): " pid

if [[ ! "$pid" =~ ^[1-9][0-9]*$ ]]; then
    echo "Invalid PID."
    exit 1
fi

if [ "$pid" -eq 1 ] || [ "$pid" -eq "$$" ]; then
    echo "Refusing to terminate this process."
    exit 1
fi

if ! kill -0 "$pid" 2>/dev/null; then
    echo "Process does not exist or cannot be accessed."
    exit 1
fi

ps -p "$pid" -o pid,comm,args

read -p "Send termination signal to this process? (yes/no): " confirm

if [ "$confirm" = "yes" ]; then
    if kill -TERM "$pid"; then
        echo "Termination signal sent to PID $pid."
    else
        echo "Failed to terminate process."
        exit 1
    fi
else
    echo "Operation cancelled."
fi
