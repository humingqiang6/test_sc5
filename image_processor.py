import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"script_{timestamp}_{random_string}{extension}"

def load_and_display_image(image_path):
    """
    Load an image from the specified path and simulate display.
    Save the image to a randomly named .py file.
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Since we're in a headless environment, we'll skip the display
    print("Image would be displayed in a window if running in a GUI environment")
    
    # Generate a random filename
    random_filename = generate_random_filename('.py')
    
    # Create a simple OpenCV script that loads and displays an image
    script_content = f'''import cv2
import numpy as np

def main():
    # This script was randomly generated at runtime
    print("This is a randomly named OpenCV script: {{random_filename}}")
    
    # Load and display the same image
    image = cv2.imread('{image_path}')
    
    if image is not None:
        print("Image loaded successfully with shape:", image.shape)
        # In a headless environment, we won't display the image
        print("Image processing completed")
    else:
        print("Could not load image")

if __name__ == "__main__":
    main()
'''
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")

def main():
    # For demonstration purposes, we'll create a simple image if no image is provided
    # or use an existing image in the workspace
    
    # Check if there's an image in the workspace, otherwise create a simple one
    sample_image_path = "sample_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(sample_image_path):
        # Create a simple colored image
        width, height = 300, 300
        sample_image = np.zeros((height, width, 3), dtype=np.uint8)
        
        # Add some color patterns
        sample_image[50:150, 50:150] = [255, 0, 0]  # Blue square
        sample_image[150:250, 50:150] = [0, 255, 0]  # Green square
        sample_image[50:150, 150:250] = [0, 0, 255]  # Red square
        sample_image[150:250, 150:250] = [255, 255, 0]  # Cyan square
        
        cv2.imwrite(sample_image_path, sample_image)
        print(f"Created sample image: {sample_image_path}")
    
    # Load and display the image
    load_and_display_image(sample_image_path)

if __name__ == "__main__":
    main()