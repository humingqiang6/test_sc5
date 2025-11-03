import tensorflow as tf
import numpy as np

print(f"TensorFlow version: {tf.__version__}")

# Generate sample data for linear regression
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

print(f"X shape: {X.shape}, y shape: {y.shape}")

# Create a simple model with proper input layer
model = tf.keras.Sequential([
    tf.keras.layers.Input(shape=(1,)),
    tf.keras.layers.Dense(1, activation='linear')
])

# Use a simpler optimizer
optimizer = tf.keras.optimizers.SGD(learning_rate=0.01)
model.compile(
    optimizer=optimizer,
    loss='mean_squared_error',
    metrics=['mae']
)

print("Model compiled successfully")

# Print model summary
model.summary()

# Train for just a few epochs to test
print("\nStarting training...")
history = model.fit(X, y, epochs=5, verbose=1, batch_size=32)

# Get the learned parameters
dense_layer = model.layers[0]
weights = dense_layer.get_weights()
w, b = weights[0][0][0], weights[1][0]

print(f"\nLearned parameters:")
print(f"Weight: {w:.3f}")
print(f"Bias: {b:.3f}")
print(f"Expected: Weight=2.0, Bias=1.0")

# Test predictions
test_predictions = model.predict(X[:5])
print(f"\nFirst 5 predictions: {test_predictions.flatten()}")
print(f"Actual values: {y[:5].flatten()}")

print("\nLinear regression model completed successfully!")