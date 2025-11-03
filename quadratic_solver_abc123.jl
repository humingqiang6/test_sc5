"""
Function to solve quadratic equations of the form ax² + bx + c = 0
Returns the solutions as a tuple of real or complex numbers
"""
function solve_quadratic(a::Number, b::Number, c::Number)
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    # Calculate the two solutions using the quadratic formula
    sqrt_discriminant = sqrt(complex(discriminant))  # Using complex to handle negative discriminants
    x1 = (-b + sqrt_discriminant) / (2*a)
    x2 = (-b - sqrt_discriminant) / (2*a)
    
    return x1, x2
end

# Example usage:
println("Example: solving x² - 5x + 6 = 0")
a, b, c = 1, -5, 6
solutions = solve_quadratic(a, b, c)
println("Solutions: x₁ = $(solutions[1]), x₂ = $(solutions[2])")

println("\nExample: solving x² + 2x + 5 = 0 (complex solutions)")
a, b, c = 1, 2, 5
solutions = solve_quadratic(a, b, c)
println("Solutions: x₁ = $(solutions[1]), x₂ = $(solutions[2])")