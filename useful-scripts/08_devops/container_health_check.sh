#!/bin/bash

# Check Docker container health and status

if ! command -v docker &>/dev/null; then
    echo "Docker is not installed."
    exit 1
fi

if ! docker info &>/dev/null; then
    echo "Docker service is not running or access is denied."
    exit 1
fi

read -p "Enter container name or ID: " container

if [ -z "$container" ]; then
    echo "Container name cannot be empty."
    exit 1
fi

if ! docker inspect "$container" &>/dev/null; then
    echo "Container does not exist."
    exit 1
fi

echo "===== Container Health ====="

docker inspect --format \
'Name: {{.Name}}
Status: {{.State.Status}}
Running: {{.State.Running}}
Health: {{if .State.Health}}{{.State.Health.Status}}{{else}}Not configured{{end}}' \
"$container"

echo "============================"
