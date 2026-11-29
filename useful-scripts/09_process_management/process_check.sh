#!/bin/bash

# Display running processes

echo "===== Running Processes ====="

ps aux

echo
echo "===== Current User Processes ====="

ps -u "$(whoami)"

echo
echo "===== Current Script Process ====="

ps -p $$ -o pid,ppid,stat,cmd

echo "=============================="
