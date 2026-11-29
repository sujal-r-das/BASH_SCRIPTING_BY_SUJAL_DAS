#!/bin/bash

# -----------------------------------------
# C-STYLE FOR LOOP
# -----------------------------------------

# Initialization: count=1
# Condition: count <= 5
# Increment: count++

for (( count=1; count<=5; count++ ))
do
    echo "Iteration: $count"
done

echo "Loop completed."
