using Random

# Function to generate a random string
function generate_random_string(length::Int)
    chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    return join([chars[rand(1:end)] for _ in 1:length])
end

# Generate a random filename
random_name = generate_random_string(10)
filename = random_name * ".jl"

# Content for the file - linear equation solver
content = """# Function to solve a linear equation of the form ax + b = 0
function solve_linear(a, b)
    if a == 0
        if b == 0
            return "Infinite solutions (any x satisfies the equation)"
        else
            return "No solution (equation is inconsistent)"
        end
    else
        return -b / a
    end
end

# Example usage:
# result = solve_linear(2, -6)  # Should return 3.0 (solution to 2x - 6 = 0)
# println("Result: ", result)
"""

# Write the content to the file
write(filename, content)
println("Created file: ", filename)