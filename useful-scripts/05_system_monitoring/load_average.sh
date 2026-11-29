#!/bin/bash

# Display system load average

echo "===== Load Average ====="

uptime

echo
echo "===== Load Average Details ====="

cat /proc/loadavg

echo
echo "CPU Cores: $(nproc)"

echo "==============================="
