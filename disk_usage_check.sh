#!/bin/bash

# Function to check disk usage
check_disk_usage() {
    # Get the disk usage percentage (only the number)
    usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
    
    echo "Current disk usage: ${usage}%"
    
    # Check if usage is over 80%
    if [ "$usage" -gt 80 ]; then
        echo "ALERT: Disk usage is over 80%!"
        echo "Current usage: ${usage}%"
        # You can add additional alert mechanisms here (email, logging, etc.)
        return 1
    else
        echo "Disk usage is normal: ${usage}%"
        return 0
    fi
}

# Call the function
check_disk_usage