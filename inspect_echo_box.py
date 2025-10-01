#!/usr/bin/env python3
"""
Inspect Echo Box screen elements
"""

from appium import webdriver
from appium.options.android import UiAutomator2Options
import time
import xml.etree.ElementTree as ET

print("=" * 70)
print("Inspecting Echo Box Screen")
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
    
    print("\n1. Connecting to Appium...")
    driver = webdriver.Remote('http://localhost:4723', options=options)
    print("   ✅ Connected!")
    
    print("\n2. Waiting for app to load...")
    time.sleep(5)
    
    print("\n3. Clicking Echo Box...")
    echo_box = driver.find_element("accessibility id", "Echo Box")
    echo_box.click()
    time.sleep(3)
    
    print("\n4. Getting Echo Box screen elements...")
    source = driver.page_source
    root = ET.fromstring(source)
    
    print("\n" + "=" * 70)
    print("ECHO BOX SCREEN ELEMENTS:")
    print("=" * 70)
    
    # Find all elements
    count = 0
    for elem in root.iter():
        resource_id = elem.get('resource-id', '')
        content_desc = elem.get('content-desc', '')
        text = elem.get('text', '')
        class_name = elem.get('class', '')
        clickable = elem.get('clickable', '')
        
        if resource_id or content_desc or (text and len(text) > 0):
            count += 1
            print(f"\n{count}. Element:")
            if resource_id:
                print(f"   Resource ID: {resource_id}")
            if content_desc:
                print(f"   Content-desc: {content_desc}")
            if text:
                print(f"   Text: {text}")
            print(f"   Class: {class_name}")
            print(f"   Clickable: {clickable}")
    
    print("\n" + "=" * 70)
    print(f"Total elements found: {count}")
    print("=" * 70)
    
    # Save page source
    with open('echo_box_page_source.xml', 'w', encoding='utf-8') as f:
        f.write(source)
    print("\n✅ Page source saved: echo_box_page_source.xml")
    
    # Take screenshot
    driver.save_screenshot("echo_box_screen.png")
    print("✅ Screenshot saved: echo_box_screen.png")
    
    print("\n5. Closing session...")
    driver.quit()
    
    print("\n" + "=" * 70)
    print("✅ INSPECTION COMPLETE!")
    print("=" * 70)
    print("\nCheck echo_box_page_source.xml for all elements")
    print("Check echo_box_screen.png for visual reference")
    
except Exception as e:
    print(f"\n❌ Error: {e}")
    import traceback
    traceback.print_exc()
