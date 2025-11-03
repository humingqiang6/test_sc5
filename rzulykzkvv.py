import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Keras model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,))
])

# Display model summary (this will be commented out to avoid initialization issues)
# model.summary()
print("Keras model created with one dense layer")
