#!/bin/bash

# Script to create a backup of a file with a random name
create_backup() {
    local source_file="$1"
    
    if [ ! -f "$source_file" ]; then
        echo "Error: File '$source_file' does not exist."
        return 1
    fi
    
    # Generate a random filename for the backup
    local random_name=$(mktemp --dry-run)
    local backup_file="${random_name##*/}.bak"
    
    # Copy the original file to the backup file
    cp "$source_file" "$backup_file"
    
    echo "Backup created: $backup_file"
}

# Call the function with the provided argument
if [ $# -eq 0 ]; then
    echo "Usage: $0 <file_to_backup>"
    exit 1
else
    create_backup "$1"
fi