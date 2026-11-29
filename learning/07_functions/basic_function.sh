#!/bin/bash

# -----------------------------------------
# Basic Functions in Bash
# -----------------------------------------

# Defining a function

welcome_message() {

    echo "Welcome to Bash Scripting!"

    echo "Learning Linux and DevOps."

}

# Calling the function

welcome_message


# Defining another function

system_information() {

    echo "Current User: $USER"

    echo "Hostname: $HOSTNAME"

    echo "Current Directory: $PWD"

}

# Calling the function

system_information
