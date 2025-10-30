import os
import random
import string
import shutil

def generate_random_filename(extension=".vba"):
    """Generate a random filename with the specified extension."""
    # Create a random name with 10 random characters
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_name + extension

def copy_vba_file_with_random_name(source_file, destination_dir="."):
    """Copy the VBA file with a random name to the destination directory."""
    # Generate a random filename
    random_filename = generate_random_filename(".vba")
    destination_path = os.path.join(destination_dir, random_filename)
    
    # Copy the source file to the destination with the random name
    shutil.copy2(source_file, destination_path)
    
    print(f"VBA file copied to: {destination_path}")
    return destination_path

if __name__ == "__main__":
    # Source file path
    source_vba_file = "format_excel_macro.vba"
    
    # Check if the source file exists
    if not os.path.exists(source_vba_file):
        print(f"Error: Source file '{source_vba_file}' does not exist.")
    else:
        # Create a copy with a random name
        random_vba_file_path = copy_vba_file_with_random_name(source_vba_file)
        print(f"Successfully created randomly named VBA file: {random_vba_file_path}")