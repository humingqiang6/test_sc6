import cv2
import os
import random
import string
import numpy as np

def generate_random_filename(length=8):
    """Generate a random filename with .py extension"""
    chars = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(chars) for _ in range(length))
    return f"{random_name}.py"

def load_and_display_image(image_path):
    """Load and display an image using OpenCV"""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    # Display image information
    print(f"Image loaded successfully!")
    print(f"Image shape: {img.shape}")
    print(f"Image dtype: {img.dtype}")
    
    # In a headless environment, we simulate "display" by showing pixel info
    print("\nImage preview (first 5x5 pixels of each channel):")
    h, w = min(5, img.shape[0]), min(5, img.shape[1])
    for c in range(img.shape[2] if len(img.shape) == 3 else 1):
        if len(img.shape) == 3:
            print(f"Channel {c} (BGR order):")
            print(img[:h, :w, c])
        else:
            print("Grayscale:")
            print(img[:h, :w])
    
    return img

if __name__ == "__main__":
    import sys
    
    if len(sys.argv) < 2:
        # Create a sample image for demonstration
        print("No image provided, creating a sample image...")
        sample_img = np.random.randint(0, 256, (100, 100, 3), dtype=np.uint8)
        sample_path = "sample_image.png"
        cv2.imwrite(sample_path, sample_img)
        image_path = sample_path
    else:
        image_path = sys.argv[1]
    
    # Load and display the image
    img = load_and_display_image(image_path)
    
    if img is not None:
        # Save a processed version
        output_path = "output_image.png"
        cv2.imwrite(output_path, img)
        print(f"\nImage saved to: {output_path}")
    
    # Save this script to a randomly named file
    random_filename = generate_random_filename()
    
    # Read this file's content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")
