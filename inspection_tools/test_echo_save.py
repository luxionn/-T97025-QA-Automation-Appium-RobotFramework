#!/usr/bin/env python3
"""
Test Echo Box save functionality
"""

from appium import webdriver
from appium.options.android import UiAutomator2Options
import time
import xml.etree.ElementTree as ET

print("=" * 70)
print("Testing Echo Box Save")
print("=" * 70)

try:
    options = UiAutomator2Options()
    options.platform_name = "Android"
    options.device_name = "Android Device"
    options.app = "/home/luxion/Desktop/QATesting/apps/TheApp.apk"
    options.app_package = "com.appiumpro.the_app"
    options.app_activity = ".MainActivity"
    options.auto_grant_permissions = True
    options.no_reset = False
    
    print("\n1. Connecting...")
    driver = webdriver.Remote('http://localhost:4723', options=options)
    time.sleep(5)
    
    print("2. Clicking Echo Box...")
    driver.find_element("accessibility id", "Echo Box").click()
    time.sleep(2)
    
    print("3. Inputting text...")
    input_field = driver.find_element("accessibility id", "messageInput")
    input_field.send_keys("Hello Robot Framework!")
    time.sleep(1)
    
    print("4. Clicking Save button...")
    save_btn = driver.find_element("accessibility id", "messageSaveBtn")
    save_btn.click()
    time.sleep(3)
    
    print("\n5. Getting elements AFTER save...")
    source = driver.page_source
    root = ET.fromstring(source)
    
    print("\n" + "=" * 70)
    print("ELEMENTS AFTER SAVE:")
    print("=" * 70)
    
    count = 0
    for elem in root.iter():
        resource_id = elem.get('resource-id', '')
        content_desc = elem.get('content-desc', '')
        text = elem.get('text', '')
        
        if resource_id or content_desc or (text and len(text) > 0 and text != "Say something"):
            count += 1
            print(f"\n{count}. Element:")
            if resource_id:
                print(f"   Resource ID: {resource_id}")
            if content_desc:
                print(f"   Content-desc: {content_desc}")
            if text:
                print(f"   Text: {text}")
    
    # Save screenshot after save
    driver.save_screenshot("echo_after_save.png")
    print("\n✅ Screenshot: echo_after_save.png")
    
    # Try to find savedMessage
    print("\n6. Looking for 'savedMessage' element...")
    try:
        saved_elem = driver.find_element("accessibility id", "savedMessage")
        print(f"   ✅ FOUND! Text: {saved_elem.text}")
    except:
        print("   ❌ NOT FOUND with accessibility_id")
        
        # Try other methods
        print("\n   Trying other locators...")
        try:
            saved_elem = driver.find_element("id", "savedMessage")
            print(f"   ✅ FOUND with ID! Text: {saved_elem.text}")
        except:
            print("   ❌ NOT FOUND with ID either")
            
            # Check if text changed in input field
            print("\n   Checking if input field shows saved message...")
            try:
                input_text = input_field.text
                print(f"   Input field text: {input_text}")
            except:
                pass
    
    driver.quit()
    print("\n" + "=" * 70)
    print("✅ TEST COMPLETE!")
    print("=" * 70)
    
except Exception as e:
    print(f"\n❌ Error: {e}")
    import traceback
    traceback.print_exc()
