#!/bin/bash

# Display network interface information

echo "===== Network Interfaces ====="

ip -br addr

echo
echo "===== Interface Details ====="

ip link show

echo
echo "===== Active Interfaces ====="

ip -br link | awk '$2 == "UP" {print $1, $2}'

echo "=============================="
