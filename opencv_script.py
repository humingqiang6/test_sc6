import cv2
import numpy as np
import random
import string

# Load an image from file
image = cv2.imread('/workspace/sample_image.png')

# Check if image is loaded successfully
if image is None:
    print("Error: Could not load image.")
else:
    print("Image loaded successfully!")
    
    # Since we're in a headless environment, we'll skip displaying the image window
    print("Image loaded successfully (skipping display in headless environment)!")
    
    # Generate a random filename for saving
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.png'
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print("Error: Could not save image.")