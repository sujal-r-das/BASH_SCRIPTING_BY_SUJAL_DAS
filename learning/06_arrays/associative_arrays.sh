#!/bin/bash

# -----------------------------------------
# Associative Arrays in Bash
# -----------------------------------------

# Declaring an associative array

declare -A server_info

# Assigning values using keys

server_info[OS]="Ubuntu"
server_info[WebServer]="Nginx"
server_info[Database]="MySQL"
server_info[Container]="Docker"

# Accessing values using keys

echo "Operating System: ${server_info[OS]}"

echo "Web Server: ${server_info[WebServer]}"

echo "Database: ${server_info[Database]}"

echo "Container: ${server_info[Container]}"

# Displaying all keys

echo "Available Keys: ${!server_info[@]}"

# Displaying all values

echo "Available Values: ${server_info[@]}"

# Displaying total elements

echo "Total Elements: ${#server_info[@]}"

# Adding a new key-value pair

server_info[Monitoring]="Prometheus"

echo "Updated Monitoring: ${server_info[Monitoring]}"
