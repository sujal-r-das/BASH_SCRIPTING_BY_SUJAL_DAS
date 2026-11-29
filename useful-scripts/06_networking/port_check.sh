#!/bin/bash

# Check whether a TCP port is open

read -p "Enter hostname or IP address: " host
read -p "Enter port number: " port

if [ -z "$host" ]; then
    echo "Host cannot be empty."
    exit 1
fi

if [[ ! "$port" =~ ^[0-9]+$ ]] || 
   [ "$port" -lt 1 ] || [ "$port" -gt 65535 ]; then
    echo "Invalid port number."
    exit 1
fi

if timeout 3 bash -c "echo > /dev/tcp/$host/$port" 2>/dev/null; then
    echo "Port $port is OPEN on $host."
else
    echo "Port $port is CLOSED or unreachable on $host."
fi
