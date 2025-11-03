import random
import string
import os

# Generate a random filename
def generate_random_filename():
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"db_config_{random_string}.ini"

# INI configuration content for database settings
ini_content = """[database]
host = localhost
port = 5432
username = dbuser
password = secret
database_name = myapp_db
ssl_mode = require
connection_timeout = 30
max_connections = 20
"""

# Generate random filename
filename = generate_random_filename()

# Write the INI content to the file
with open(filename, 'w') as file:
    file.write(ini_content)

print(f"INI configuration saved to: {filename}")