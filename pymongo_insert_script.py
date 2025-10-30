import random
import string
from pymongo import MongoClient

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create or connect to a database
        db = client['sample_database']
        
        # Create or connect to a collection
        collection = db['sample_collection']
        
        # Sample document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York",
            "timestamp": "2023-01-01T00:00:00Z"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def create_random_py_file():
    """Create a Python file with PyMongo insert functionality"""
    random_filename = generate_random_filename()
    
    script_content = '''import random
import string
from pymongo import MongoClient

def insert_sample_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create or connect to a database
        db = client['sample_database']
        
        # Create or connect to a collection
        collection = db['sample_collection']
        
        # Sample document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York",
            "timestamp": "2023-01-01T00:00:00Z",
            "random_id": f"doc_{''.join(random.choices(string.ascii_letters + string.digits, k=8))}"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    inserted_id = insert_sample_document()
    if inserted_id:
        print("Successfully inserted document into MongoDB")
    else:
        print("Failed to insert document")
'''
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Created random Python file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Insert a document using the main functionality
    inserted_id = insert_document()
    
    # Create the random Python file
    random_file = create_random_py_file()
    
    if inserted_id:
        print("Successfully inserted document into MongoDB")
    else:
        print("Failed to insert document")
    
    print(f"Random Python file with PyMongo insert functionality created: {random_file}")