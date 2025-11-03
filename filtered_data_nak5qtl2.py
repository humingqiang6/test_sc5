# Filtered DataFrame saved to this file

import pandas as pd

# Filtered DataFrame:
filtered_data = {'Name': {1: 'Bob', 2: 'Charlie', 5: 'Frank', 7: 'Henry'}, 'Age': {1: 30, 2: 35, 5: 32, 7: 31}, 'City': {1: 'Los Angeles', 2: 'Chicago', 5: 'Philadelphia', 7: 'San Diego'}, 'Salary': {1: 60000, 2: 70000, 5: 65000, 7: 67000}}

# Convert to DataFrame
df_filtered = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(df_filtered)
