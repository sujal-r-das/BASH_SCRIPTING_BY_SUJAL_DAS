#!/bin/bash

# -----------------------------------------
# GREP - Searching Text
# -----------------------------------------

# Creating sample log file

cat > application.log <<EOF
INFO Application started
ERROR Database connection failed
INFO User logged in
WARNING High memory usage
ERROR Service unavailable
INFO Application running
EOF

# Searching for a specific word

echo "----- Searching ERROR -----"

grep "ERROR" application.log

# Case-insensitive search

echo "----- Case Insensitive Search -----"

grep -i "error" application.log

# Displaying line numbers

echo "----- Displaying Line Numbers -----"

grep -n "ERROR" application.log

# Counting matching lines

echo "----- Counting Errors -----"

grep -c "ERROR" application.log

# Searching multiple patterns

echo "----- Searching Multiple Patterns -----"

grep -E "ERROR|WARNING" application.log

# Removing sample file

rm -f application.log
