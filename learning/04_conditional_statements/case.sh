#!/bin/bash

# -----------------------------------------
# CASE Conditional Statement
# -----------------------------------------

# Declaring a variable

service="nginx"

# Checking service name using case

case "$service" in

    nginx)
        echo "Managing Nginx web server."
        ;;

    apache)
        echo "Managing Apache web server."
        ;;

    mysql)
        echo "Managing MySQL database."
        ;;

    docker)
        echo "Managing Docker service."
        ;;

    *)
        echo "Unknown service."
        ;;

esac
