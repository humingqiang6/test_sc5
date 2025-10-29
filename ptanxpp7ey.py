#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and demonstrates basic API interaction.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def fetch_api_data(url):
    """Fetch data from the provided API URL."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {e}")
        return None

def save_script_to_random_file():
    """Save this script to a randomly named .py file."""
    # Get the content of this script
    script_content = '''#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and demonstrates basic API interaction.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def fetch_api_data(url):
    """Fetch data from the provided API URL."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {e}")
        return None

def main():
    # Example API call to JSONPlaceholder (a fake REST API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print("Fetching data from REST API...")
    data = fetch_api_data(api_url)
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"Saving this script to: {random_filename}")
        
        # Save this script to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script successfully saved to {random_filename}")
    else:
        print("Failed to fetch data from API")

if __name__ == "__main__":
    main()
'''

    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving this script to: {random_filename}")
    
    # Save this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script successfully saved to {random_filename}")

def main():
    # Example API call to JSONPlaceholder (a fake REST API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print("Fetching data from REST API...")
    data = fetch_api_data(api_url)
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"Saving this script to: {random_filename}")
        
        # Get the content of this script
        with open(__file__, 'r') as f:
            script_content = f.read()
        
        # Save this script to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script successfully saved to {random_filename}")
    else:
        print("Failed to fetch data from API")

if __name__ == "__main__":
    main()