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
    
    # Display the image
    cv2.imshow('Image', image)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Save this script with the random filename
    with open(random_filename, 'w') as f:
        f.write('''import cv2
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
    
    # Display the image
    cv2.imshow('Image', image)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Save this script with the random filename
    with open(random_filename, 'w') as f:
        f.write("# This is a duplicate of the original script")
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    main()
''')
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    main()