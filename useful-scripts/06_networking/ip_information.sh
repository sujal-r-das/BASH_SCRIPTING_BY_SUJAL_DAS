#!/bin/bash

# Display IP address information

echo "===== IP Information ====="

echo "Hostname:"
hostname

echo
echo "IP Addresses:"
hostname -I

echo
echo "Network Routing:"
ip route

echo
echo "DNS Configuration:"
cat /etc/resolv.conf

echo "=========================="
