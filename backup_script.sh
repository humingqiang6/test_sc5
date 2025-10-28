#!/bin/bash

# Function to create a backup of a file with a random name
backup_file() {
    local source_file="$1"
    
    # Check if source file is provided
    if [ -z "$source_file" ]; then
        echo "Usage: $0 <source_file>"
        exit 1
    fi
    
    # Check if source file exists
    if [ ! -f "$source_file" ]; then
        echo "Error: Source file '$source_file' does not exist."
        exit 1
    fi
    
    # Generate a random filename for the backup
    local random_name=$(mktemp --dry-run --suffix=.bak)
    local backup_name=$(basename "$random_name")
    
    # Copy the source file to the backup file
    cp "$source_file" "$backup_name"
    
    echo "Backup created: $backup_name"
}

# Call the function with the provided argument
backup_file "$1"