# 📱 Testing dengan Smartphone Real - Panduan Lengkap

Panduan step-by-step untuk testing aplikasi Android dengan smartphone real Anda.

---

## 🎯 Prerequisites

- ✅ Smartphone Android (Android 5.0+)
- ✅ Kabel USB
- ✅ APK aplikasi yang akan ditest
- ✅ Appium Server terinstall
- ✅ ADB (Android Debug Bridge) terinstall

---

## 📱 STEP 1: Setup Smartphone

### A. Enable Developer Options

1. Buka **Settings** > **About Phone**
2. Cari **Build Number**
3. Tap **Build Number** 7 kali berturut-turut
4. Akan muncul notifikasi "You are now a developer!"

### B. Enable USB Debugging

1. Kembali ke **Settings**
2. Buka **Developer Options** (atau **System** > **Developer Options**)
3. Enable **USB Debugging**
4. Enable **Install via USB** (jika ada)
5. Enable **USB Debugging (Security Settings)** (jika ada)

### C. Connect Smartphone ke Komputer

1. Colokkan smartphone ke komputer via USB
2. Di smartphone, pilih mode **File Transfer (MTP)** atau **PTP**
3. Akan muncul popup "Allow USB Debugging?" - Tap **OK/Allow**
4. Centang "Always allow from this computer" (optional)

---

## 🔍 STEP 2: Verify Connection

### A. Check ADB Connection

```bash
# Check if device is connected
adb devices

# Expected output:
# List of devices attached
# ABC123456789    device
```

**Jika tidak muncul device:**
```bash
# Restart ADB server
adb kill-server
adb start-server
adb devices
```

### B. Get Device Info

```bash
# Get device name
adb shell getprop ro.product.model

# Get Android version
adb shell getprop ro.build.version.release

# Get device serial
adb get-serialno
```

---

## 📦 STEP 3: Prepare APK

### A. Copy APK ke Project

```bash
# Jika APK ada di smartphone, pull ke komputer
adb pull /sdcard/Download/YourApp.apk apps/YourApp.apk

# Atau copy manual ke folder apps/
cp /path/to/your/app.apk /home/luxion/Desktop/QATesting/apps/
```

### B. Get APK Package Info

```bash
# Get package name and main activity
aapt dump badging apps/YourApp.apk | grep -E "package:|launchable-activity"

# Output example:
# package: name='com.example.app' versionCode='1'
# launchable-activity: name='com.example.app.MainActivity'
```

---

## ⚙️ STEP 4: Update Configuration

Edit `config/android_config.json`:

```json
{
  "platformName": "Android",
  "platformVersion": "13.0",
  "deviceName": "Your Phone Model",
  "automationName": "UiAutomator2",
  "app": "/home/luxion/Desktop/QATesting/apps/YourApp.apk",
  "appPackage": "com.example.app",
  "appActivity": ".MainActivity",
  "noReset": false,
  "fullReset": false,
  "newCommandTimeout": 300,
  "autoGrantPermissions": true,
  "autoAcceptAlerts": true
}
```

**Update:**
- `platformVersion`: Sesuaikan dengan Android version smartphone Anda
- `deviceName`: Nama smartphone Anda
- `app`: Path ke APK Anda
- `appPackage`: Package name dari APK
- `appActivity`: Main activity dari APK

---

## 🚀 STEP 5: Run Test

### Terminal 1 - Start Appium Server:

```bash
appium

# Atau dengan logging
appium --log-level debug
```

**Expected output:**
```
[Appium] Welcome to Appium v3.0.2
[Appium] Appium REST http interface listener started on 0.0.0.0:4723
```

### Terminal 2 - Run Test:

```bash
cd /home/luxion/Desktop/QATesting
source .venv/bin/activate

# Run Android tests
./run_tests.sh android

# Atau manual
robot --outputdir results/android tests/android/
```

---

## 🎬 STEP 6: Watch Test Execution

Saat test berjalan, Anda akan melihat:
1. ✅ APK terinstall di smartphone
2. ✅ Aplikasi terbuka otomatis
3. ✅ Test actions dijalankan (tap, swipe, input text)
4. ✅ Screenshots diambil
5. ✅ Aplikasi tertutup setelah test selesai

**JANGAN sentuh smartphone saat test berjalan!**

---

## 📊 STEP 7: View Results

```bash
# Open test report
xdg-open results/android/report.html

# View log
xdg-open results/android/log.html

# View screenshots
ls -lh screenshots/
```

---

## 🔧 Troubleshooting

### Issue 1: Device Not Detected

**Problem:** `adb devices` tidak menampilkan device

