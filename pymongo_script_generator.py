import uuid
import os

# Create the PyMongo script content
pymongo_script = '''import pymongo
from datetime import datetime

# Connect to MongoDB (assumes MongoDB is running on localhost:27017)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create/access database
    db = client["sample_database"]
    
    # Create/access collection
    collection = db["sample_collection"]
    
    # Create a sample document to insert
    document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "created_at": datetime.now(),
        "status": "active"
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Verify the insertion by finding the document
    inserted_doc = collection.find_one({"_id": result.inserted_id})
    print(f"Inserted document: {inserted_doc}")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please ensure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")
finally:
    # Close the connection
    if 'client' in locals():
        client.close()
'''

# Generate a random filename
random_filename = f"pymongo_insert_{uuid.uuid4().hex[:8]}.py"

# Write the script to the randomly named file
with open(random_filename, 'w') as file:
    file.write(pymongo_script)

print(f"PyMongo script created successfully: {random_filename}")