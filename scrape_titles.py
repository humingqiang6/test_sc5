#!/usr/bin/env python3
"""
Python script to scrape page titles from URLs using BeautifulSoup
Saves the results to a text file
"""

import requests
from bs4 import BeautifulSoup
import random
import string
from urllib.parse import urlparse


def scrape_page_title(url):
    """
    Scrape the title from a given URL
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        print(f"Error fetching {url}: {str(e)}")
        return f"Error: {str(e)}"
    except Exception as e:
        print(f"Error parsing {url}: {str(e)}")
        return f"Parse Error: {str(e)}"


def generate_random_filename(extension=".txt"):
    """
    Generate a random filename with the specified extension
    """
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"scraped_titles_{random_string}{extension}"


def scrape_titles_from_urls(urls):
    """
    Scrape titles from a list of URLs and save to a file
    """
    results = {}
    
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
    
    # Generate a random filename for the output
    output_filename = generate_random_filename(".txt")
    
    # Write results to file
    with open(output_filename, 'w', encoding='utf-8') as f:
        for url, title in results.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print(f"Results saved to {output_filename}")
    return output_filename


def main():
    # Example URLs to scrape
    example_urls = [
        "https://www.python.org",
        "https://www.wikipedia.org",
        "https://www.github.com"
    ]
    
    print("Starting to scrape page titles...")
    output_file = scrape_titles_from_urls(example_urls)
    print(f"Scraping completed. Results saved to {output_file}")


if __name__ == "__main__":
    main()