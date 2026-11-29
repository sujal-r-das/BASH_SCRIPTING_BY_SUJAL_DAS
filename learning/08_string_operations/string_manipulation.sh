#!/bin/bash

# -----------------------------------------
# String Slicing in Bash
# -----------------------------------------

# Declaring a string variable

course="Linux and DevOps"

# Extracting characters from a specific position

echo "Original String: $course"

echo "First Five Characters: ${course:0:5}"

echo "Characters from Position 10: ${course:10}"

echo "Extracting DevOps: ${course:10:6}"

# Extracting characters from the end

echo "Last Six Characters: ${course: -6}"
