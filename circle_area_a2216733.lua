function calculate_circle_area(radius)
    if radius < 0 then
        error("Radius cannot be negative")
    end
    local pi = math.pi
    return pi * radius * radius
end

-- Example usage:
-- print(calculate_circle_area(5))
