import numpy as np

def matrix_multiplication_demo():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("NumPy Matrix Multiplication Demo")
    print("=" * 35)
    
    # Create two random matrices
    matrix_a = np.array([[1, 2, 3],
                         [4, 5, 6]])
    
    matrix_b = np.array([[7, 8],
                         [9, 10],
                         [11, 12]])
    
    print("Matrix A:")
    print(matrix_a)
    print("\nMatrix B:")
    print(matrix_b)
    
    # Perform matrix multiplication using np.dot() or @ operator
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("\nResult of A × B:")
    print(result)
    
    # Show dimensions
    print(f"\nDimensions: A{matrix_a.shape} × B{matrix_b.shape} = Result{result.shape}")
    
    # Create random matrices of different sizes for another example
    print("\n" + "=" * 35)
    print("Random Matrix Example:")
    
    # Random 3x3 matrix
    rand_matrix_1 = np.random.rand(3, 3)
    # Random 3x2 matrix
    rand_matrix_2 = np.random.rand(3, 2)
    
    rand_result = np.dot(rand_matrix_1, rand_matrix_2)
    
    print("Random 3x3 Matrix:")
    print(rand_matrix_1)
    print("\nRandom 3x2 Matrix:")
    print(rand_matrix_2)
    print("\nResult of multiplication:")
    print(rand_result)

if __name__ == "__main__":
    matrix_multiplication_demo()