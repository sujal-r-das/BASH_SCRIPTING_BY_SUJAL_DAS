#!/bin/bash

# -----------------------------------------
# SED - Stream Editor
# -----------------------------------------

# Creating sample file

cat > server.txt <<EOF
Ubuntu Server
Apache Server
MySQL Database
Ubuntu Server
Docker Container
EOF

# Displaying original content

echo "----- Original Content -----"

cat server.txt

# Replacing the first occurrence in each line

echo "----- Replacing Ubuntu with Linux -----"

sed 's/Ubuntu/Linux/' server.txt

# Replacing all occurrences in each line

echo "----- Replacing All Occurrences -----"

sed 's/Server/System/g' server.txt

# Deleting a specific line

echo "----- Deleting Line 2 -----"

sed '2d' server.txt

# Replacing text directly in the file

sed -i 's/Apache/Nginx/' server.txt

echo "----- Updated File Content -----"

cat server.txt

# Removing sample file

rm -f server.txt
