# Matrix creation and transpose example
using Random

# Create a sample matrix
matrix = [1 2 3; 4 5 6; 7 8 9]
println("Original matrix:")
display(matrix)
println()

# Perform transpose operation
transposed_matrix = transpose(matrix)
println("Transposed matrix:")
display(transposed_matrix)
println()

# Generate a random filename
random_name = "matrix_transpose_" * string(rand(UInt32), base=16) * ".jl"

# Write the Julia code to the file
code = """# Matrix creation and transpose example
matrix = [1 2 3; 4 5 6; 7 8 9]
println("Original matrix:")
display(matrix)
println()

transposed_matrix = transpose(matrix)
println("Transposed matrix:")
display(transposed_matrix)
println()
"""

write(random_name, code)

println("Code saved to file: ", random_name)