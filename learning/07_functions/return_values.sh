#!/bin/bash

# -----------------------------------------
# Return Values in Bash
# -----------------------------------------

# Function using return status

check_number() {

    number="$1"

    if [ "$number" -ge 10 ]; then

        return 0

    else

        return 1

    fi

}

# Calling the function

check_number 15

# Checking function return status

if [ $? -eq 0 ]; then

    echo "Number is greater than or equal to 10."

else

    echo "Number is less than 10."

fi


# Function returning data using echo

get_username() {

    echo "Sujal"

}

# Storing function output in a variable

name=$(get_username)

echo "Username: $name"
