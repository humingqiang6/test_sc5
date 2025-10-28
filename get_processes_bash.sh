#!/bin/bash

# Bash script to get list of processes and save to a file with random name

# Generate a random filename
randomName=$(mktemp --suffix=.txt)
fileName=$(basename $randomName)

# Get the list of processes and save to the file with random name
ps aux > "$randomName"

echo "Process list saved to $fileName"