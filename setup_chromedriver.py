#!/usr/bin/env python3
"""
Setup ChromeDriver untuk Robot Framework Testing
"""

from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager

print("=" * 70)
print("Setting up ChromeDriver...")
print("=" * 70)

try:
    # Install ChromeDriver
    print("\n📥 Downloading ChromeDriver...")
    driver_path = ChromeDriverManager().install()
    print(f"✅ ChromeDriver installed at: {driver_path}")
    
    # Test Chrome
    print("\n🧪 Testing Chrome integration...")
    service = Service(driver_path)
    options = webdriver.ChromeOptions()
    options.add_argument('--headless')
    options.add_argument('--no-sandbox')
    options.add_argument('--disable-dev-shm-usage')
    
    driver = webdriver.Chrome(service=service, options=options)
    driver.get("https://www.google.com")
    title = driver.title
    driver.quit()
    
    print(f"✅ Chrome test successful! Page title: {title}")
    print("\n" + "=" * 70)
    print("✅ Chrome integration ready!")
    print("=" * 70)
    print("\nYou can now run web tests with:")
    print("  ./run_web_tests.sh")
    print("  or")
    print("  robot tests/web/test_web_simple.robot")
    
except Exception as e:
    print(f"\n❌ Error: {e}")
    print("\nTroubleshooting:")
    print("1. Make sure Chrome is installed: google-chrome --version")
    print("2. Try: pip install --upgrade webdriver-manager selenium")
    exit(1)
