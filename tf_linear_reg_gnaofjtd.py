#!/usr/bin/env python3
"""
Simple Linear Regression Model using TensorFlow
This script builds, trains, and saves a linear regression model.
"""

import tensorflow as tf
import numpy as np
import os

# Set random seeds for reproducibility
tf.random.set_seed(42)
np.random.seed(42)

# Generate synthetic training data
# y = 2x + 1 + noise
X_train = np.linspace(0, 10, 100).astype(np.float32)
y_train = 2 * X_train + 1 + np.random.randn(100).astype(np.float32) * 0.5

# Reshape data for TensorFlow
X_train = X_train.reshape(-1, 1)
y_train = y_train.reshape(-1, 1)

# Build the linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(
        units=1,
        input_shape=(1,),
        kernel_initializer=tf.keras.initializers.RandomNormal(seed=42),
        bias_initializer=tf.keras.initializers.Zeros()
    )
])

# Compile the model
model.compile(
    optimizer=tf.keras.optimizers.SGD(learning_rate=0.01),
    loss='mse',
    metrics=['mae']
)

# Model summary
print("Model Architecture:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(
    X_train, y_train,
    epochs=200,
    batch_size=16,
    verbose=1
)

# Evaluate the model
final_loss, final_mae = model.evaluate(X_train, y_train, verbose=0)
print(f"\nFinal Training Loss (MSE): {final_loss:.4f}")
print(f"Final Training MAE: {final_mae:.4f}")

# Get learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned Weight: {weights[0][0]:.4f}")
print(f"Learned Bias: {bias[0]:.4f}")

# Test prediction
X_test = np.array([[5.0], [7.5], [10.0]], dtype=np.float32)
predictions = model.predict(X_test, verbose=0)
print("\nTest Predictions:")
for i, (x, pred) in enumerate(zip(X_test, predictions)):
    print(f"  x={x[0]:.1f} -> y_pred={pred[0]:.4f} (expected: {2*x[0]+1:.4f})")

# Save the model
model_path = 'linear_regression_model.h5'
model.save(model_path)
print(f"\nModel saved to: {model_path}")

# Save the model weights separately
weights_path = 'linear_regression_weights.npz'
np.savez(weights_path, weights=weights, bias=bias)
print(f"Weights saved to: {weights_path}")

print("\nLinear regression model training complete!")
