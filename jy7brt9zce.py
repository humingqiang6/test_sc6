import cv2
import numpy as np

def load_and_describe_image(image_path):
    """
    Load an image and print its properties (since we can't display in GUI)
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    # Print image properties instead of displaying it
    height, width, channels = img.shape
    print(f"Image loaded successfully!")
    print(f"Dimensions: {width}x{height}")
    print(f"Channels: {channels}")
    print(f"Data type: {img.dtype}")
    
    return img

# Example usage (replace with your image path)
# load_and_describe_image("your_image.jpg")
