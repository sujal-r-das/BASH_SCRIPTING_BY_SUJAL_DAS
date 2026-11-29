#!/bin/bash

# -----------------------------------------
# Logical Operators in Bash
# -----------------------------------------

age=22
experience=2

# AND operator: Both conditions must be true.

if [ "$age" -ge 18 ] && [ "$experience" -ge 1 ]; then
    echo "Eligible for the position."
else
    echo "Not eligible."
fi

# OR operator: At least one condition must be true.

if [ "$age" -ge 18 ] || [ "$experience" -ge 3 ]; then
    echo "At least one condition is satisfied."
else
    echo "Neither condition is satisfied."
fi

# NOT operator: Reverses the condition.

if ! [ "$age" -lt 18 ]; then
    echo "The person is not under 18."
fi
