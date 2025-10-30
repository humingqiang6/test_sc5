#!/usr/bin/env python3
"""
Simulation of the Elixir macro that prints compile-time information
and saves it to a randomly named .ex file.
"""

import os
import random
import string
import datetime

def generate_random_filename():
    """Generate a random filename with .ex extension"""
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=16))
    return f"compile_info_{random_part}.ex"

def simulate_elixir_macro(message, file_location="simulated_file.ex", line_number=1, module_name="SimulatedModule", function_name="simulated_function"):
    """
    Simulates the behavior of the Elixir macro that prints compile-time information
    and saves it to a randomly named .ex file.
    """
    # Generate random filename
    random_name = generate_random_filename()
    
    # Compile-time information to save
    info = {
        'file': file_location,
        'line': line_number,
        'module': module_name,
        'function': function_name,
        'message': message,
        'timestamp': datetime.datetime.utcnow()
    }
    
    # Convert info to string for saving (in Elixir format)
    info_string = f'''# Compile-time Information
File: "{info['file']}"
Line: {info['line']}
Module: {info['module']}
Function: {info['function']}
Message: {info['message']}
Timestamp: ~U"{info['timestamp'].strftime('%Y-%m-%d %H:%M:%S')}.000000Z"
'''
    
    # Save to randomly named file
    with open(random_name, 'w') as f:
        f.write(info_string)
    
    # Print the information (simulating compile-time output)
    print(f"Compile-time info saved to: {random_name}")
    print(info_string)
    
    return random_name

# Example usage
if __name__ == "__main__":
    print("Simulating Elixir macro behavior:")
    print("="*50)
    
    # Simulate the macro being used in different contexts
    simulate_elixir_macro(
        "This is a test message from main execution",
        file_location="simulated_main.ex",
        line_number=42,
        module_name="SimulatedMain",
        function_name="main_func"
    )
    
    print("\n" + "="*50)
    simulate_elixir_macro(
        "This is another test message",
        file_location="another_file.ex",
        line_number=28,
        module_name="AnotherModule",
        function_name="test_func"
    )
    
    print("\nGenerated files in directory:")
    for file in os.listdir('.'):
        if file.startswith('compile_info_') and file.endswith('.ex'):
            print(f"  - {file}")