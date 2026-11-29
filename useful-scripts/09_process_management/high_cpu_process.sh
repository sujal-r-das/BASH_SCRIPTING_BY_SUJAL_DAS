#!/bin/bash

# Display processes using the most CPU

echo "===== Top CPU Consuming Processes ====="

ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -11

echo "======================================="
