#!/bin/bash

# Display system information

echo "===== System Information ====="

echo "Hostname: $(hostname)"
echo "Username: $(whoami)"
echo "Operating System: $(. /etc/os-release && echo "$PRETTY_NAME")"
echo "Kernel: $(uname -r)"
echo "Architecture: $(uname -m)"
echo "Current Date: $(date)"
echo "IP Address: $(hostname -I)"

echo "================================"
