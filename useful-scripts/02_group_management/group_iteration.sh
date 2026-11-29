#!/bin/bash

# Display all Linux groups

echo "===== Linux Groups ====="

while IFS=: read -r group password gid members
do
    echo "Group: $group | GID: $gid"
done < /etc/group

echo "========================"
