#!/bin/bash

# -----------------------------------------
# BACKGROUND PROCESS
# -----------------------------------------

# Starting a process in the background

sleep 100 &

# Storing the background process ID

process_id=$!

echo "Background Process Started."

echo "Process ID: $process_id"

# Displaying background jobs

echo "----- Background Jobs -----"

jobs -l

# Checking whether the process is running

if kill -0 "$process_id" 2>/dev/null; then

    echo "Process is running."

else

    echo "Process is not running."

fi

# Stopping the background process

kill "$process_id"

echo "Background Process Stopped."
