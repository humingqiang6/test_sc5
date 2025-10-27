import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)  # y = 2x + 1 + noise
    return X, y

# Build the linear regression model
def build_linear_regression_model():
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])
    
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    return model

# Generate training data
X_train, y_train = generate_data(1000)
X_test, y_test = generate_data(200)

# Build the model
model = build_linear_regression_model()

# Print model summary
print("Model Summary:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(
    X_train, y_train,
    epochs=50,
    batch_size=32,
    validation_split=0.2,
    verbose=1
)

# Evaluate the model
print("\nEvaluating the model...")
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {test_loss}")
print(f"Test MAE: {test_mae}")

# Make predictions
print("\nMaking predictions...")
predictions = model.predict(X_test[:5])
print("First 5 predictions:", predictions.flatten())
print("Actual values:", y_test[:5].flatten())

# Save the model
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.h5'
model.save(random_name)
print(f"\nModel saved as {random_name}")

# Print the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned weight: {weights[0][0]:.4f}")
print(f"Learned bias: {bias[0]:.4f}")
print(f"Expected weight: 2.0, Expected bias: 1.0")