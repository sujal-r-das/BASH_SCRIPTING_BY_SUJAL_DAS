#!/bin/bash

# Check application availability using HTTP

read -p "Enter application URL: " url

if [ -z "$url" ]; then
    echo "URL cannot be empty."
    exit 1
fi

if ! command -v curl &>/dev/null; then
    echo "Install curl: sudo apt install curl"
    exit 1
fi

echo "Checking application: $url"

http_code=$(curl -L -sS -o /dev/null \
    -w "%{http_code}" --max-time 10 "$url")

if [ $? -ne 0 ]; then
    echo "Application is unreachable."
    exit 1
fi

echo "HTTP Status Code: $http_code"

if [[ "$http_code" =~ ^[23][0-9][0-9]$ ]]; then
    echo "Application is responding."
else
    echo "WARNING: Application returned an unsuccessful HTTP status."
    exit 1
fi
