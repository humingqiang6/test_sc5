import random
import string
import os

def generate_random_filename(ext=".lua"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def create_lua_grades_file():
    # Define student grades table in Lua format
    lua_content = '''-- Lua table to store student grades
studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
function calculateAverage(grades)
    local sum = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        sum = sum + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

-- Calculate average
average = calculateAverage(studentGrades)

-- Print results
print("Student Grades:")
for i, student in ipairs(studentGrades) do
    print(student.name .. ": " .. student.grade)
end

print("\\nAverage Grade: " .. string.format("%.2f", average))
'''
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the content to the random-named file
    filepath = os.path.join("/workspace", random_filename)
    with open(filepath, 'w') as f:
        f.write(lua_content)
    
    print(f"Created Lua file with student grades: {filepath}")
    return filepath

# Generate the random Lua file
created_file = create_lua_grades_file()