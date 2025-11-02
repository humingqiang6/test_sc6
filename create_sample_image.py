from PIL import Image, ImageDraw
import random

# Create a sample image with random colors
width, height = 400, 300
image = Image.new('RGB', (width, height), color=(random.randint(0, 255), random.randint(0, 255), random.randint(0, 255)))

# Draw some shapes
draw = ImageDraw.Draw(image)
draw.rectangle([50, 50, 350, 250], outline=(0, 0, 0), width=3)
draw.ellipse([100, 100, 300, 200], fill=(random.randint(0, 255), random.randint(0, 255), random.randint(0, 255)), outline=(0, 0, 0))

# Save the image
image.save('/workspace/sample_image.png')
print("Sample image created successfully!")