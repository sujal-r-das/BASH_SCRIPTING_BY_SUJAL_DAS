#!/bin/bash

# -----------------------------------------
# Reading Files in Bash
# -----------------------------------------

# Defining filename

filename="devops_notes.txt"

# Creating sample content if the file does not exist

if [ ! -f "$filename" ]; then

    echo "Linux Administration" > "$filename"
    echo "Bash Scripting" >> "$filename"
    echo "DevOps Automation" >> "$filename"

fi

# Checking whether the file exists

if [ -f "$filename" ]; then

    echo "Reading file: $filename"

    # Reading file content

    cat "$filename"

else

    echo "File does not exist."

fi

# Reading file line by line

echo "---------- Reading Line by Line ----------"

while IFS= read -r line
do
    echo "$line"

done < "$filename"
