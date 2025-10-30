#!/bin/bash

# Function to check disk usage
check_disk_usage() {
    # Get the disk usage percentage (removing the % sign)
    usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
    
    # Check if usage is greater than 80%
    if [ "$usage" -gt 80 ]; then
        echo "ALERT: Disk usage is ${usage}% which is over 80%!"
        # You can add additional alert mechanisms here (email, logging, etc.)
        exit 1
    else
        echo "Disk usage is ${usage}%, which is acceptable."
        exit 0
    fi
}

# Call the function
check_disk_usage