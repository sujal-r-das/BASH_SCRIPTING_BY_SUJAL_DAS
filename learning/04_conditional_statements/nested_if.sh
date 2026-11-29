#!/bin/bash

# -----------------------------------------
# Nested IF Conditional Statement
# -----------------------------------------

# Declaring variables

username="admin"
password="linux123"

# Checking username

if [ "$username" = "admin" ]; then

    echo "Username verified."

    # Checking password inside the first condition

    if [ "$password" = "linux123" ]; then

        echo "Login successful."

    else

        echo "Incorrect password."

    fi

else

    echo "Invalid username."

fi
