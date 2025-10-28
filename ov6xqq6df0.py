import pymongo
import random
import string

def insert_sample_document():
    # Connect to MongoDB
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Use a different database and collection for this example
    db = client["test_database"]
    collection = db["users"]
    
    # Generate a random document
    sample_doc = {
        "username": "user_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=6)),
        "full_name": "Test User",
        "registration_date": "2023-10-28",
        "status": "active",
        "verification_code": ''.join(random.choices(string.ascii_uppercase + string.digits, k=8))
    }
    
    # Insert the document
    insert_result = collection.insert_one(sample_doc)
    
    print(f"Successfully inserted document with ID: {insert_result.inserted_id}")
    
    # Retrieve and display the inserted document
    retrieved_doc = collection.find_one({"_id": insert_result.inserted_id})
    print("Document details:")
    for key, value in retrieved_doc.items():
        print(f"  {key}: {value}")
    
    # Close the connection
    client.close()

if __name__ == "__main__":
    insert_sample_document()