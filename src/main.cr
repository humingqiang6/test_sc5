# This is a simple Crystal program demonstrating basic syntax
# and how to work with the Shard package manager

puts "Hello, Crystal!"

# Example of using a potential dependency (commented out since we don't have one installed yet)
# require "some_dependency"

# Define a simple function
def greet(name : String)
  "Hello, #{name}!"
end

# Use the function
puts greet("World")

# Example data structure usage
data = [1, 2, 3, 4, 5]
doubled = data.map { |x| x * 2 }
puts "Original: #{data}"
puts "Doubled: #{doubled}"

# Hash example
person = {"name" => "Crystal", "age" => 8, "language" => "Crystal"}
puts "Person: #{person}"

# Demonstrating Crystal's type safety
def calculate_area(length : Float64, width : Float64)
  length * width
end

area = calculate_area(5.5, 3.2)
puts "Area: #{area}"

puts "\nTo use this project with Shards:"
puts "1. Run 'shards init' to initialize (already done with shard.yml)"
puts "2. Run 'shards install' to install dependencies"
puts "3. Run 'crystal src/main.cr' to run this file"
puts "4. Or build with 'crystal build src/main.cr' and run './main'"