import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'age': [25, 30, 35, 40, 45],
    'city': ['New York', 'Los Angeles', 'Chicago', 'Houston', 'Phoenix'],
    'salary': [50000, 60000, 75000, 90000, 100000]
}

df = pd.DataFrame(data)

# Filter the DataFrame: age > 30 and salary > 60000
filtered_df = df[(df['age'] > 30) & (df['salary'] > 60000)]

# Generate a random filename
def generate_random_filename():
    random_suffix = ''.join(random.choices(string.ascii_lowercase, k=8))
    return f"{random_suffix}.py"

random_filename = generate_random_filename()
print(f"Saving filtered DataFrame to: {random_filename}")

# Save the filtered DataFrame to the random .py file
with open(random_filename, 'w') as f:
    f.write("# Auto-generated Python file with filtered DataFrame\n")
    f.write("import pandas as pd\n\n")
    f.write("# Filtered data:\n")
    f.write(f"filtered_data = '''{filtered_df.to_csv(index=False)}'''\n")
    f.write("# Convert to DataFrame\n")
    f.write("df_filtered = pd.read_csv(pd.compat.StringIO(filtered_data))\n")

print(f"Successfully saved to {random_filename}")
