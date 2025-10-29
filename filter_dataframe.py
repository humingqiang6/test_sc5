import pandas as pd
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def create_and_filter_dataframe():
    """Create a sample DataFrame and filter it."""
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 27, 32, 29, 31],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
        'Salary': [50000, 60000, 70000, 55000, 52000, 65000, 58000, 62000]
    }
    
    df = pd.DataFrame(data)
    
    # Filter the DataFrame: people older than 28 and salary greater than 55000
    filtered_df = df[(df['Age'] > 28) & (df['Salary'] > 55000)]
    
    return filtered_df

def save_filtered_dataframe():
    """Create filtered DataFrame and save it to a random .py file."""
    filtered_df = create_and_filter_dataframe()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the filtered DataFrame to the random .py file
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame saved to this file\n\n")
        f.write("import pandas as pd\n\n")
        f.write("# Data as a dictionary\n")
        f.write(f"filtered_data = {filtered_df.to_dict('records')}\n\n")
        f.write("# Convert to DataFrame\n")
        f.write("df = pd.DataFrame(filtered_data)\n\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(df)\n")
    
    print(f"Filtered DataFrame saved to: {random_filename}")
    print("Content of the filtered DataFrame:")
    print(filtered_df)
    
    return random_filename

if __name__ == "__main__":
    save_filtered_dataframe()