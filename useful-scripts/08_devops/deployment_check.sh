#!/bin/bash

# Check application deployment files

read -p "Enter deployment directory: " directory

if [ ! -d "$directory" ]; then
    echo "Deployment directory does not exist."
    exit 1
fi

echo "===== Deployment Check ====="

echo "Directory: $directory"

if [ -f "$directory/Dockerfile" ]; then
    echo "Dockerfile: Found"
else
    echo "Dockerfile: Not found"
fi

if [ -f "$directory/docker-compose.yml" ] ||
   [ -f "$directory/compose.yaml" ] ||
   [ -f "$directory/compose.yml" ]; then
    echo "Docker Compose file: Found"
else
    echo "Docker Compose file: Not found"
fi

if [ -d "$directory/.git" ]; then
    echo "Git repository: Found"
else
    echo "Git repository: Not found"
fi

echo "============================"
