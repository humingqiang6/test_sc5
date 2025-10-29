import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Define a function to create a simple model with one dense layer
def create_model():
    model = keras.Sequential([
        layers.Input(shape=(5,)),  # Specify input shape using Input layer
        layers.Dense(10, activation='relu')  # 10 neurons in dense layer
    ])
    return model

# Model definition is ready
print("Keras model with one dense layer defined successfully!")
print("To use the model, call create_model() function.")