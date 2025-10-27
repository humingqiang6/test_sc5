import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_script_to_random_file():
    """Save the API call script to a randomly named .py file"""
    
    # The API call script content
    api_script_content = '''import requests
import json

def call_rest_api():
    """
    Function to call a REST API and return the response
    """
    # Example API - JSONPlaceholder (a fake online REST API)
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        
        # Print the response
        print("Status Code:", response.status_code)
        print("Response JSON:", json.dumps(response.json(), indent=2))
        
        return response.json()
    
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(api_script_content)
    
    print(f"API script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    save_script_to_random_file()