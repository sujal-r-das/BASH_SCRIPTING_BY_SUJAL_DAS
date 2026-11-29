#!/bin/bash

# Check Git repository status

if ! command -v git &>/dev/null; then
    echo "Git is not installed."
    exit 1
fi

read -p "Enter Git repository path: " directory

if [ ! -d "$directory" ]; then
    echo "Directory does not exist."
    exit 1
fi

if ! git -C "$directory" rev-parse --is-inside-work-tree &>/dev/null; then
    echo "Not a Git repository."
    exit 1
fi

echo "===== Git Status ====="

git -C "$directory" status --short

echo
echo "Current Branch:"

git -C "$directory" branch --show-current

echo
echo "Latest Commit:"

git -C "$directory" log -1 --oneline

echo "======================"
