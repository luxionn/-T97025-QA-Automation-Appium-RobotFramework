#!/usr/bin/env python3
"""
Simple Chrome test using Selenium directly
"""

from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.common.by import By
import time

print("=" * 70)
print("Testing Chrome with Selenium...")
print("=" * 70)

try:
    # Setup Chrome with webdriver-manager
    print("\n1. Setting up ChromeDriver...")
    service = Service(ChromeDriverManager().install())
    
    print("2. Creating Chrome options...")
    options = webdriver.ChromeOptions()
    options.add_argument('--no-sandbox')
    options.add_argument('--disable-dev-shm-usage')
    # options.add_argument('--headless')  # Uncomment for headless mode
    
    print("3. Starting Chrome browser...")
    driver = webdriver.Chrome(service=service, options=options)
    
    print("4. Navigating to Google...")
    driver.get("https://www.google.com")
    
    print(f"5. Page title: {driver.title}")
    
    print("6. Taking screenshot...")
    driver.save_screenshot("chrome_python_test.png")
    
    time.sleep(2)
    
    print("7. Closing browser...")
    driver.quit()
    
    print("\n" + "=" * 70)
    print("✅ Chrome test SUCCESSFUL!")
    print("=" * 70)
    print("\nScreenshot saved: chrome_python_test.png")
    print("\nNow you can use Robot Framework with Chrome!")
    
except Exception as e:
    print(f"\n❌ Error: {e}")
    import traceback
    traceback.print_exc()
    exit(1)
