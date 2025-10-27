import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate random data for linear regression
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)  # y = 2x + 1 + noise

# Create the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error', metrics=['mae'])

# Train the model
print('Training the model...')
model.fit(X, y, epochs=100, verbose=0)

# Print model summary
print('Model Summary:')
model.summary()

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f'Learned weight: {weights[0][0]:.4f}')
print(f'Learned bias: {bias[0]:.4f}')

# Make predictions
predictions = model.predict(X[:5])
print('First 5 predictions:', predictions.flatten())
print('Actual values:', y[:5].flatten())

print('Linear regression model built successfully!')
