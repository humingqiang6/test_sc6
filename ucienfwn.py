# Auto-generated Python file with filtered DataFrame
import pandas as pd

# Filtered data:
filtered_data = '''name,age,city,salary
Charlie,35,Chicago,75000
David,40,Houston,90000
Eve,45,Phoenix,100000
'''
# Convert to DataFrame
df_filtered = pd.read_csv(pd.compat.StringIO(filtered_data))
