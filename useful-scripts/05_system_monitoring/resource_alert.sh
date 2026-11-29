#!/bin/bash

# Check disk and memory usage and display alerts

DISK_LIMIT=80
MEMORY_LIMIT=80

echo "===== Resource Monitoring ====="

# Get root filesystem disk usage
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

# Get memory usage percentage
MEMORY_USAGE=$(free | awk '/Mem:/ {
    if ($2 > 0)
        printf "%.0f", ($3/$2)*100
}')

echo "Disk Usage: ${DISK_USAGE}%"
echo "Memory Usage: ${MEMORY_USAGE}%"

# Check disk usage
if [ "$DISK_USAGE" -ge "$DISK_LIMIT" ]; then
    echo "WARNING: Disk usage is high!"
else
    echo "Disk usage is normal."
fi

# Check memory usage
if [ "$MEMORY_USAGE" -ge "$MEMORY_LIMIT" ]; then
    echo "WARNING: Memory usage is high!"
else
    echo "Memory usage is normal."
fi

echo "================================"
