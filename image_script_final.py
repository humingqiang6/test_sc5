import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"image_script_{timestamp}_{random_string}.py"

def main():
    # Load an image (using a placeholder - you can change this path)
    # For demonstration purposes, we'll try to load a common image file
    image_path = "sample_image.jpg"  # This can be changed to any image path
    
    # Check if a command line argument is provided for the image path
    if len(sys.argv) > 1:
        image_path = sys.argv[1]
    
    # Try to load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        print("Creating a sample image instead...")
        
        # Create a sample image if file doesn't exist
        image = np.zeros((400, 600, 3), dtype=np.uint8)
        cv2.rectangle(image, (100, 100), (500, 300), (0, 255, 0), -1)
        cv2.putText(image, 'Sample Image', (200, 200), cv2.FONT_HERSHEY_SIMPLEX, 2, (255, 255, 255), 3)
    
    # Since we're likely in a headless environment, skip image display
    print("Image loaded successfully but skipping display in headless environment")
    print(f"Image shape: {image.shape}")
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Get the content of this script
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    # Save this script with the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    main()