**Solution:**
```bash
# 1. Check USB cable (gunakan kabel data, bukan charging only)
# 2. Restart ADB
adb kill-server
adb start-server
adb devices

# 3. Check USB mode di smartphone (pilih File Transfer/MTP)
# 4. Revoke USB debugging authorization di smartphone
#    Settings > Developer Options > Revoke USB Debugging Authorizations
#    Lalu colok ulang dan allow lagi
```

### Issue 2: Unauthorized Device

**Problem:** Device muncul tapi status "unauthorized"

**Solution:**
```bash
# 1. Di smartphone, tap "Allow" pada popup USB Debugging
# 2. Centang "Always allow from this computer"
# 3. Jika tidak muncul popup, cabut dan colok ulang USB
```

### Issue 3: App Installation Failed

**Problem:** APK gagal terinstall

**Solution:**
```bash
# 1. Install manual dulu
adb install -r apps/YourApp.apk

# 2. Check if app already installed
adb shell pm list packages | grep com.example.app

# 3. Uninstall old version
adb uninstall com.example.app

# 4. Install again
adb install apps/YourApp.apk
```

### Issue 4: Element Not Found

**Problem:** Test gagal karena element tidak ditemukan

**Solution:**
```bash
# 1. Use Appium Inspector untuk find correct locators
# 2. Increase timeout di test
# 3. Add wait conditions
```

### Issue 5: Permission Denied

**Problem:** App meminta permission saat test

**Solution:**
```json
// Update config dengan:
{
  "autoGrantPermissions": true,
  "autoAcceptAlerts": true
}
```

---

## 💡 Tips & Best Practices

### 1. Keep Screen On
```bash
# Prevent screen from sleeping during test
adb shell settings put system screen_off_timeout 600000
```

### 2. Disable Animations (Optional - untuk test lebih cepat)
```bash
adb shell settings put global window_animation_scale 0
adb shell settings put global transition_animation_scale 0
adb shell settings put global animator_duration_scale 0
```

### 3. Clear App Data Before Test
```bash
adb shell pm clear com.example.app
```

### 4. Take Screenshot Manually
```bash
adb shell screencap -p /sdcard/screenshot.png
adb pull /sdcard/screenshot.png
```

### 5. View Logcat
```bash
# View real-time logs
adb logcat | grep com.example.app

# Clear logs
adb logcat -c
```

---

## 🎯 Quick Commands Cheat Sheet

```bash
# Device Management
adb devices                          # List connected devices
adb shell getprop ro.product.model   # Get device model
adb shell getprop ro.build.version.release  # Get Android version

# App Management
adb install app.apk                  # Install app
adb install -r app.apk               # Reinstall app
adb uninstall com.example.app        # Uninstall app
adb shell pm list packages           # List all packages
adb shell pm clear com.example.app   # Clear app data

# File Transfer
adb push local.file /sdcard/         # Copy file to device
adb pull /sdcard/file.txt .          # Copy file from device

# Screen & Input
adb shell screencap -p /sdcard/screen.png  # Take screenshot
adb shell input text "Hello"         # Input text
adb shell input tap 500 1000         # Tap at coordinates

# Logs
adb logcat                           # View logs
adb logcat -c                        # Clear logs
adb logcat | grep MyApp              # Filter logs

# System
adb reboot                           # Reboot device
adb shell pm disable-user --user 0 com.android.vending  # Disable Play Store
```

---

## 📱 Example Test Workflow

```bash
# 1. Connect smartphone
adb devices

# 2. Copy APK (if needed)
cp ~/Downloads/MyApp.apk apps/

# 3. Get package info
aapt dump badging apps/MyApp.apk | grep package

# 4. Update config/android_config.json

# 5. Start Appium (Terminal 1)
appium

# 6. Run test (Terminal 2)
source .venv/bin/activate
./run_tests.sh android

# 7. View results
xdg-open results/android/report.html
```

---

## 🎬 Video Recording (Optional)

```bash
# Start recording
adb shell screenrecord /sdcard/test_recording.mp4

# Stop recording (Ctrl+C after test done)
# Pull video
adb pull /sdcard/test_recording.mp4
```

---

## 🔗 Useful Resources

- [ADB Commands](https://developer.android.com/studio/command-line/adb)
- [Appium Desired Capabilities](http://appium.io/docs/en/writing-running-appium/caps/)
- [UiAutomator2 Driver](https://github.com/appium/appium-uiautomator2-driver)

---

## ✅ Checklist

Sebelum run test, pastikan:

- [ ] USB Debugging enabled
- [ ] Device connected (`adb devices` shows device)
- [ ] APK ready di folder `apps/`
- [ ] `config/android_config.json` updated
- [ ] Appium server running
- [ ] Virtual environment activated
- [ ] Screen unlocked & stay awake

---

**Happy Testing with Real Device! 📱🚀**
