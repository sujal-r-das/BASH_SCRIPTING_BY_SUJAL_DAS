#!/bin/bash

# -----------------------------------------
# File Iteration in Bash
# -----------------------------------------

# Creating sample files

touch file1.txt file2.txt file3.txt

# Iterating through text files

echo "---------- Available Files ----------"

for file in *.txt
do

    # Checking whether matching files exist

    if [ -f "$file" ]; then

        echo "File: $file"

    fi

done

# Displaying total number of text files

count=0

for file in *.txt
do

    if [ -f "$file" ]; then

        count=$((count + 1))

    fi

done

echo "Total Text Files: $count"
