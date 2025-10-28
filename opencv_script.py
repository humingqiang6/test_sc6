import cv2
import numpy as np
import os
import random
import string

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

def save_to_random_file(content, extension=".py"):
    """
    Save content to a randomly named file with the specified extension
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"{random_name}{extension}"
    
    with open(filename, 'w') as f:
        f.write(content)
    
    print(f"Content saved to {filename}")
    return filename

# Example usage
if __name__ == "__main__":
    # Since we don't have a specific image to load, I'll create a simple test image
    # In a real scenario, you would load an actual image file
    test_img = np.zeros((300, 300, 3), dtype=np.uint8)
    test_img[:] = [255, 0, 0]  # Blue background
    
    # Draw a simple shape
    cv2.rectangle(test_img, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.putText(test_img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Show image properties instead of displaying it
    height, width, channels = test_img.shape
    print(f"Test image created!")
    print(f"Dimensions: {width}x{height}")
    print(f"Channels: {channels}")
    print(f"Data type: {test_img.dtype}")
    
    # Create the script content that would load and describe an image
    script_content = '''import cv2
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
'''
    
    # Save the script content to a randomly named .py file
    random_filename = save_to_random_file(script_content, ".py")
    print(f"Created new script file: {random_filename}")