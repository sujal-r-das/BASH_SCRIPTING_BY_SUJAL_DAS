#!/bin/bash

# Display all normal user accounts

echo "===== Linux User List ====="

awk -F: '$3 >= 1000 && $3 < 65534 {
    print "Username:", $1, "| UID:", $3, "| Home:", $6
}' /etc/passwd

echo "==========================="
