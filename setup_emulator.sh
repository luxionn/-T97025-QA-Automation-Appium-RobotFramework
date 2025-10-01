#!/bin/bash

# Android Emulator Setup Helper Script

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                                                                ║"
echo "║        📱 Android Emulator Setup Helper 📱                    ║"
echo "║                                                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Check Android SDK
echo "1️⃣  Checking Android SDK..."
if [ -z "$ANDROID_HOME" ]; then
    echo "   ❌ ANDROID_HOME not set!"
    echo "   Please install Android Studio and set ANDROID_HOME"
    echo "   Example: export ANDROID_HOME=\$HOME/Android/Sdk"
    exit 1
fi
echo "   ✅ ANDROID_HOME: $ANDROID_HOME"
echo ""

# Check emulator command
echo "2️⃣  Checking emulator command..."
if ! command -v emulator &> /dev/null; then
    echo "   ⚠️  Emulator command not in PATH"
    echo "   Adding to PATH..."
    export PATH=$PATH:$ANDROID_HOME/emulator:$ANDROID_HOME/tools:$ANDROID_HOME/platform-tools
fi

if command -v emulator &> /dev/null; then
    echo "   ✅ Emulator command available"
else
    echo "   ❌ Emulator not found!"
    echo "   Please install Android SDK Platform-Tools"
    exit 1
fi
echo ""

# List available AVDs
echo "3️⃣  Checking available emulators..."
AVDS=$(emulator -list-avds)

if [ -z "$AVDS" ]; then
    echo "   ⚠️  No emulators found!"
    echo ""
    echo "   Please create an emulator:"
    echo "   1. Open Android Studio"
    echo "   2. Tools > Device Manager"
    echo "   3. Create Device"
    echo "   4. Recommended: Pixel 5, API 33 (Android 13)"
    echo ""
    exit 1
fi

echo "   ✅ Available emulators:"
echo "$AVDS" | while read avd; do
    echo "      - $avd"
done
echo ""

# Select emulator
echo "4️⃣  Select emulator to start:"
select AVD_NAME in $AVDS "Cancel"; do
    if [ "$AVD_NAME" = "Cancel" ]; then
        echo "   Cancelled"
        exit 0
    elif [ -n "$AVD_NAME" ]; then
        break
    fi
done
echo ""

# Check if emulator already running
echo "5️⃣  Checking running emulators..."
RUNNING=$(adb devices | grep "emulator" | wc -l)

if [ "$RUNNING" -gt 0 ]; then
    echo "   ⚠️  Emulator already running:"
    adb devices | grep "emulator"
    echo ""
    read -p "   Kill existing emulator? (y/n): " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        adb devices | grep "emulator" | awk '{print $1}' | while read device; do
            echo "   Killing $device..."
            adb -s $device emu kill
        done
        sleep 2
    fi
fi
echo ""

# Start emulator
echo "6️⃣  Starting emulator: $AVD_NAME"
echo "   This may take 2-5 minutes on first boot..."
echo ""

# Start emulator in background
nohup emulator -avd "$AVD_NAME" -gpu host -no-snapshot-load > /tmp/emulator.log 2>&1 &
EMULATOR_PID=$!

echo "   Emulator PID: $EMULATOR_PID"
echo "   Waiting for device to boot..."

# Wait for device
timeout 300 adb wait-for-device

if [ $? -eq 0 ]; then
    echo "   ✅ Device detected!"
else
    echo "   ❌ Timeout waiting for device"
    exit 1
fi

# Wait for boot complete
echo "   Waiting for boot to complete..."
BOOT_COMPLETE=""
for i in {1..60}; do
    BOOT_COMPLETE=$(adb shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')
    if [ "$BOOT_COMPLETE" = "1" ]; then
        break
    fi
    sleep 2
    echo -n "."
done
echo ""

if [ "$BOOT_COMPLETE" = "1" ]; then
    echo "   ✅ Boot complete!"
else
    echo "   ⚠️  Boot may not be complete, but continuing..."
fi
echo ""

# Get device info
echo "7️⃣  Device Information:"
DEVICE=$(adb devices | grep "emulator" | awk '{print $1}' | head -1)
MODEL=$(adb -s $DEVICE shell getprop ro.product.model 2>/dev/null | tr -d '\r')
ANDROID=$(adb -s $DEVICE shell getprop ro.build.version.release 2>/dev/null | tr -d '\r')
SDK=$(adb -s $DEVICE shell getprop ro.build.version.sdk 2>/dev/null | tr -d '\r')

echo "   Device: $DEVICE"
echo "   Model: $MODEL"
echo "   Android: $ANDROID"
echo "   SDK Level: $SDK"
echo ""

# Optimize for testing
echo "8️⃣  Optimizing emulator for testing..."
read -p "   Disable animations for faster testing? (y/n): " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    adb shell settings put global window_animation_scale 0
    adb shell settings put global transition_animation_scale 0
    adb shell settings put global animator_duration_scale 0
    echo "   ✅ Animations disabled"
fi
echo ""

# Install APK
if [ -f "apps/TheApp.apk" ]; then
    echo "9️⃣  Installing TheApp.apk..."
    read -p "   Install APK to emulator? (y/n): " -n 1 -r
    echo ""
    
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        if adb install -r apps/TheApp.apk; then
            echo "   ✅ APK installed successfully!"
        else
            echo "   ⚠️  Installation failed, but continuing..."
        fi
    fi
    echo ""
fi

# Summary
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                                                                ║"
echo "║              ✅ EMULATOR READY! ✅                             ║"
echo "║                                                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""
echo "📋 Next Steps:"
echo ""
echo "   1. Start Appium (Terminal 1):"
echo "      $ appium"
echo ""
echo "   2. Run tests (Terminal 2):"
echo "      $ source .venv/bin/activate"
echo "      $ robot --outputdir results/android tests/android/test_theapp.robot"
echo ""
echo "📱 Emulator Info:"
echo "   Device: $DEVICE"
echo "   Model: $MODEL"
echo "   Android: $ANDROID"
echo ""
echo "🛑 To stop emulator:"
echo "   $ adb -s $DEVICE emu kill"
echo ""
echo "📖 Full guide: EMULATOR_TESTING.md"
echo ""
