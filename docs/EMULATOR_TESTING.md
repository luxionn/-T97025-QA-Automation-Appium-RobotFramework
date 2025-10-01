# 📱 Testing dengan Android Emulator - Panduan Lengkap

Panduan step-by-step untuk menjalankan test dengan Android Emulator.

---

## 🎯 Prerequisites

- ✅ Android Studio installed
- ✅ Android SDK installed
- ✅ ANDROID_HOME environment variable set
- ✅ Appium Server installed
- ✅ Virtual environment dengan dependencies

---

## 📱 STEP 1: Setup Android Emulator

### A. Buka Android Studio

```bash
# Launch Android Studio
android-studio
```

### B. Create Virtual Device

1. Buka **Tools** > **Device Manager** (atau **AVD Manager**)
2. Click **Create Device**
3. Pilih device (recommended: **Pixel 5** atau **Pixel 6**)
4. Click **Next**

### C. Select System Image

1. Pilih **API Level** (recommended: **API 33 - Android 13** atau **API 30 - Android 11**)
2. Download system image jika belum ada
3. Click **Next**

### D. Configure AVD

1. **AVD Name**: `Pixel_5_API_33` (atau nama lain)
2. **Startup orientation**: Portrait
3. **Graphics**: Automatic (atau Hardware - GLES 2.0)
4. Click **Finish**

---

## 🚀 STEP 2: Start Emulator

### Option A - Via Android Studio:

1. Buka **Device Manager**
2. Click **Play button** (▶) pada emulator yang dibuat
3. Wait emulator to boot (2-5 minutes first time)

### Option B - Via Command Line:

```bash
# List available emulators
emulator -list-avds

# Start specific emulator
emulator -avd Pixel_5_API_33 &

# Or with GPU acceleration
emulator -avd Pixel_5_API_33 -gpu host &
```

### Verify Emulator Running:

```bash
# Check connected devices
adb devices

# Expected output:
# List of devices attached
# emulator-5554    device
```

---

## ⚙️ STEP 3: Update Test Configuration

### Option A - Update config file:

Edit `config/android_config.json`:

```json
{
  "platformName": "Android",
  "platformVersion": "13.0",
  "deviceName": "emulator-5554",
  "automationName": "UiAutomator2",
  "app": "/home/luxion/Desktop/QATesting/apps/TheApp.apk",
  "appPackage": "com.appiumpro.the_app",
  "appActivity": ".MainActivity",
  "autoGrantPermissions": true,
  "noReset": false,
  "fullReset": false,
  "newCommandTimeout": 300
}
```

### Option B - No changes needed!

Test sudah otomatis detect emulator jika hanya 1 device connected.

---

## 🧪 STEP 4: Run Tests

### Terminal 1 - Start Appium:

```bash
appium
```

### Terminal 2 - Run Tests:

```bash
cd /home/luxion/Desktop/QATesting
source .venv/bin/activate

# Run TheApp tests
robot --outputdir results/android tests/android/test_theapp.robot

# Or run specific test
robot --test "TC001*" --outputdir results/android tests/android/test_theapp.robot
```

---

## 📊 STEP 5: Monitor Test Execution

Saat test berjalan, Anda akan melihat di emulator:
1. ✅ APK terinstall otomatis
2. ✅ App terbuka
3. ✅ Test actions dijalankan (click, input, swipe)
4. ✅ Screenshots diambil
5. ✅ App tertutup setelah test selesai

**JANGAN close emulator saat test berjalan!**

---

## 🔧 Troubleshooting

### Issue 1: Emulator Not Detected

**Problem:** `adb devices` tidak menampilkan emulator

**Solution:**
```bash
# Restart ADB
adb kill-server
adb start-server
adb devices

# Check emulator status
adb -s emulator-5554 shell getprop ro.build.version.release
```

### Issue 2: Emulator Slow

**Problem:** Emulator sangat lambat

**Solution:**
```bash
# Enable hardware acceleration
# 1. Check if KVM enabled (Linux)
kvm-ok

# 2. Start emulator with GPU acceleration
emulator -avd Pixel_5_API_33 -gpu host -no-snapshot-load

# 3. Allocate more RAM in AVD settings (4GB recommended)
```

### Issue 3: App Installation Failed

**Problem:** APK gagal terinstall di emulator

**Solution:**
```bash
# Install manually first
adb -s emulator-5554 install apps/TheApp.apk

# Check if installed
adb -s emulator-5554 shell pm list packages | grep appiumpro

# Uninstall if needed
adb -s emulator-5554 uninstall com.appiumpro.the_app
```

### Issue 4: Emulator Offline

**Problem:** Emulator status "offline"

