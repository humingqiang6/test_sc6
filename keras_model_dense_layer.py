import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple model with one dense layer
model = keras.Sequential([
    keras.Input(shape=(5,)),  # Define input shape using Input layer
    layers.Dense(10, activation='relu')  # 10 neurons in the dense layer
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Display model summary
model.summary()

# Save the model in Keras format
model.save('simple_dense_model.keras')

print("Model created and saved successfully!")