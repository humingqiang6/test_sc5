import cv2
import numpy as np
import sys

def main():
    # Load an image
    img = cv2.imread('image_processor_20251027_193840_xi2dry5a.bmp')
    
    if img is None:
        print("Error: Could not load image")
        sys.exit(1)
    
    print(f"Loaded image with shape: {img.shape}")
    
    # Skip GUI display in headless environment
    print("Image loaded successfully (skipping GUI display in headless environment)")
    
    # Save the image with a new name
    output_name = "processed_" + 'image_processor_20251027_193840_xi2dry5a.bmp'
    cv2.imwrite(output_name, img)
    print(f"Saved processed image as: {output_name}")

if __name__ == "__main__":
    main()
