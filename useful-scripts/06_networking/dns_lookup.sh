#!/bin/bash

# Perform DNS lookup

read -p "Enter domain name: " domain

if [ -z "$domain" ]; then
    echo "Domain cannot be empty."
    exit 1
fi

echo "===== DNS Lookup ====="

if command -v dig &>/dev/null; then
    dig "$domain" +short
elif command -v nslookup &>/dev/null; then
    nslookup "$domain"
else
    echo "Install dnsutils: sudo apt install dnsutils"
    exit 1
fi

echo "======================"
