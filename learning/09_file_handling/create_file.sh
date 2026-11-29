#!/bin/bash

# -----------------------------------------
# Creating Files and Directories
# -----------------------------------------

# Defining file and directory names

filename="devops_notes.txt"
directory="devops_practice"

# Creating an empty file

touch "$filename"

echo "File created: $filename"

# Creating a directory

mkdir -p "$directory"

echo "Directory created: $directory"

# Creating a file inside the directory

touch "$directory/learning.txt"

echo "File created inside $directory"

# Displaying directory contents

echo "Current Directory Contents:"

ls -l

echo "DevOps Directory Contents:"

ls -l "$directory"
