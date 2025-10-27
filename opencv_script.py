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
    return f"image_processor_{timestamp}_{random_string}.py"

def main():
    # Generate a random filename for the script
    random_script_name = generate_random_filename()
    
    # Try to load an image - using a placeholder path, will create a sample image if none exists
    sample_image_path = "sample_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(sample_image_path):
        # Create a sample image with OpenCV
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 100]  # Blue background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
        cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(sample_image_path, sample_img)
        print(f"Created sample image: {sample_image_path}")
    
    # Load the image
    img = cv2.imread(sample_image_path)
    
    if img is None:
        print(f"Error: Could not load image from {sample_image_path}")
        sys.exit(1)
    
    print(f"Loaded image with shape: {img.shape}")
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image with a random filename
    base_name = os.path.splitext(random_script_name)[0]
    image_extensions = ['.jpg', '.png', '.bmp', '.tiff']
    random_image_ext = random.choice(image_extensions)
    random_image_name = base_name + random_image_ext
    
    cv2.imwrite(random_image_name, img)
    print(f"Saved image as: {random_image_name}")
    
    # Now create a new Python script with OpenCV functionality and save with random name
    opencv_script_content = f'''import cv2
import numpy as np
import sys

def main():
    # Load an image
    img = cv2.imread('{random_image_name}')
    
    if img is None:
        print("Error: Could not load image")
        sys.exit(1)
    
    print(f"Loaded image with shape: {{img.shape}}")
    
    # Display the image
    cv2.imshow('Image Display', img)
    print("Displaying image. Press any key to close...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image with a new name
    output_name = "processed_" + '{random_image_name}'
    cv2.imwrite(output_name, img)
    print(f"Saved processed image as: {{output_name}}")

if __name__ == "__main__":
    main()
'''
    
    # Write the new script with random name
    with open(random_script_name, 'w') as f:
        f.write(opencv_script_content)
    
    print(f"Created new Python script: {random_script_name}")

if __name__ == "__main__":
    main()