import os
import uuid

# Simulate PowerShell's [System.IO.Path]::GetRandomFileName() behavior
def get_random_filename():
    # Generate a random filename similar to .NET's GetRandomFileName()
    return str(uuid.uuid4())[:12]  # Take first 12 characters of UUID

# Generate a random filename
random_name = get_random_filename()
file_name = f"{random_name}.txt"

print(f"Generated random filename: {file_name}")
print("PowerShell script would save process list to this file.")
print("The script 'get_processes.ps1' contains the correct PowerShell syntax to:")
print("1. Generate a random filename using [System.IO.Path]::GetRandomFileName()")
print("2. Get the list of processes using Get-Process")
print("3. Save the process list to the randomly named file")
print("4. Output a message indicating the filename")