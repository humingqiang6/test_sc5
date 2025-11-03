import tensorflow as tf
import numpy as np

def create_and_train_model():
    print(f"TensorFlow version: {tf.__version__}")
    
    # Generate sample data for linear regression
    np.random.seed(42)
    X = np.random.randn(100, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)
    
    print(f"X shape: {X.shape}, y shape: {y.shape}")
    
    # Create model using the functional API to avoid Sequential issues
    inputs = tf.keras.Input(shape=(1,))
    outputs = tf.keras.layers.Dense(1, name='output_layer')(inputs)
    model = tf.keras.Model(inputs=inputs, outputs=outputs, name='linear_regression_model')
    
    # Compile model
    model.compile(
        optimizer=tf.keras.optimizers.SGD(learning_rate=0.01),
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    print("Model compiled successfully")
    model.summary()
    
    # Train the model
    print("\nTraining the model...")
    history = model.fit(
        X, y,
        epochs=10,
        batch_size=32,
        verbose=1
    )
    
    # Get learned parameters
    weights = model.get_layer('output_layer').get_weights()
    learned_weight = weights[0][0][0]
    learned_bias = weights[1][0]
    
    print(f"\nLearned parameters:")
    print(f"Weight: {learned_weight:.3f}")
    print(f"Bias: {learned_bias:.3f}")
    
    # Make predictions
    sample_predictions = model.predict(X[:5])
    print(f"\nSample predictions vs actual:")
    for i in range(5):
        print(f"X={X[i][0]:.3f}, Predicted={sample_predictions[i][0]:.3f}, Actual={y[i][0]:.3f}")
    
    # Evaluate
    loss, mae = model.evaluate(X, y, verbose=0)
    print(f"\nFinal metrics - Loss: {loss:.4f}, MAE: {mae:.4f}")
    
    print("\nLinear regression model completed successfully!")
    
    return model

if __name__ == "__main__":
    model = create_and_train_model()