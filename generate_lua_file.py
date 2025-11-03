import random
import os

# Create student grades table
student_grades = {
    "Alice": 85,
    "Bob": 92,
    "Charlie": 78,
    "Diana": 96,
    "Eve": 88
}

# Calculate average grade
def calculate_average(grades):
    if len(grades) > 0:
        return sum(grades.values()) / len(grades)
    else:
        return 0

average_grade = calculate_average(student_grades)

# Print the grades and average
print("Student Grades:")
for name, grade in student_grades.items():
    print(f"{name}: {grade}")

print(f"\nAverage Grade: {average_grade:.2f}")

# Generate random filename
random_name = f"student_data_{random.randint(10000, 99999)}.lua"

# Write the Lua file with student data
with open(random_name, 'w') as file:
    file.write("-- Student grades data\n")
    file.write("local data = {\n")
    
    file.write("  grades = {\n")
    for name, grade in student_grades.items():
        file.write(f'    ["{name}"] = {grade},\n')
    file.write("  },\n")
    
    file.write(f"  average = {average_grade:.2f}\n")
    file.write("}\n\nreturn data\n")

print(f"\nData saved to: {random_name}")