# Basic Array Operations in Julia

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array: ", array_mean)

# Additional operations
array_length = length(arr)
println("Length of array: ", array_length)

array_max = maximum(arr)
println("Maximum value: ", array_max)

array_min = minimum(arr)
println("Minimum value: ", array_min)

# Calculate standard deviation
array_std = std(arr)
println("Standard deviation: ", array_std)

# Square each element in the array
squared_arr = arr .^ 2
println("Squared array: ", squared_arr)

# Filter elements greater than 5
filtered_arr = filter(x -> x > 5, arr)
println("Elements greater than 5: ", filtered_arr)