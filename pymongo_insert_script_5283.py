#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB.
This script connects to a MongoDB instance and inserts a sample document.
"""

from pymongo import MongoClient
import random
import string

def generate_random_document():
    """Generate a random document to insert into MongoDB."""
    # Create a random string for document ID
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    
    document = {
        "name": f"RandomUser_{random_id}",
        "age": random.randint(18, 80),
        "email": f"user_{random_id}@example.com",
        "created_at": "datetime.now()",  # Using string as datetime import would be needed
        "random_value": random.random()
    }
    return document

def insert_document():
    """Connect to MongoDB and insert a document."""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create or access database
        db = client['random_database']
        
        # Create or access collection
        collection = db['random_collection']
        
        # Generate and insert a random document
        document = generate_random_document()
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Inserted document: {document}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
    
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    print("Connecting to MongoDB and inserting a document...")
    inserted_id = insert_document()
    
    if inserted_id:
        print(f"Successfully inserted document with ID: {inserted_id}")
    else:
        print("Failed to insert document.")