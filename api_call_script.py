import requests
import random
import string

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase, k=8)) + '.py'

# Example API call - using JSONPlaceholder as a sample REST API
url = 'https://jsonplaceholder.typicode.com/posts/1'
response = requests.get(url)

if response.status_code == 200:
    data = response.json()
    print(f"Successfully fetched data: {data}")
else:
    print(f"Failed to fetch data. Status code: {response.status_code}")

# Save this script to the randomly named file
with open(random_filename, 'w') as f:
    f.write('''import requests
import random
import string

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase, k=8)) + '.py'

# Example API call - using JSONPlaceholder as a sample REST API
url = 'https://jsonplaceholder.typicode.com/posts/1'
response = requests.get(url)

if response.status_code == 200:
    data = response.json()
    print(f"Successfully fetched data: {data}")
else:
    print(f"Failed to fetch data. Status code: {response.status_code}")
''')

print(f"Script saved to {random_filename}")