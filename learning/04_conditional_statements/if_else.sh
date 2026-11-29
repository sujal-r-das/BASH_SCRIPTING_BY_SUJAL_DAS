#!/bin/bash

# -----------------------------------------
# IF-ELSE Conditional Statement
# -----------------------------------------

# Declaring variables

disk_usage=85

# Checking disk usage

if [ "$disk_usage" -gt 80 ]; then

    echo "Warning: Disk usage is high!"

else

    echo "Disk usage is normal."

fi
