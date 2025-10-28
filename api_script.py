#!/usr/bin/env python3
"""
Python script to call a REST API using the Requests library
"""

import requests
import json
import random
import string

def call_rest_api(url):
    """
    Call a REST API and return the response
    """
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Return the JSON response
        return response.json()
    
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Calling API: {api_url}")
    
    # Call the API
    data = call_rest_api(api_url)
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"\nSaving script to randomly named file: {random_filename}")
        
        # Read this script's content
        with open(__file__, 'r') as source_file:
            script_content = source_file.read()
        
        # Write the content to the new file with random name
        with open(random_filename, 'w') as output_file:
            output_file.write(script_content)
        
        print(f"Script successfully saved as {random_filename}")

if __name__ == "__main__":
    main()