import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 22, 33],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 65000]
}

df = pd.DataFrame(data)

# Filter the DataFrame: people older than 27
filtered_df = df[df['Age'] > 27]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 27):")
print(filtered_df)

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Save the filtered DataFrame to the randomly named .py file
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this file\n\n")
    f.write("import pandas as pd\n\n")
    f.write("filtered_data = ")
    f.write(filtered_df.to_string())
    f.write("\n\n# End of file\n")

print(f"\nFiltered DataFrame has been saved to {random_filename}")