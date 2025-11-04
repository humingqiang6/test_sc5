from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.firefox.options import Options
from webdriver_manager.firefox import GeckoDriverManager
from selenium.webdriver.firefox.service import Service
import time
import random
import string

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Set up Firefox options
    firefox_options = Options()
    firefox_options.add_argument("--headless")  # Run in headless mode (remove this if you want to see the browser)
    
    # Set up the Firefox driver with webdriver-manager
    service = Service(GeckoDriverManager().install())
    driver = webdriver.Firefox(service=service, options=firefox_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for the page to load
        time.sleep(2)
        
        # Verify we're on the Google page
        assert "Google" in driver.title
        
        print("Successfully opened Google!")
        
        # Save this script to a randomly named .py file
        random_filename = create_random_filename()
        
        # Get the current script content
        with open(__file__, 'r') as f:
            script_content = f.read()
        
        # Write to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script saved to {random_filename}")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    main()