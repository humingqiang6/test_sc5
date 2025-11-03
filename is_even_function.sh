#!/bin/bash

# Function to check if a number is even
is_even() {
    local number=$1
    
    # Check if the number is provided
    if [ -z "$number" ]; then
        echo "Error: No number provided"
        return 1
    fi
    
    # Check if the number is an integer
    if ! [[ "$number" =~ ^-?[0-9]+$ ]]; then
        echo "Error: '$number' is not a valid integer"
        return 1
    fi
    
    # Check if the number is even using modulo operator
    if [ $((number % 2)) -eq 0 ]; then
        echo "true"
        return 0
    else
        echo "false"
        return 1
    fi
}

# Example usage:
# is_even 4  # returns "true"
# is_even 7  # returns "false"