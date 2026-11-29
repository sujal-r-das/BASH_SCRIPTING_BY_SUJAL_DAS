#!/bin/bash

# -----------------------------------------
# String Length in Bash
# -----------------------------------------

# Declaring a string variable

name="Sujal Das"
course="Linux and DevOps"

# Calculating string length using #

echo "Name: $name"
echo "Name Length: ${#name}"

echo "Course: $course"
echo "Course Length: ${#course}"

# Storing string length in a variable

length=${#course}

echo "Total Characters in Course: $length"
