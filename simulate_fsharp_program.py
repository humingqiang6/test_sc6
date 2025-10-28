import random
import string

def process_numbers(numbers):
    """Process a list of numbers to extract even/odd numbers, sum, max, and min."""
    even_numbers = [x for x in numbers if x % 2 == 0]
    odd_numbers = [x for x in numbers if x % 2 != 0]
    total_sum = sum(numbers)
    max_val = max(numbers)
    min_val = min(numbers)
    
    return even_numbers, odd_numbers, total_sum, max_val, min_val

def generate_random_filename(extension):
    """Generate a random filename with the given extension."""
    chars = string.ascii_letters + string.digits
    random_filename = ''.join(random.choice(chars) for _ in range(10))
    return f"{random_filename}{extension}"

# Sample list of numbers to process
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30]

# Process the numbers
even_nums, odd_nums, total_sum, max_val, min_val = process_numbers(numbers)

# Format the results
results = f"""Original numbers: {numbers}
Even numbers: {even_nums}
Odd numbers: {odd_nums}
Sum: {total_sum}
Max: {max_val}
Min: {min_val}"""

# Generate a random filename and save the results
filename = generate_random_filename(".txt")
with open(filename, 'w') as f:
    f.write(results)

print("Processing complete!")
print(f"Original numbers: {numbers}")
print(f"Even numbers: {even_nums}")
print(f"Odd numbers: {odd_nums}")
print(f"Sum: {total_sum}")
print(f"Max: {max_val}")
print(f"Min: {min_val}")
print(f"Results saved to: {filename}")