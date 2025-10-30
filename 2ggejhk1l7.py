import requests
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
    
    print("\n--- Results ---")
    for url, title in titles.items():
        print(f"{url}: {title}")
