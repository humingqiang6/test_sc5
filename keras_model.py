import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import random
import string

# Generate a random filename
def generate_random_filename():
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# Generate a random filename
random_filename = generate_random_filename()

# Write the model code to the randomly named file
model_code = '''import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Keras model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,))
])

# Display model summary (this will be commented out to avoid initialization issues)
# model.summary()
print("Keras model created with one dense layer")
'''

with open(random_filename, 'w') as f:
    f.write(model_code)

print(f"Keras model saved to: {random_filename}")