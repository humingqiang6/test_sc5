# Load CSV file and print summary statistics
# Read the CSV file (replace 'data.csv' with your actual file path)
data <- read.csv("data.csv")

# Print summary statistics
print(summary(data))

# Optionally, you can also print the structure of the data
print(str(data))

# And the first few rows
print(head(data))