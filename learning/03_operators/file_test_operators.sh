#!/bin/bash

# -----------------------------------------
# File Test Operators in Bash
# -----------------------------------------

file="test.txt"
directory="devops"

# Creating a sample file and directory.

touch "$file"
mkdir -p "$directory"

# Checking whether a file exists.

if [ -e "$file" ]; then
    echo "$file exists."
fi

# Checking whether it is a regular file.

if [ -f "$file" ]; then
    echo "$file is a regular file."
fi

# Checking whether a directory exists.

if [ -d "$directory" ]; then
    echo "$directory is a directory."
fi

# Checking file permissions.

if [ -r "$file" ]; then
    echo "File is readable."
fi

if [ -w "$file" ]; then
    echo "File is writable."
fi

if [ -x "$file" ]; then
    echo "File is executable."
else
    echo "File is not executable."
fi

# Checking whether a file is empty.

if [ -s "$file" ]; then
    echo "File is not empty."
else
    echo "File is empty."
fi

# Removing test resources created by this script.

rm -f "$file"
rmdir "$directory"
