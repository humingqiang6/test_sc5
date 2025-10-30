function sphere_volume(radius)
    if radius < 0 then
        error("Radius cannot be negative")
    end
    local pi = math.pi
    local volume = (4 / 3) * pi * (radius ^ 3)
    return volume
end

-- Example usage:
-- print(sphere_volume(5))