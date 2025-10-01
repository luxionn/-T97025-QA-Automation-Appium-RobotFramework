#!/usr/bin/env python3
"""
Inspect TheApp elements to create proper test cases
"""

from appium import webdriver
from appium.options.android import UiAutomator2Options
import time
import xml.etree.ElementTree as ET

print("=" * 70)
print("Inspecting TheApp Elements")
print("=" * 70)

try:
    # Setup capabilities
    options = UiAutomator2Options()
    options.platform_name = "Android"
    options.device_name = "Android Device"
    options.app = "/home/luxion/Desktop/QATesting/apps/TheApp.apk"
    options.app_package = "com.appiumpro.the_app"
    options.app_activity = ".MainActivity"
    options.auto_grant_permissions = True
    options.no_reset = False
    
    print("\n1. Connecting to Appium...")
    driver = webdriver.Remote('http://localhost:4723', options=options)
    print("   ✅ Connected!")
    
    print("\n2. Waiting for app to load...")
    time.sleep(5)
    
    print("\n3. Getting page source...")
    source = driver.page_source
    
    # Parse XML
    root = ET.fromstring(source)
    
    print("\n4. Analyzing elements...")
    print("\n" + "=" * 70)
    print("CLICKABLE ELEMENTS FOUND:")
    print("=" * 70)
    
    clickable_count = 0
    for elem in root.iter():
        if elem.get('clickable') == 'true':
            clickable_count += 1
            resource_id = elem.get('resource-id', 'N/A')
            text = elem.get('text', 'N/A')
            content_desc = elem.get('content-desc', 'N/A')
            class_name = elem.get('class', 'N/A')
            
            print(f"\n{clickable_count}. Element:")
            print(f"   Resource ID: {resource_id}")
            print(f"   Text: {text}")
            print(f"   Content-desc: {content_desc}")
            print(f"   Class: {class_name}")
    
    print("\n" + "=" * 70)
    print("TEXT ELEMENTS:")
    print("=" * 70)
    
    text_count = 0
    for elem in root.iter():
        text = elem.get('text', '')
        if text and text != 'N/A' and len(text) > 0:
            text_count += 1
            if text_count <= 20:  # Limit to first 20
                resource_id = elem.get('resource-id', 'N/A')
                print(f"\n{text_count}. Text: {text}")
                print(f"   Resource ID: {resource_id}")
    
    print("\n" + "=" * 70)
    print(f"Total clickable elements: {clickable_count}")
    print(f"Total text elements: {text_count}")
    print("=" * 70)
    
    # Save page source
    with open('theapp_page_source.xml', 'w', encoding='utf-8') as f:
        f.write(source)
    print("\n✅ Page source saved to: theapp_page_source.xml")
    
    # Take screenshot
    driver.save_screenshot("theapp_main_screen.png")
    print("✅ Screenshot saved to: theapp_main_screen.png")
    
    print("\n5. Closing session...")
    driver.quit()
    
    print("\n" + "=" * 70)
    print("✅ INSPECTION COMPLETE!")
    print("=" * 70)
    
except Exception as e:
    print(f"\n❌ Error: {e}")
    import traceback
    traceback.print_exc()
