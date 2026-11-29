#!/bin/bash

# Display disk usage information

echo "===== Disk Usage ====="

df -h

echo
echo "===== Disk Usage by Filesystem ====="

df -h --output=source,pcent,target | tail -n +2

echo "======================"
