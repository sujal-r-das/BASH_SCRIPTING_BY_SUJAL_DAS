#!/bin/bash

# -----------------------------------------
# CUT - Extracting Text
# -----------------------------------------

# Creating sample user information

cat > users.txt <<EOF
Sujal:Ubuntu:DevOps
Rahul:Debian:Linux
Amit:CentOS:Admin
Priya:Fedora:Cloud
EOF

# Displaying original content

echo "----- User Information -----"

cat users.txt

# Extracting first column using delimiter

echo "----- User Names -----"

cut -d ':' -f 1 users.txt

# Extracting second column

echo "----- Operating Systems -----"

cut -d ':' -f 2 users.txt

# Extracting first and third columns

echo "----- Name and Course -----"

cut -d ':' -f 1,3 users.txt

# Extracting characters by position

echo "----- First Five Characters -----"

cut -c 1-5 users.txt

# Removing sample file

rm -f users.txt
