import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"random_{timestamp}_{random_string}{extension}"

def load_and_display_image(image_path):
    """
    Load an image using OpenCV and save a copy with a random name.
    Note: Display functionality is skipped in headless environments.
    
    Args:
        image_path (str): Path to the input image
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # In a headless environment, skip the display
    print("Running in headless environment - skipping image display")
    
    # Generate a random filename for the Python script
    random_script_name = generate_random_filename(".py")
    
    # Create a simple Python script that loads and displays the image
    script_content = f'''import cv2
import numpy as np

# This script was randomly generated
def main():
    # Load and display image
    image = cv2.imread('{image_path}')
    
    if image is not None:
        print("Loaded image with shape:", image.shape)
        # Note: Display is skipped in headless environments
        print("Image processing completed")
    else:
        print("Could not load image")

if __name__ == "__main__":
    main()
'''
    
    # Write the script to the randomly named file
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved as: {random_script_name}")
    
    return random_script_name

def main():
    # Example usage
    # You can replace this with any image path you have
    image_path = "sample_image.jpg"  # This is just an example
    
    # If no command line argument provided, create a sample image for demonstration
    if len(sys.argv) < 2:
        # Create a sample image for demonstration
        sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_image[:] = [255, 100, 0]  # Blue color background
        cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
        cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        
        image_path = "sample_demo_image.jpg"
        cv2.imwrite(image_path, sample_image)
        print(f"Created sample image: {image_path}")
    
    else:
        image_path = sys.argv[1]
    
    if os.path.exists(image_path):
        load_and_display_image(image_path)
    else:
        print(f"Image file does not exist: {image_path}")
        print("Creating and using a sample image instead...")
        
        # Create a sample image for demonstration
        sample_image = np.zeros((400, 400, 3), dtype=np.uint8)
        sample_image[:] = [100, 0, 255]  # Red color background
        cv2.circle(sample_image, (200, 200), 100, (0, 255, 0), -1)  # Green circle
        cv2.putText(sample_image, 'OpenCV Demo', (100, 200), cv2.FONT_HERSHEY_SIMPLEX, 0.8, (255, 255, 255), 2)
        
        sample_path = "opencv_demo.jpg"
        cv2.imwrite(sample_path, sample_image)
        print(f"Created sample image: {sample_path}")
        load_and_display_image(sample_path)

if __name__ == "__main__":
    main()