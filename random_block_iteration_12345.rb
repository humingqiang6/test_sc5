#!/usr/bin/env ruby

# Demonstrating Ruby blocks for array iteration
fruits = ['orange', 'pear', 'grape', 'kiwi', 'peach']

puts "Using each block to print elements:"
fruits.each { |fruit| puts fruit }

puts "\nUsing each block with explicit do-end syntax:"
fruits.each do |fruit|
  puts "Fruit: #{fruit}"
end

puts "\nUsing collect/map to transform elements:"
uppercase_fruits = fruits.collect { |fruit| fruit.upcase }
puts uppercase_fruits

puts "\nUsing select to filter elements:"
long_name_fruits = fruits.select { |fruit| fruit.length > 4 }
puts long_name_fruits

puts "\nUsing reject to exclude elements:"
short_name_fruits = fruits.reject { |fruit| fruit.length > 4 }
puts short_name_fruits