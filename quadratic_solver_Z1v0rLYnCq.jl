# Function to solve quadratic equations in Julia
# Solves equations of the form ax^2 + bx + c = 0

function solve_quadratic(a, b, c)
    """
    Solves a quadratic equation of the form ax^2 + bx + c = 0
    Returns a tuple of the two solutions (x1, x2)
    """
    
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    # Check if the discriminant is negative (complex solutions)
    if discriminant < 0
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        return (x1, x2)
    elseif discriminant == 0
        # One repeated solution
        x = -b / (2*a)
        return (x, x)
    else
        # Two distinct real solutions
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    end
end

# Example usage:
println("Example: Solve x^2 - 5x + 6 = 0")
a, b, c = 1, -5, 6
solutions = solve_quadratic(a, b, c)
println("Solutions: x1 = $(solutions[1]), x2 = $(solutions[2])")

println("\nExample: Solve x^2 + 2x + 5 = 0 (complex solutions)")
a, b, c = 1, 2, 5
solutions = solve_quadratic(a, b, c)
println("Solutions: x1 = $(solutions[1]), x2 = $(solutions[2])")

println("\nExample: Solve x^2 - 2x + 1 = 0 (repeated solution)")
a, b, c = 1, -2, 1
solutions = solve_quadratic(a, b, c)
println("Solutions: x1 = $(solutions[1]), x2 = $(solutions[2])")