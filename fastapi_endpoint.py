from fastapi import FastAPI
import random
import string

app = FastAPI()

@app.post("/data")
async def create_item(data: dict):
    """
    A POST endpoint that accepts JSON data
    """
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.py'
    
    # Save the received data to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(f"# This file was randomly generated\n")
        f.write(f"# Data received: {data}\n")
        f.write("# FastAPI POST endpoint processed this data\n")
    
    return {
        "message": f"Data received and saved to {random_filename}",
        "received_data": data,
        "saved_file": random_filename
    }

# To run: uvicorn fastapi_endpoint:app --reload