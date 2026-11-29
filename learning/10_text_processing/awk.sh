#!/bin/bash

# -----------------------------------------
# AWK - Text Processing
# -----------------------------------------

# Creating sample server information

cat > servers.txt <<EOF
Server1 Ubuntu 80
Server2 Debian 90
Server3 CentOS 70
Server4 Fedora 85
EOF

# Displaying original content

echo "----- Server Information -----"

cat servers.txt

# Printing first column

echo "----- Server Names -----"

awk '{print $1}' servers.txt

# Printing second column

echo "----- Operating Systems -----"

awk '{print $2}' servers.txt

# Printing first and third columns

echo "----- Server and Usage -----"

awk '{print $1, $3}' servers.txt

# Filtering records where third column is greater than 80

echo "----- Servers with Usage Above 80 -----"

awk '$3 > 80 {print $1, $3}' servers.txt

# Displaying total number of records

echo "----- Total Servers -----"

awk 'END {print NR}' servers.txt

# Removing sample file

rm -f servers.txt
