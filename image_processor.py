import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample image (since we don't have a specific image to load)
    # In a real scenario, you would load an actual image file
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Fill with orange color
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # In a headless environment, we'll skip the display and just save
    print("Running in headless mode - skipping image display...")
    
    # Save the image to a randomly named .py file
    # Note: This is unusual as .py files are for Python code, but following the requirement
    random_filename = generate_random_filename()
    
    # Write the image data to the randomly named file
    with open(random_filename, 'wb') as f:
        success, encoded_image = cv2.imencode('.png', sample_image)
        if success:
            f.write(encoded_image.tobytes())
    
    print(f"Image saved to {random_filename}")
    
    # Also save as a proper image file for comparison
    cv2.imwrite("sample_image.png", sample_image)
    print("Image also saved as sample_image.png")

if __name__ == "__main__":
    main()