# Julia script for basic array operations

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of array elements: ", sum_result)

# Calculate the mean of the array
mean_result = sum(arr) / length(arr)  # Manual calculation
println("Mean of array elements (manual): ", mean_result)

# Using built-in mean function
using Statistics
mean_builtin = mean(arr)
println("Mean of array elements (using Statistics.mean): ", mean_builtin)

# Additional array operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))

# Create a 2D array example
matrix = [1 2 3; 4 5 6; 7 8 9]
println("\n2D Array (Matrix):")
println(matrix)

# Sum of all elements in 2D array
matrix_sum = sum(matrix)
println("Sum of all elements in matrix: ", matrix_sum)

# Mean of all elements in 2D array
matrix_mean = mean(matrix)
println("Mean of all elements in matrix: ", matrix_mean)

# Element-wise operations
squared_arr = arr .^ 2
println("\nOriginal array squared: ", squared_arr)

# Sum of squares
sum_of_squares = sum(squared_arr)
println("Sum of squares: ", sum_of_squares)