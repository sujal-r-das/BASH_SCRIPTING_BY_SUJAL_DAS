#!/bin/bash

# ---------------------------------
# Readonly Variables
# ---------------------------------

# Declaring variables

operating_system="Ubuntu"
shell="Bash"

# Making variables readonly

readonly operating_system
readonly shell

# Displaying variable values

echo "Operating System: $operating_system"
echo "Shell: $shell"

# Trying to modify a readonly variable will generate an error.

# operating_system="Windows"
