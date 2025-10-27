#!/usr/bin/env python3
"""
NumPy script that performs matrix multiplication
"""

import numpy as np

def main():
    # Create two random matrices
    print("Creating two random matrices...")
    matrix_a = np.random.rand(3, 4)  # 3x4 matrix
    matrix_b = np.random.rand(4, 2)  # 4x2 matrix
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    print("\nPerforming matrix multiplication (A * B)...")
    result = np.dot(matrix_a, matrix_b)
    
    print("Result of matrix multiplication (3x2):")
    print(result)
    
    # Verify dimensions
    print(f"\nDimensions: A{matrix_a.shape} * B{matrix_b.shape} = Result{result.shape}")
    
    # Additional example with specific values
    print("\n" + "="*50)
    print("Additional example with predefined matrices:")
    
    # Define specific matrices
    mat1 = np.array([[1, 2, 3],
                     [4, 5, 6]])
    
    mat2 = np.array([[7, 8],
                     [9, 10],
                     [11, 12]])
    
    print("Matrix 1:")
    print(mat1)
    print("\nMatrix 2:")
    print(mat2)
    
    result2 = np.dot(mat1, mat2)
    print("\nResult of matrix multiplication:")
    print(result2)

if __name__ == "__main__":
    main()