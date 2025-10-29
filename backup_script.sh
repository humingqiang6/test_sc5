#!/bin/bash

# Function to create a timestamped backup
backup_directory() {
    local source_dir="$1"
    local dest_base="$2"
    
    # Check if source directory is provided
    if [ -z "$source_dir" ]; then
        echo "Usage: $0 <source_directory> [destination_base_directory]"
        echo "Example: $0 /path/to/source /path/to/backups"
        exit 1
    fi
    
    # Set default destination if not provided
    if [ -z "$dest_base" ]; then
        dest_base="./backups"
    fi
    
    # Validate source directory exists
    if [ ! -d "$source_dir" ]; then
        echo "Error: Source directory '$source_dir' does not exist."
        exit 1
    fi
    
    # Create destination directory if it doesn't exist
    mkdir -p "$dest_base"
    
    # Generate timestamp
    timestamp=$(date +"%Y%m%d_%H%M%S")
    
    # Create destination folder with timestamp
    dest_dir="${dest_base}/backup_${timestamp}"
    
    # Perform the backup using rsync for efficiency
    echo "Starting backup from '$source_dir' to '$dest_dir'..."
    rsync -av --progress "$source_dir/" "$dest_dir/"
    
    if [ $? -eq 0 ]; then
        echo "Backup completed successfully!"
        echo "Backup location: $dest_dir"
    else
        echo "Backup failed!"
        exit 1
    fi
}

# Call the function with provided arguments
backup_directory "$1" "$2"