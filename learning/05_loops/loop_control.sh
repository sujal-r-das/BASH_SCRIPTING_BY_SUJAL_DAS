#!/bin/bash

# -----------------------------------------
# LOOP CONTROL
# -----------------------------------------

# BREAK example

echo "----- BREAK Example -----"

for number in 1 2 3 4 5
do
    if [ "$number" -eq 3 ]; then
        echo "Breaking the loop."
        break
    fi

    echo "Number: $number"
done


# CONTINUE example

echo "----- CONTINUE Example -----"

for number in 1 2 3 4 5
do
    if [ "$number" -eq 3 ]; then
        echo "Skipping number 3."
        continue
    fi

    echo "Number: $number"
done
