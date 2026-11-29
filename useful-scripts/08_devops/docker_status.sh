#!/bin/bash

# Display Docker container status

if ! command -v docker &>/dev/null; then
    echo "Docker is not installed."
    exit 1
fi

if ! docker info &>/dev/null; then
    echo "Docker service is not running or access is denied."
    exit 1
fi

echo "===== Docker Containers ====="

docker ps -a

echo
echo "===== Docker Images ====="

docker images

echo "============================="
