#!/bin/bash

# -----------------------------------------
# Indexed Arrays in Bash
# -----------------------------------------

# Declaring an indexed array

operating_systems=("Ubuntu" "Debian" "Fedora" "CentOS")

# Accessing array elements using index

echo "First OS: ${operating_systems[0]}"
echo "Second OS: ${operating_systems[1]}"
echo "Third OS: ${operating_systems[2]}"

# Displaying all array elements

echo "All Operating Systems: ${operating_systems[@]}"

# Displaying array length

echo "Total Elements: ${#operating_systems[@]}"

# Adding a new element

operating_systems+=("Arch")

echo "Updated Array: ${operating_systems[@]}"

# Modifying an existing element

operating_systems[1]="Linux Mint"

echo "Modified Array: ${operating_systems[@]}"

# Removing an element

unset 'operating_systems[2]'

echo "Array after removal: ${operating_systems[@]}"
