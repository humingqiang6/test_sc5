import requests
import json
import random
import string

def call_rest_api(url="https://jsonplaceholder.typicode.com/posts/1"):
    """
    Calls a REST API and returns the response
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

def save_to_random_file(content, extension=".py"):
    """
    Saves content to a randomly named file with the given extension
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"{random_name}{extension}"
    
    with open(filename, 'w') as f:
        f.write(content)
    
    print(f"Content saved to {filename}")
    return filename

if __name__ == "__main__":
    # Call the API
    api_data = call_rest_api()
    
    if api_data:
        print("API Response:")
        print(json.dumps(api_data, indent=2))
        
        # Create a new Python script with the API data
        script_content = f'''# Auto-generated script with API data
import json

api_response = {repr(api_data)}

def display_api_data():
    print("API Response Data:")
    print(json.dumps(api_response, indent=2))

if __name__ == "__main__":
    display_api_data()
'''
        
        # Save to a randomly named Python file
        random_filename = save_to_random_file(script_content, ".py")
        print(f"New Python script created: {random_filename}")
    else:
        print("Failed to retrieve API data")