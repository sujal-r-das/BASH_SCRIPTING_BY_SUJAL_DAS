#!/bin/bash

# -----------------------------------------
# PROCESS MONITORING
# -----------------------------------------

# Displaying system uptime

echo "----- System Uptime -----"

uptime

# Displaying CPU information

echo "----- CPU Information -----"

nproc

# Displaying memory usage

echo "----- Memory Usage -----"

free -h

# Displaying disk usage

echo "----- Disk Usage -----"

df -h

# Displaying process information

echo "----- Top Processes -----"

ps aux --sort=-%cpu | head -6

# Displaying top command

echo "----- Process Monitoring -----"

echo "Run the following command for live monitoring:"
echo "top"
