import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(32, activation='relu', input_shape=(20,)),  # One dense layer with 32 units
])

# Display model summary
model.summary()

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Example of how to use the model
# Generate dummy data for testing
x_train = np.random.random((1000, 20))
y_train = np.random.randint(10, size=(1000, 1))

print("Keras model with one dense layer created successfully!")