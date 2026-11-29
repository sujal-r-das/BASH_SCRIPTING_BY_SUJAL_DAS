#!/bin/bash

# -----------------------------------------
# UNTIL LOOP
# -----------------------------------------

count=1

# Loop continues until count becomes greater than 5

until [ "$count" -gt 5 ]
do
    echo "Iteration: $count"

    # Incrementing the counter

    count=$((count + 1))
done

echo "Loop completed."
