import numpy as np

def matrix_multiplication():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("Matrix Multiplication using NumPy")
    print("=" * 35)
    
    # Create two random matrices
    matrix_a = np.random.randint(1, 10, size=(3, 3))
    matrix_b = np.random.randint(1, 10, size=(3, 3))
    
    print("Matrix A:")
    print(matrix_a)
    print("\nMatrix B:")
    print(matrix_b)
    
    # Perform matrix multiplication using @ operator (recommended)
    result = matrix_a @ matrix_b
    
    print("\nResult of A @ B:")
    print(result)
    
    # Also demonstrate using np.dot()
    result_dot = np.dot(matrix_a, matrix_b)
    
    print("\nResult using np.dot():")
    print(result_dot)
    
    # Verify both methods give the same result
    print(f"\nBoth methods give same result: {np.array_equal(result, result_dot)}")
    
    # Demonstrate with different sized matrices (valid for multiplication)
    print("\n" + "=" * 35)
    print("Multiplying different sized matrices (2x3 and 3x4):")
    
    matrix_c = np.random.randint(1, 5, size=(2, 3))
    matrix_d = np.random.randint(1, 5, size=(3, 4))
    
    print("Matrix C (2x3):")
    print(matrix_c)
    print("\nMatrix D (3x4):")
    print(matrix_d)
    
    result_cd = matrix_c @ matrix_d
    print("\nResult of C @ D (2x4):")
    print(result_cd)

if __name__ == "__main__":
    matrix_multiplication()