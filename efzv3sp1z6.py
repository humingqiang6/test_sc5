import numpy as np

def perform_matrix_multiplication():
    """
    Performs matrix multiplication using NumPy
    """
    print("Matrix Multiplication using NumPy")
    
    # Create two random matrices
    matrix_a = np.random.rand(3, 3)
    matrix_b = np.random.rand(3, 3)
    
    print("Matrix A:")
    print(matrix_a)
    print("\nMatrix B:")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("\nResult of A × B:")
    print(result)
    
    return matrix_a, matrix_b, result

if __name__ == "__main__":
    perform_matrix_multiplication()