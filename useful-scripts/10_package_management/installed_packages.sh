#!/bin/bash

# Display installed packages

echo "===== Installed Packages ====="

apt list --installed 2>/dev/null

echo
echo "===== Total Installed Packages ====="

dpkg-query -W -f='${db:Status-Status}\n' |
    grep -c '^installed$'

echo "==================================="
