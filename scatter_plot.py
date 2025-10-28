# Python script to create a scatter plot and save it with a random filename

import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate sample data
np.random.seed(123)  # For reproducible results
n = 100
x = np.random.normal(loc=50, scale=15, size=n)
y = 2*x + np.random.normal(loc=0, scale=10, size=n)  # Linear relationship with noise

# Create a random filename
random_name = "scatter_plot_" + str(random.randint(1000, 9999)) + ".png"

# Create the scatter plot
plt.figure(figsize=(8, 6))
plt.scatter(x, y, color='blue', alpha=0.6)
plt.title('Scatter Plot')
plt.xlabel('X Variable')
plt.ylabel('Y Variable')
plt.grid(True, alpha=0.3)

# Save the plot with the random filename
plt.savefig(random_name, dpi=300, bbox_inches='tight')
plt.close()

print(f"Scatter plot saved as: {random_name}")