#!/bin/bash

# Demonstrating command-line argument handling

# Checking whether arguments are provided

if [ $# -eq 0 ]; then

    echo "Error: No arguments provided."
    echo "Usage: $0 <name> <operating_system>"

    exit 1

fi

# Checking whether exactly two arguments are provided

if [ $# -ne 2 ]; then

    echo "Error: Please provide exactly two arguments."
    echo "Usage: $0 <name> <operating_system>"

    exit 1

fi

# Storing arguments in variables

name="$1"
os="$2"

# Displaying information

echo "---------- User Information ----------"

echo "Name: $name"
echo "Operating System: $os"

echo "---------------------------------------"
