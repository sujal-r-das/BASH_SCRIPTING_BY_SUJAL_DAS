#!/bin/bash

# -----------------------------------------
# WHILE LOOP
# -----------------------------------------

count=1

# Loop executes while count is less than or equal to 5

while [ "$count" -le 5 ]
do
    echo "Iteration: $count"

    # Incrementing the counter

    count=$((count + 1))
done

echo "Loop completed."
