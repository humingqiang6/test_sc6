import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Input(shape=(5,)),  # Input layer to specify input shape
    layers.Dense(10, activation='relu'),  # Dense layer with 10 units and ReLU activation
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Display model summary
model.summary()

# Example of how to use the model
# Generate dummy data for demonstration
x_train = np.random.random((100, 5))
y_train = np.random.randint(0, 10, (100,))

# Train the model for a few epochs
# model.fit(x_train, y_train, epochs=5, batch_size=10)

print("Keras model with one dense layer created successfully!")