# Method to calculate factorial of a number
def factorial(n)
  # Handle edge cases
  return 1 if n < 0 || n == 0
  return n * factorial(n - 1) if n > 0
end

# Example usage:
# puts factorial(5) # Output: 120
# puts factorial(0) # Output: 1
# puts factorial(3) # Output: 6