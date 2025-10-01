#!/usr/bin/env python3
"""
Test Appium connection directly with Python
"""

from appium import webdriver
from appium.options.android import UiAutomator2Options
import time

print("=" * 70)
print("Testing Appium Connection with Python")
print("=" * 70)

try:
    # Setup capabilities using UiAutomator2Options
    options = UiAutomator2Options()
    options.platform_name = "Android"
    options.platform_version = "13"
    options.device_name = "Android Device"
    options.app = "/home/luxion/Desktop/QATesting/apps/TheApp.apk"
    options.app_package = "com.appiumpro.the_app"
    options.app_activity = ".MainActivity"
    options.auto_grant_permissions = True
    options.no_reset = False
    
    print("\n1. Connecting to Appium server...")
    driver = webdriver.Remote(
        'http://localhost:4723',
        options=options
    )
    
    print("✅ Connected successfully!")
    print(f"   Session ID: {driver.session_id}")
    
    print("\n2. Waiting for app to launch...")
    time.sleep(5)
    
    print("\n3. Getting page source...")
    source = driver.page_source
    print(f"   Page source length: {len(source)} characters")
    
    print("\n4. Taking screenshot...")
    driver.save_screenshot("appium_test_screenshot.png")
    print("   ✅ Screenshot saved: appium_test_screenshot.png")
    
    print("\n5. Closing session...")
    driver.quit()
    
    print("\n" + "=" * 70)
    print("✅ TEST SUCCESSFUL!")
    print("=" * 70)
    print("\nAppium connection is working correctly!")
    print("The issue is with Robot Framework AppiumLibrary.")
    print("\nNext step: Update AppiumLibrary or use direct Python approach.")
    
except Exception as e:
    print(f"\n❌ Error: {e}")
    print("\nTroubleshooting:")
    print("1. Make sure Appium server is running: appium")
    print("2. Make sure device is connected: adb devices")
    print("3. Check Appium server logs for errors")
    import traceback
    traceback.print_exc()
