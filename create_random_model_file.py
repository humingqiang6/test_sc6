import os
import random
import string

# Keras model code
keras_model_code = '''import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(5,))  # Example: 5 input features, 10 neurons
])

# Display model summary
model.summary()

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

print("Keras model with one dense layer created successfully!")
'''

# Generate a random filename
random_filename = 'model_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Write the code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(keras_model_code)

print(f"Keras model saved to: {random_filename}")