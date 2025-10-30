#!/usr/bin/env ruby

# Create an array of sample elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Iterating through array using each block:"
array.each do |element|
  puts element
end

puts "\nIterating through array using each_with_index block:"
array.each_with_index do |element, index|
  puts "#{index}: #{element}"
end

puts "\nUsing map block to transform elements:"
capitalized = array.map { |element| element.capitalize }
puts capitalized

puts "\nUsing select block to filter elements:"
long_names = array.select { |element| element.length > 5 }
puts long_names