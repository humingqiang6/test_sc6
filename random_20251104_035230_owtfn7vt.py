import cv2
import numpy as np

# This script was randomly generated
def main():
    # Load and display image
    image = cv2.imread('sample_demo_image.jpg')
    
    if image is not None:
        print("Loaded image with shape:", image.shape)
        # Note: Display is skipped in headless environments
        print("Image processing completed")
    else:
        print("Could not load image")

if __name__ == "__main__":
    main()
