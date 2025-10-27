import thriftpy2
from thriftpy2.thrift import TType, TPayload
import random
import string

# Define the Product struct as a string
thrift_content = '''struct Product {
    1: i32 id,
    2: string name,
    3: string description,
    4: double price,
    5: i32 quantity,
    6: string category,
    7: bool isActive
}
'''

# Generate a random filename
def generate_random_filename():
    letters = string.ascii_lowercase
    random_part = ''.join(random.choice(letters) for _ in range(10))
    return f"{random_part}.thrift"

# Write the thrift content to a randomly named file
filename = generate_random_filename()
with open(filename, 'w') as f:
    f.write(thrift_content)

print(f"Generated Product struct in {filename}")