#!/usr/bin/env python3
"""
PyMongo script to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

def generate_random_document():
    """Generate a random document to insert"""
    doc = {
        "name": "Test User",
        "email": f"user_{''.join(random.choices(string.ascii_lowercase + string.digits, k=8))}@example.com",
        "age": random.randint(18, 80),
        "created_at": "2023-01-01T00:00:00Z",
        "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=12))
    }
    return doc

def insert_document():
    """Connect to MongoDB and insert a document"""
    # Connect to MongoDB (assuming default localhost:27017)
    try:
        client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=2000)
        
        # Test connection
        client.admin.command('ping')
        print("Connected to MongoDB successfully!")
        
        # Access database and collection
        db = client['test_database']
        collection = db['test_collection']
        
        # Generate and insert document
        document = generate_random_document()
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Inserted document: {document}")
        
        # Close connection
        client.close()
        print("Connection closed.")
        
    except Exception as e:
        print(f"Error occurred: {e}")

if __name__ == "__main__":
    insert_document()