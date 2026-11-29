#!/bin/bash

# -----------------------------------------
# String Operators in Bash
# -----------------------------------------

name="Sujal"
course="DevOps"
empty=""

# Checking whether strings are equal.

if [ "$name" = "Sujal" ]; then
    echo "Names are equal."
fi

# Checking whether strings are not equal.

if [ "$name" != "Admin" ]; then
    echo "Names are different."
fi

# Checking whether a string is empty.

if [ -z "$empty" ]; then
    echo "String is empty."
fi

# Checking whether a string is not empty.

if [ -n "$course" ]; then
    echo "Course is not empty."
fi

# Displaying string information.

echo "Name: $name"
echo "Course: $course"
