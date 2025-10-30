import random
import string
import os
import requests
from bs4 import BeautifulSoup

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_beautifulsoup_script():
    """Create the content of a script that scrapes page titles using BeautifulSoup"""
    beautifulsoup_script_content = '''import requests
from bs4 import BeautifulSoup
import sys

def scrape_page_titles(urls):
    """
    Function to scrape page titles from a list of URLs
    """
    headers = {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
    }
    
    titles = {}
    
    for url in urls:
        try:
            print(f"Scraping: {url}")
            response = requests.get(url, headers=headers)
            response.raise_for_status()  # Raises an HTTPError for bad responses
            
            soup = BeautifulSoup(response.content, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
                titles[url] = title
                print(f"Title: {title}")
            else:
                titles[url] = "No title found"
                print("No title found")
                
        except requests.exceptions.RequestException as e:
            print(f"An error occurred while scraping {url}: {e}")
            titles[url] = f"Error: {e}"
    
    return titles

def scrape_single_page_title(url):
    """
    Function to scrape the title from a single URL
    """
    headers = {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
    }
    
    try:
        response = requests.get(url, headers=headers)
        response.raise_for_status()
        
        soup = BeautifulSoup(response.content, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    if len(sys.argv) > 1:
        # If URLs are provided as command line arguments
        urls = sys.argv[1:]
    else:
        # Default example URLs
        urls = [
            "https://httpbin.org/html",
            "https://example.com",
            "https://httpbin.org/robots.txt"
        ]
    
    print("Scraping page titles...")
    titles = scrape_page_titles(urls)
    
    print("\\n--- Results ---")
    for url, title in titles.items():
        print(f"{url}: {title}")
'''
    return beautifulsoup_script_content

def save_beautifulsoup_script_to_random_file():
    """Save the BeautifulSoup scraping script to a randomly named .py file"""
    
    # Generate the script content
    script_content = create_beautifulsoup_script()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"BeautifulSoup scraping script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    save_beautifulsoup_script_to_random_file()