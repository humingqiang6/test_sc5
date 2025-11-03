#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import random
import string

def get_page_title(url):
    """
    Fetches the title of a webpage from the given URL.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the webpage
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Make the request to the URL
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            # Return the text content of the title tag
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"

def scrape_multiple_pages(urls):
    """
    Scrapes titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary mapping URLs to their titles
    """
    results = {}
    
    for url in urls:
        print(f"Scraping: {url}")
        title = get_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
    
    return results

def main():
    """
    Main function to demonstrate the web scraper.
    """
    print("Web Page Title Scraper using BeautifulSoup")
    print("=" * 50)
    
    # Example URLs to scrape (you can modify these)
    example_urls = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",       # Simple example page
    ]
    
    # Scrape titles from the example URLs
    results = scrape_multiple_pages(example_urls)
    
    # Print summary
    print("\nSummary of scraped titles:")
    print("-" * 30)
    for url, title in results.items():
        print(f"{url}: {title}")

if __name__ == "__main__":
    main()