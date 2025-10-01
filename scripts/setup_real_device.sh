#!/bin/bash

# Real Device Setup Helper Script

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                                                                ║"
echo "║        📱 Real Device Setup Helper 📱                         ║"
echo "║                                                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Check ADB
echo "1️⃣  Checking ADB..."
if ! command -v adb &> /dev/null; then
    echo "   ❌ ADB not found!"
    echo "   Install: sudo apt install android-tools-adb"
    exit 1
fi
echo "   ✅ ADB installed"
echo ""

# Check devices
echo "2️⃣  Checking connected devices..."
DEVICES=$(adb devices | grep -v "List" | grep "device" | wc -l)

if [ "$DEVICES" -eq 0 ]; then
    echo "   ⚠️  No devices connected!"
    echo ""
    echo "   Please:"
    echo "   1. Enable USB Debugging on your phone"
    echo "   2. Connect phone via USB"
    echo "   3. Select 'File Transfer' mode"
    echo "   4. Allow USB Debugging when prompted"
    echo ""
    echo "   Then run this script again"
    exit 1
fi

echo "   ✅ Found $DEVICES device(s)"
echo ""

# Show device info
echo "3️⃣  Device Information:"
adb devices -l | grep "device" | while read line; do
    SERIAL=$(echo $line | awk '{print $1}')
    echo "   Serial: $SERIAL"
    
    MODEL=$(adb -s $SERIAL shell getprop ro.product.model 2>/dev/null | tr -d '\r')
    echo "   Model: $MODEL"
    
    ANDROID=$(adb -s $SERIAL shell getprop ro.build.version.release 2>/dev/null | tr -d '\r')
    echo "   Android: $ANDROID"
    
    SDK=$(adb -s $SERIAL shell getprop ro.build.version.sdk 2>/dev/null | tr -d '\r')
    echo "   SDK Level: $SDK"
done
echo ""

# Check APK
echo "4️⃣  Checking APK..."
if [ -f "apps/TheApp.apk" ]; then
    echo "   ✅ APK found: apps/TheApp.apk"
    
    # Get package info
    echo ""
    echo "   Package Information:"
    PACKAGE=$(aapt dump badging apps/TheApp.apk 2>/dev/null | grep "package: name" | sed "s/.*name='\([^']*\)'.*/\1/")
    ACTIVITY=$(aapt dump badging apps/TheApp.apk 2>/dev/null | grep "launchable-activity" | sed "s/.*name='\([^']*\)'.*/\1/")
    
    echo "   Package: $PACKAGE"
    echo "   Activity: $ACTIVITY"
else
    echo "   ⚠️  No APK found in apps/ folder"
    echo ""
    echo "   Copy your APK:"
    echo "   cp /path/to/your/app.apk apps/"
fi
echo ""

# Optimize device for testing
echo "5️⃣  Optimizing device for testing..."

read -p "   Do you want to optimize device settings? (y/n): " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "   Applying optimizations..."
    
    # Keep screen on
    adb shell settings put system screen_off_timeout 600000
    echo "   ✅ Screen timeout set to 10 minutes"
    
    # Disable animations (optional)
    read -p "   Disable animations for faster testing? (y/n): " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        adb shell settings put global window_animation_scale 0
        adb shell settings put global transition_animation_scale 0
        adb shell settings put global animator_duration_scale 0
        echo "   ✅ Animations disabled"
    fi
fi
echo ""

# Install APK
if [ -f "apps/TheApp.apk" ]; then
    echo "6️⃣  Installing APK..."
    read -p "   Install APK to device? (y/n): " -n 1 -r
    echo ""
    
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        if adb install -r apps/TheApp.apk; then
            echo "   ✅ APK installed successfully!"
        else
            echo "   ⚠️  Installation failed. Trying to uninstall first..."
            adb uninstall $PACKAGE 2>/dev/null
            if adb install apps/TheApp.apk; then
                echo "   ✅ APK installed successfully!"
            else
                echo "   ❌ Installation failed"
            fi
        fi
    fi
    echo ""
fi

# Summary
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                                                                ║"
echo "║              ✅ SETUP COMPLETE! ✅                             ║"
echo "║                                                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""
echo "📋 Next Steps:"
echo ""
echo "   1. Update config/android_config.json with:"
if [ -n "$PACKAGE" ]; then
    echo "      - appPackage: $PACKAGE"
    echo "      - appActivity: $ACTIVITY"
fi
if [ -n "$ANDROID" ]; then
    echo "      - platformVersion: $ANDROID"
fi
if [ -n "$MODEL" ]; then
    echo "      - deviceName: $MODEL"
fi
echo ""
echo "   2. Start Appium (Terminal 1):"
echo "      $ appium"
echo ""
echo "   3. Run test (Terminal 2):"
echo "      $ source .venv/bin/activate"
echo "      $ ./run_tests.sh android"
echo ""
echo "📖 Full guide: REAL_DEVICE_TESTING.md"
echo ""
