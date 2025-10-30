import random
import string
import os

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"random_vba_code_{random_string}.vba"

def main():
    # Read the VBA code from our .bas file
    with open('/workspace/vba_loop_code.bas', 'r') as f:
        vba_code = f.read()
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    random_filepath = f'/workspace/{random_filename}'
    
    # Write the VBA code to the randomly named .vba file
    with open(random_filepath, 'w') as f:
        f.write(vba_code)
    
    print(f"VBA code saved to randomly named file: {random_filepath}")

if __name__ == "__main__":
    main()