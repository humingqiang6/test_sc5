import tensorflow as tf
import numpy as np

# Generate sample data for linear regression
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Define the model using the Functional API which is more stable
inputs = tf.keras.Input(shape=(1,))
outputs = tf.keras.layers.Dense(1)(inputs)
model = tf.keras.Model(inputs=inputs, outputs=outputs)

# Compile the model
model.compile(optimizer='sgd',  # Using simpler optimizer
              loss='mean_squared_error',
              metrics=['mae'])

# Print model summary
print("Model Summary:")
model.summary()

# Train the model for fewer epochs to complete quickly
print("\nTraining the model...")
history = model.fit(X, y, epochs=10, verbose=1)

# Get the learned parameters
weights, bias = model.layers[1].get_weights()  # Dense layer is at index 1
print(f"\nLearned weight: {weights[0][0]:.3f}")
print(f"Learned bias: {bias[0]:.3f}")

# Make predictions
predictions = model.predict(X[:5])  # Only predict on first 5 samples
print(f"\nFirst 5 predictions: {predictions.flatten()}")
print(f"Actual values: {y[:5].flatten()}")

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"\nFinal loss: {loss:.4f}")
print(f"Mean Absolute Error: {mae:.4f}")

print("\nLinear regression model created and trained successfully!")