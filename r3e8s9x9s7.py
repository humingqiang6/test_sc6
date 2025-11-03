from fastapi import FastAPI
import uuid
import random
import string

app = FastAPI()

@app.post("/data")
async def receive_post_data(data: dict):
    """
    A POST endpoint that receives data and returns a success message
    with the original data and a randomly generated ID.
    """
    # Generate a random filename for this request
    random_id = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"request_{random_id}.json"
    
    # Here you could save the data to the randomly named file if needed
    # For now, we'll just return a response with the random ID
    return {
        "message": "Data received successfully",
        "received_data": data,
        "request_id": random_id,
        "filename": filename
    }

# This would be used to run the application with uvicorn
# uvicorn fastapi_endpoint:app --reload