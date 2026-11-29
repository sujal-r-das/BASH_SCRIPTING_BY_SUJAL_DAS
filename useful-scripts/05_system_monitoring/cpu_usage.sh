#!/bin/bash

# Display CPU information and usage

echo "===== CPU Information ====="

lscpu | grep -E 'Model name|CPU\(s\)|Core|Thread'

echo
echo "===== CPU Usage ====="

top -bn1 | grep "%Cpu(s)"

echo "==========================="