**Solution:**
```bash
# Restart emulator
adb -s emulator-5554 reboot

# Or close and start again
adb -s emulator-5554 emu kill
emulator -avd Pixel_5_API_33 &
```

### Issue 5: Multiple Emulators Running

**Problem:** Multiple emulators detected

**Solution:**
```bash
# List all devices
adb devices

# Specify device in test
# Update android_config.json with specific device:
# "deviceName": "emulator-5554"

# Or kill other emulators
adb -s emulator-5556 emu kill
```

---

## 💡 Tips & Best Practices

### 1. Emulator Performance

```bash
# Recommended emulator settings:
# - RAM: 4GB
# - Internal Storage: 2GB
# - SD Card: 512MB
# - Graphics: Hardware - GLES 2.0
# - Multi-Core CPU: 4 cores
```

### 2. Keep Emulator Running

```bash
# Don't close emulator between test runs
# Faster test execution
# No boot time overhead
```

### 3. Disable Animations (Faster Tests)

```bash
# Disable animations in emulator
adb shell settings put global window_animation_scale 0
adb shell settings put global transition_animation_scale 0
adb shell settings put global animator_duration_scale 0
```

### 4. Snapshot for Quick Boot

```bash
# Create snapshot after first boot
# In AVD Manager: Edit > Show Advanced Settings > Enable "Quick Boot"
# Next boot will be much faster (10-20 seconds)
```

### 5. Wipe Data if Needed

```bash
# Wipe emulator data (fresh start)
emulator -avd Pixel_5_API_33 -wipe-data
```

---

## 🎬 Quick Commands Cheat Sheet

```bash
# List emulators
emulator -list-avds

# Start emulator
emulator -avd Pixel_5_API_33 &

# Check devices
adb devices

# Get emulator info
adb -s emulator-5554 shell getprop ro.product.model
adb -s emulator-5554 shell getprop ro.build.version.release

# Install APK
adb -s emulator-5554 install apps/TheApp.apk

# Uninstall app
adb -s emulator-5554 uninstall com.appiumpro.the_app

# Take screenshot
adb -s emulator-5554 shell screencap -p /sdcard/screen.png
adb -s emulator-5554 pull /sdcard/screen.png

# Restart emulator
adb -s emulator-5554 reboot

# Kill emulator
adb -s emulator-5554 emu kill

# Disable animations
adb shell settings put global window_animation_scale 0
adb shell settings put global transition_animation_scale 0
adb shell settings put global animator_duration_scale 0

# View logs
adb -s emulator-5554 logcat | grep appiumpro
```

---

## 📋 Complete Test Workflow

```bash
# 1. Start emulator
emulator -avd Pixel_5_API_33 &

# 2. Wait for boot (check with adb)
adb wait-for-device
adb devices

# 3. Disable animations (optional, for faster tests)
adb shell settings put global window_animation_scale 0
adb shell settings put global transition_animation_scale 0
adb shell settings put global animator_duration_scale 0

# 4. Start Appium (Terminal 1)
appium

# 5. Run tests (Terminal 2)
cd /home/luxion/Desktop/QATesting
source .venv/bin/activate
robot --outputdir results/android tests/android/test_theapp.robot

# 6. View results
xdg-open results/android/report.html
```

---

## 🆚 Emulator vs Real Device

| Aspect | Emulator | Real Device |
|--------|----------|-------------|
| **Setup** | Easy, no hardware needed | Need physical device + USB |
| **Speed** | Slower (depends on PC) | Faster |
| **Sensors** | Simulated | Real (GPS, accelerometer) |
| **Network** | Simulated | Real network conditions |
| **Battery** | N/A | Real battery drain |
| **Cost** | Free | Need device |
| **CI/CD** | Easy to automate | Harder to setup |
| **Debugging** | Easy access | Need USB debugging |

**Recommendation:**
- **Development & CI/CD**: Use Emulator
- **Final Testing**: Use Real Device
- **Best Practice**: Test on both!

---

## 🎯 Recommended Emulator Configurations

### For Testing (Fast):
```
Device: Pixel 5
API Level: 33 (Android 13)
RAM: 4GB
Internal Storage: 2GB
Graphics: Hardware - GLES 2.0
```

### For Compatibility Testing:
```
Create multiple emulators:
1. Pixel_5_API_33 (Android 13)
2. Pixel_4_API_30 (Android 11)
3. Pixel_3_API_28 (Android 9)
```

---

## 🔗 Useful Resources

- [Android Emulator Documentation](https://developer.android.com/studio/run/emulator)
- [ADB Commands](https://developer.android.com/studio/command-line/adb)
- [Appium Android Setup](http://appium.io/docs/en/drivers/android-uiautomator2/)

---

**Happy Testing with Emulator! 📱🚀**
