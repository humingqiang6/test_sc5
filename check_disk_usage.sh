#!/bin/bash

# Disk usage alert script - checks if any filesystem exceeds 80% usage

THRESHOLD=80

# Get disk usage for all mounted filesystems (excluding tmpfs, devtmpfs)
df -h | grep -vE '^tmpfs|^devtmpfs' | awk 'NR>1 {print $5 " " $6}' | while read usage mountpoint; do
    # Remove the % sign and convert to integer
    percent=$(echo "$usage" | tr -d '%')
    
    if [ "$percent" -gt "$THRESHOLD" ]; then
        echo "ALERT: Disk usage on $mountpoint is ${percent}% (threshold: ${THRESHOLD}%)"
    fi
done