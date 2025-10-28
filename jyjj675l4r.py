import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    # Connect to MongoDB (assuming default localhost:27017)
    try:
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/access database
        db = client["sample_db"]
        
        # Create/access collection
        collection = db["sample_collection"]
        
        # Document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "timestamp": "2023-01-01T00:00:00Z",
            "random_id": random.randint(1000, 9999)
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Verified document: {inserted_doc}")
        
        # Close connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please make sure MongoDB is running.")
        print("Creating a mock document insertion for demonstration purposes...")
        
        # Mock insertion for demonstration
        mock_id = f"mock_{random.randint(100000, 999999)}"
        print(f"Mock document would be inserted with ID: {mock_id}")
        return mock_id
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    inserted_id = insert_document()
    
    # Generate a random filename and save this script to it
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")