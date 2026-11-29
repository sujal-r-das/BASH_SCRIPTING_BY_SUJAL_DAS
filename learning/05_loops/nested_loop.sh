#!/bin/bash

# -----------------------------------------
# NESTED LOOPS
# -----------------------------------------

# Outer loop

for server in Server1 Server2 Server3
do
    echo "Checking $server"

    # Inner loop

    for service in Nginx Docker SSH
    do
        echo "  Checking service: $service"
    done

    echo "-----------------------------"

done
