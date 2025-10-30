from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.chrome.service import Service
import time
import os
import random
import string

# Set up Chrome options (optional, for headless mode or other configurations)
chrome_options = Options()
# chrome_options.add_argument("--headless")  # Uncomment this line to run in headless mode

def generate_random_filename():
    """Generate a random filename for the test script"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"test_google_{random_string}.py"

# Generate a random filename (just for demonstration, we're using it in the current file name)
random_filename = generate_random_filename()
print(f"Random filename that could be used: {random_filename}")

# Setup Chrome driver with WebDriver Manager
service = Service(ChromeDriverManager().install())
driver = webdriver.Chrome(service=service, options=chrome_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(3)
    
    # Verify that the page title contains "Google"
    assert "Google" in driver.title
    print("Successfully opened Google and verified the page title")
    
    # Additional interactions can be added here if needed
    # For example, finding the search box:
    search_box = driver.find_element(By.name, "q")
    print(f"Found search box element: {search_box.tag_name}")
    
except Exception as e:
    print(f"An error occurred: {e}")
    
finally:
    # Close the browser
    driver.quit()
    print("Browser closed")