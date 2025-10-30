# Ruby script to iterate through an array using blocks

# Define an array
my_array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts 'Using each block to iterate through the array:'
my_array.each do |element|
  puts element
end

puts "\nUsing each_with_index block:"
my_array.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end

puts "\nUsing a block with map to transform elements:"
uppercase_array = my_array.map { |element| element.upcase }
puts 'Uppercase elements:'
uppercase_array.each { |element| puts element }