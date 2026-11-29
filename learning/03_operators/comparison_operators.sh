#!/bin/bash

# -----------------------------------------
# Comparison Operators in Bash
# -----------------------------------------

a=20
b=10

# Comparing numerical values

if [ "$a" -eq "$b" ]; then
    echo "Both numbers are equal."
fi

if [ "$a" -ne "$b" ]; then
    echo "Numbers are not equal."
fi

if [ "$a" -gt "$b" ]; then
    echo "$a is greater than $b."
fi

if [ "$a" -lt "$b" ]; then
    echo "$a is less than $b."
fi

if [ "$a" -ge "$b" ]; then
    echo "$a is greater than or equal to $b."
fi

if [ "$a" -le "$b" ]; then
    echo "$a is less than or equal to $b."
fi
