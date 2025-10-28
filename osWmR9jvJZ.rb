# Ruby script to demonstrate using blocks to iterate through an array and print elements

# Define an array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# Method 1: Using .each block to iterate and print elements
puts "Using .each block:"
array.each do |element|
  puts element
end

puts "\nUsing .each with a single line block:"
array.each { |element| puts element }

# Method 2: Using .each_with_index to get both index and element
puts "\nUsing .each_with_index block:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end

# Method 3: Using .map to transform and print (though map is typically used for transformation)
puts "\nUsing .map block to print and return transformed array:"
doubled_numbers = array.select { |e| e.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numbers: #{doubled_numbers}"

# Method 4: Using .select to filter and print
puts "\nUsing .select block to filter and print strings:"
strings = array.select { |element| element.is_a?(String) }
puts "Strings in array: #{strings}"