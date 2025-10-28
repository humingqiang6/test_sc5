import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)  # y = 2x + 1 + noise
    return X, y

# Generate the dataset
X_train, y_train = generate_data(100)
X_test, y_test = generate_data(20)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Print model summary
print("Model Summary:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(X_train, y_train, 
                    epochs=50, 
                    validation_split=0.2, 
                    verbose=0)

# Evaluate the model
print("\nEvaluating the model...")
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {test_loss:.4f}")
print(f"Test MAE: {test_mae:.4f}")

# Make predictions
print("\nMaking predictions...")
predictions = model.predict(X_test[:5])
print("First 5 predictions vs actual values:")
for i in range(5):
    print(f"Predicted: {predictions[i][0]:.4f}, Actual: {y_test[i][0]:.4f}")

# Save the model
model.save('linear_regression_trained_model.h5')
print("\nModel saved as 'linear_regression_trained_model.h5'")