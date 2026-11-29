#!/bin/bash

# -----------------------------------------
# Function Arguments in Bash
# -----------------------------------------

# Defining a function that accepts arguments

user_information() {

    # Accessing function arguments

    name="$1"
    operating_system="$2"
    course="$3"

    echo "---------- User Information ----------"

    echo "Name: $name"

    echo "Operating System: $operating_system"

    echo "Course: $course"

    echo "--------------------------------------"

}

# Calling the function with arguments

user_information "Sujal" "Ubuntu" "DevOps"


# Another function example

directory_information() {

    echo "Directory Name: $1"

    echo "Directory Path: $2"

}

# Calling the function

directory_information "bash-scripting-for-git" "/home/sujal"
