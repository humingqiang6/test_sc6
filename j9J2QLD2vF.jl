# Function to solve a linear equation of the form ax + b = 0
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
