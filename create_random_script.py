import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def copy_script_to_random_file(source_file, destination_dir="."):
    """Copy the source script to a randomly named file"""
    # Generate a random filename
    random_filename = generate_random_filename()
    destination_path = os.path.join(destination_dir, random_filename)
    
    # Read the source file
    with open(source_file, 'r') as src:
        content = src.read()
    
    # Write to the destination file
    with open(destination_path, 'w') as dest:
        dest.write(content)
    
    print(f"Script copied to: {destination_path}")
    return destination_path

if __name__ == "__main__":
    source_script = "rest_api_script.py"
    random_file_path = copy_script_to_random_file(source_script, ".")
    print(f"Created randomly named file: {random_file_path}")