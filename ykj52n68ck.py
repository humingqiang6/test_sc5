import tensorflow as tf
import numpy as np
import os
from datetime import datetime

def create_linear_regression_model():
    """
    Creates and trains a simple linear regression model using TensorFlow
    """
    # Generate sample data
    # y = 2x + 1 + noise
    np.random.seed(42)
    X = np.random.randn(100, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)
    
    # Create a simple linear regression model
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])
    
    # Compile the model
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    # Print model summary
    print("Model Summary:")
    model.summary()
    
    # Train the model
    print("\nTraining the model...")
    history = model.fit(X, y, epochs=100, verbose=0)
    
    # Evaluate the model
    loss, mae = model.evaluate(X, y, verbose=0)
    print(f"\nModel Performance:")
    print(f"Loss (MSE): {loss:.4f}")
    print(f"Mean Absolute Error: {mae:.4f}")
    
    # Get the learned parameters
    weights, bias = model.layers[0].get_weights()
    print(f"\nLearned Parameters:")
    print(f"Weights: {weights.flatten()[0]:.4f}")
    print(f"Bias: {bias[0]:.4f}")
    
    # Make a prediction to verify
    sample_input = np.array([[1.0]], dtype=np.float32)
    prediction = model.predict(sample_input, verbose=0)
    expected = 2 * 1.0 + 1  # y = 2x + 1
    print(f"\nPrediction for x=1.0:")
    print(f"Expected: {expected:.4f}, Predicted: {prediction[0][0]:.4f}")
    
    return model

if __name__ == "__main__":
    print("Building and training a simple linear regression model with TensorFlow...")
    model = create_linear_regression_model()
    
    # Save the model
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    model_filename = f"linear_regression_model_{timestamp}.h5"
    model.save(model_filename)
    print(f"\nModel saved as {model_filename}")