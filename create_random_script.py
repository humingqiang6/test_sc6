import pandas as pd
import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n")

# Filter the DataFrame (for example, people older than 29)
filtered_df = df[df['Age'] > 29]

print("Filtered DataFrame (Age > 29):")
print(filtered_df)

# Generate a random filename
random_filename = generate_random_filename()
print(f"\nSaving script to randomly named file: {random_filename}")

# Create the content for the new file
script_content = f'''import pandas as pd

# This script was randomly generated

# Create a sample DataFrame
data = {{
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
}}

df = pd.DataFrame(data)

# Filter the DataFrame (for example, people older than 29)
filtered_df = df[df['Age'] > 29]

print("Filtered DataFrame (Age > 29):")
print(filtered_df)

# Save the filtered DataFrame to a CSV file
filtered_df.to_csv('filtered_data.csv', index=False)
print("Filtered data saved to \\'filtered_data.csv\\'")
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as file:
    file.write(script_content)

print(f"Script successfully saved to {random_filename}")