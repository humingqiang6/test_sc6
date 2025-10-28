#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script uses BeautifulSoup to scrape page titles from a given URL.
"""

import requests
from bs4 import BeautifulSoup
import sys
import random
import string


def scrape_page_titles(url):
    """
    Scrape page titles from a given URL
    
    Args:
        url (str): The URL to scrape titles from
    
    Returns:
        list: A list of page titles found on the page
    """
    try:
        # Add headers to mimic a real browser request
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Make the request to the URL
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the main title (usually in the <title> tag)
        main_title = soup.find('title')
        main_title_text = main_title.get_text().strip() if main_title else "No title found"
        
        # Find all heading tags (h1, h2, h3, etc.) which often contain page titles/sections
        headings = soup.find_all(['h1', 'h2', 'h3', 'h4', 'h5', 'h6'])
        heading_titles = [heading.get_text().strip() for heading in headings]
        
        # Find any other potential titles (elements with class containing 'title')
        potential_titles = soup.find_all(class_=lambda x: x and 'title' in x.lower())
        other_titles = [title.get_text().strip() for title in potential_titles if title not in headings]
        
        return {
            'main_title': main_title_text,
            'headings': heading_titles,
            'other_titles': other_titles
        }
    
    except requests.RequestException as e:
        print(f"Error making request: {e}")
        return None
    except Exception as e:
        print(f"Error parsing content: {e}")
        return None


def save_titles_to_file(titles_data, filename):
    """
    Save the scraped titles to a text file
    
    Args:
        titles_data (dict): The dictionary containing scraped titles
        filename (str): The filename to save the data to
    """
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Scraped Page Titles\n")
        f.write("="*50 + "\n\n")
        
        f.write("Main Title:\n")
        f.write(f"{titles_data['main_title']}\n\n")
        
        f.write("Headings:\n")
        for i, heading in enumerate(titles_data['headings'], 1):
            f.write(f"{i}. {heading}\n")
        f.write("\n")
        
        f.write("Other Titles:\n")
        for i, title in enumerate(titles_data['other_titles'], 1):
            f.write(f"{i}. {title}\n")


def generate_random_filename():
    """Generate a random filename with .txt extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"scraped_titles_{random_string}.txt"


def main():
    """
    Main function to run the scraper
    """
    print("Page Title Scraper using BeautifulSoup")
    print("="*40)
    
    # Default URL to scrape (can be changed)
    default_url = "https://httpbin.org/html"  # A test page that returns HTML
    
    # If a URL is provided as a command-line argument, use that instead
    if len(sys.argv) > 1:
        url = sys.argv[1]
        print(f"Scraping titles from: {url}")
    else:
        url = default_url
        print(f"Scraping titles from default URL: {url}")
    
    # Scrape the titles
    titles = scrape_page_titles(url)
    
    if titles:
        print(f"\nMain title found: {titles['main_title']}")
        print(f"Number of headings found: {len(titles['headings'])}")
        print(f"Number of other titles found: {len(titles['other_titles'])}")
        
        # Generate a random filename and save the results
        output_filename = generate_random_filename()
        save_titles_to_file(titles, output_filename)
        print(f"\nResults saved to: {output_filename}")
    else:
        print("Failed to scrape titles from the provided URL.")


if __name__ == "__main__":
    main()