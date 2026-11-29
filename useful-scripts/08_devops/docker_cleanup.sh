#!/bin/bash

# Remove unused Docker resources

if ! command -v docker &>/dev/null; then
    echo "Docker is not installed."
    exit 1
fi

if ! docker info &>/dev/null; then
    echo "Docker service is not running or access is denied."
    exit 1
fi

echo "===== Docker Cleanup ====="

echo "Current Docker disk usage:"
docker system df

read -p "Remove unused Docker resources? (yes/no): " confirm

if [ "$confirm" = "yes" ]; then
    docker system prune -f

    echo "Docker cleanup completed."
else
    echo "Cleanup cancelled."
fi
