#!/bin/bash

# -----------------------------------------
# PROCESS CHECKING
# -----------------------------------------

# Displaying current user

echo "Current User: $USER"

# Displaying running processes

echo "----- Running Processes -----"

ps aux

# Searching for a specific process

echo "----- Searching for Nginx -----"

ps aux | grep "[n]ginx"

# Checking process using pgrep

echo "----- Process ID -----"

pgrep -a nginx

# Displaying process information

echo "----- Process Information -----"

ps -p $$ -o pid,ppid,stat,cmd
