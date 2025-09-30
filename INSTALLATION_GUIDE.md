# 📖 Installation Guide - Step by Step

Panduan lengkap untuk instalasi dan konfigurasi QA Automation Framework.

---

## 🖥️ System Requirements

### Minimum Requirements:
- **OS**: Windows 10/11, macOS 11+, atau Linux (Ubuntu 20.04+)
- **RAM**: 8 GB (16 GB recommended)
- **Storage**: 10 GB free space
- **Processor**: Intel i5 atau equivalent

---

## 📋 Step-by-Step Installation

### 1️⃣ Install Python 3.8+

#### Windows:
```bash
# Download dari python.org
# Atau gunakan chocolatey:
choco install python

# Verify
python --version
```

#### macOS:
```bash
# Gunakan Homebrew
brew install python@3.11

# Verify
python3 --version
```

#### Linux:
```bash
sudo apt update
sudo apt install python3 python3-pip

# Verify
python3 --version
```

---

### 2️⃣ Install Node.js & npm

#### Windows:
```bash
# Download dari nodejs.org
# Atau gunakan chocolatey:
choco install nodejs

# Verify
node --version
npm --version
```

#### macOS:
```bash
brew install node

# Verify
node --version
npm --version
```

#### Linux:
```bash
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs

# Verify
node --version
npm --version
```

---

### 3️⃣ Install Java JDK (untuk Android)

#### Windows:
```bash
# Download JDK 11 dari Oracle atau OpenJDK
# Set JAVA_HOME environment variable

# Verify
java -version
```

#### macOS:
```bash
brew install openjdk@11

# Set JAVA_HOME di ~/.zshrc atau ~/.bash_profile
export JAVA_HOME=$(/usr/libexec/java_home -v 11)

# Verify
java -version
```

#### Linux:
```bash
sudo apt install openjdk-11-jdk

# Set JAVA_HOME di ~/.bashrc
export JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64

# Verify
java -version
```

---

### 4️⃣ Install Android SDK

#### Option A: Install Android Studio (Recommended)
1. Download Android Studio dari [developer.android.com](https://developer.android.com/studio)
2. Install dan buka Android Studio
3. Go to: **Tools > SDK Manager**
4. Install:
   - Android SDK Platform (API 33 atau latest)
   - Android SDK Build-Tools
   - Android SDK Platform-Tools
   - Android Emulator

#### Option B: Install Command Line Tools Only
```bash
# Download command line tools
# Extract dan set ANDROID_HOME

# Linux/macOS
export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/tools:$ANDROID_HOME/platform-tools

# Windows (System Environment Variables)
ANDROID_HOME=C:\Users\YourName\AppData\Local\Android\Sdk
PATH=%PATH%;%ANDROID_HOME%\tools;%ANDROID_HOME%\platform-tools
```

#### Verify Android Setup:
```bash
adb --version
```

---

### 5️⃣ Install Xcode (macOS only - untuk iOS)

```bash
# Install dari App Store atau:
xcode-select --install

# Install Command Line Tools
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer

# Verify
xcodebuild -version
```

---

### 6️⃣ Clone Repository & Setup Project

```bash
# Clone repository
git clone <repository-url>
cd QATesting

# Create virtual environment (recommended)
python -m venv venv

# Activate virtual environment
# Windows:
venv\Scripts\activate
# macOS/Linux:
source venv/bin/activate

# Install Python dependencies
pip install -r requirements.txt
```

---

### 7️⃣ Install Appium

```bash
# Install Appium globally
npm install -g appium

# Verify installation
appium -v
```

---

### 8️⃣ Install Appium Drivers

```bash
# Install UiAutomator2 driver (Android)
appium driver install uiautomator2

# Install XCUITest driver (iOS - macOS only)
appium driver install xcuitest

# Verify drivers
appium driver list
```

---

### 9️⃣ Install Appium Inspector (Optional - untuk debugging)

1. Download dari [GitHub Releases](https://github.com/appium/appium-inspector/releases)
2. Install sesuai OS Anda
3. Gunakan untuk inspect element aplikasi mobile

---

### 🔟 Verify Complete Installation

```bash
# Check Python
python --version

# Check pip packages
pip list | grep robot

# Check Node & npm
node --version
npm --version

# Check Appium
appium -v

# Check Appium drivers
appium driver list

# Check Java
java -version

# Check Android tools (jika testing Android)
adb --version

# Check Xcode (jika testing iOS di macOS)
xcodebuild -version
```

---

## 🎯 Setup Android Emulator

### Create AVD (Android Virtual Device):

#### Via Android Studio:
1. Open Android Studio
2. Go to: **Tools > Device Manager**
3. Click **Create Device**
4. Select device (e.g., Pixel 6)
5. Select system image (e.g., API 33)
6. Finish setup

#### Via Command Line:
```bash
# List available system images
sdkmanager --list

# Create AVD
avdmanager create avd -n TestDevice -k "system-images;android-33;google_apis;x86_64"

# List AVDs
avdmanager list avd

# Start emulator
emulator -avd TestDevice
```

---

## 🎯 Setup iOS Simulator (macOS only)

```bash
# List available simulators
xcrun simctl list devices

# Create new simulator
xcrun simctl create "iPhone 14 Test" "iPhone 14" "iOS16.0"

# Boot simulator
xcrun simctl boot "iPhone 14 Test"

# Open Simulator app
open -a Simulator
```

---

## ✅ Test Your Setup

### 1. Start Appium Server:
```bash
appium
```

### 2. In another terminal, run sample test:
```bash
# Activate virtual environment first
source venv/bin/activate  # macOS/Linux
# or
venv\Scripts\activate  # Windows

# Run test
robot --outputdir results tests/android/test_android_sample.robot
```

---

## 🐛 Common Installation Issues

### Issue 1: Python not found
**Solution:**
- Make sure Python is added to PATH
- Restart terminal after installation

### Issue 2: pip install fails
**Solution:**
```bash
# Upgrade pip
python -m pip install --upgrade pip

# Install with --user flag
pip install --user -r requirements.txt
```

### Issue 3: Appium driver install fails
**Solution:**
```bash
# Clear npm cache
npm cache clean --force

# Reinstall Appium
npm uninstall -g appium
npm install -g appium
```

### Issue 4: Android SDK not found
**Solution:**
- Set ANDROID_HOME environment variable correctly
- Add platform-tools to PATH
- Restart terminal

### Issue 5: Permission denied (Linux/macOS)
**Solution:**
```bash
# Fix npm permissions
sudo chown -R $USER /usr/local/lib/node_modules

# Or use nvm (Node Version Manager)
```

---

## 📞 Need Help?

Jika mengalami kesulitan saat instalasi:
1. Check error message dengan teliti
2. Pastikan semua prerequisites sudah terinstall
3. Verify environment variables sudah di-set dengan benar
4. Restart terminal setelah instalasi

---

**Installation Complete! Ready to start testing! 🚀**
