#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys


def scrape_page_titles(url):
    """
    Scrape page titles from a given URL
    
    Args:
        url (str): The URL to scrape titles from
    
    Returns:
        list: A list of page titles found on the page
    """
    try:
        # Add headers to make request look more like a real browser
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Make the request to the URL
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the main title (h1) and other heading tags
        titles = []
        
        # Get the main title tag
        title_tag = soup.find('title')
        if title_tag:
            titles.append(('Main Title', title_tag.get_text().strip()))
        
        # Get all heading tags (h1-h6)
        for i in range(1, 7):
            heading_tags = soup.find_all(f'h{i}')
            for tag in heading_tags:
                titles.append((f'H{i}', tag.get_text().strip()))
        
        return titles
    
    except requests.RequestException as e:
        print(f"Error making request to {url}: {e}")
        return []
    except Exception as e:
        print(f"Error parsing content from {url}: {e}")
        return []


def main():
    """
    Main function to run the scraper
    """
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page
        "https://example.com"        # Another test page
    ]
    
    print("Web Page Title Scraper using BeautifulSoup")
    print("=" * 50)
    
    for url in urls:
        print(f"\nScraping titles from: {url}")
        print("-" * 30)
        
        titles = scrape_page_titles(url)
        
        if titles:
            for title_type, title_text in titles:
                print(f"{title_type}: {title_text}")
        else:
            print("No titles found or error occurred.")
    
    # Allow user to input a custom URL
    print("\n" + "=" * 50)
    custom_url = input("Enter a custom URL to scrape (or press Enter to skip): ").strip()
    
    if custom_url:
        print(f"\nScraping titles from: {custom_url}")
        print("-" * 30)
        
        titles = scrape_page_titles(custom_url)
        
        if titles:
            for title_type, title_text in titles:
                print(f"{title_type}: {title_text}")
        else:
            print("No titles found or error occurred.")


if __name__ == "__main__":
    main()