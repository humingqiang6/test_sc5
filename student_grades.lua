-- Lua table to store student grades
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- Function to calculate average grade
function calculate_average(grades)
    local sum = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        sum = sum + grade
        count = count + 1
    end
    
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

-- Calculate the average grade
local average_grade = calculate_average(student_grades)

-- Print the grades and average
print("Student Grades:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average_grade))

-- Create a new table with grades and average for saving
local result_data = {
    grades = student_grades,
    average = average_grade
}

-- Save to a file with a random name
local random_name = "student_data_" .. math.random(10000, 99999) .. ".lua"
local file = io.open(random_name, "w")

if file then
    file:write("-- Student grades data\n")
    file:write("local data = {\n")
    
    file:write("  grades = {\n")
    for name, grade in pairs(student_grades) do
        file:write("    [\"" .. name .. "\"] = " .. grade .. ",\n")
    end
    file:write("  },\n")
    
    file:write("  average = " .. string.format("%.2f", average_grade) .. "\n")
    file:write("}\n\nreturn data\n")
    
    file:close()
    print("\nData saved to: " .. random_name)
else
    print("Error: Could not create file " .. random_name)
end