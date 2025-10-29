# Filtered DataFrame saved to this file

import pandas as pd

filtered_data = {'Name': {1: 'Bob', 2: 'Charlie', 3: 'David', 5: 'Frank', 7: 'Henry'}, 'Age': {1: 30, 2: 35, 3: 28, 5: 33, 7: 31}, 'City': {1: 'London', 2: 'Paris', 3: 'Tokyo', 5: 'Berlin', 7: 'Rome'}, 'Salary': {1: 60000, 2: 70000, 3: 55000, 5: 65000, 7: 68000}}

filtered_df = pd.DataFrame(filtered_data)
print('Filtered DataFrame loaded from file:')
print(filtered_df)
