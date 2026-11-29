#!/bin/bash

# Display memory usage information

echo "===== Memory Usage ====="

free -h

echo
echo "===== Memory Details ====="

grep -E 'MemTotal|MemAvailable|SwapTotal|SwapFree' /proc/meminfo

echo "=========================="
