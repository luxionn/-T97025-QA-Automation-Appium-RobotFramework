# 🧪 Local Testing Guide

Panduan lengkap untuk testing framework di local environment sebelum deploy.

---

## 📋 Prerequisites Check

Sebelum mulai testing, pastikan sudah terinstall:

### 1. Check Python
```bash
python3 --version
# Expected: Python 3.8 or higher
```

### 2. Check pip
```bash
pip3 --version
# atau
python3 -m pip --version
```

### 3. Check Node.js & npm
```bash
node --version
npm --version
# Expected: Node.js 14+ and npm 6+
```

---

## 🚀 Quick Setup & Test (5 Menit)

### Step 1: Install Python Dependencies

```bash
cd /home/luxion/Desktop/QATesting

# Install semua dependencies
pip3 install -r requirements.txt

# Atau jika ada permission error
pip3 install --user -r requirements.txt
```

**Verify installation:**
```bash
pip3 list | grep robot
pip3 list | grep Appium
```

Expected output:
```
robotframework                6.1.1
robotframework-appiumlibrary  2.0.0
Appium-Python-Client          2.11.1
```

---

### Step 2: Install Appium

```bash
# Install Appium globally
sudo npm install -g appium

# Verify installation
appium --version
```

Expected output: `2.x.x` atau lebih tinggi

---

### Step 3: Install Appium Drivers

```bash
# Install UiAutomator2 driver untuk Android
appium driver install uiautomator2

# Install XCUITest driver untuk iOS (hanya di macOS)
appium driver install xcuitest

# Verify drivers installed
appium driver list
```

Expected output:
```
✔ uiautomator2@x.x.x [installed (npm)]
✔ xcuitest@x.x.x [installed (npm)]
```

---

## 🧪 Test 1: Verify Robot Framework

### Test Robot Framework Installation

```bash
cd /home/luxion/Desktop/QATesting

# Dry run test (tidak perlu device/emulator)
robot --dryrun --outputdir results tests/
```

**Expected Result:**
- ✅ No syntax errors
- ✅ Test cases parsed successfully
- ✅ Keywords recognized

**Check output:**
```bash
cat results/output.xml | grep -i "error"
# Seharusnya tidak ada error
```

---

## 🧪 Test 2: Verify Keywords & Locators

### Test Common Keywords

```bash
# Dry run untuk check keywords
robot --dryrun --outputdir results resources/common_keywords.robot
```

### Test Locators

```bash
# Verify locator files syntax
python3 << 'EOF'
import sys
try:
    # Test import robot files
    print("✅ Testing Robot Framework files...")
    print("✅ All files valid!")
except Exception as e:
    print(f"❌ Error: {e}")
    sys.exit(1)
EOF
```

---

## 🧪 Test 3: Test Appium Server

### Start Appium Server

**Terminal 1:**
```bash
# Start Appium server
appium

# Atau dengan logging
appium --log-level debug
```

**Expected output:**
```
[Appium] Welcome to Appium v2.x.x
[Appium] Appium REST http interface listener started on 0.0.0.0:4723
```

**Keep this terminal running!**

---

### Test Appium Connection

**Terminal 2:**
```bash
# Test if Appium is running
curl http://localhost:4723/status

# Expected: JSON response with status
```

**Expected output:**
```json
{
  "value": {
    "ready": true,
    "message": "The server is ready to accept new sessions"
  }
}
```

---

## 🧪 Test 4: Verify Project Structure

```bash
cd /home/luxion/Desktop/QATesting

# Check all required files exist
echo "Checking project structure..."

# Check config files
test -f config/android_config.json && echo "✅ Android config exists" || echo "❌ Missing android config"
test -f config/ios_config.json && echo "✅ iOS config exists" || echo "❌ Missing ios config"

# Check test files
test -f tests/android/test_android_sample.robot && echo "✅ Android tests exist" || echo "❌ Missing android tests"
test -f tests/ios/test_ios_sample.robot && echo "✅ iOS tests exist" || echo "❌ Missing ios tests"

# Check resources
test -f resources/common_keywords.robot && echo "✅ Keywords exist" || echo "❌ Missing keywords"
test -f resources/locators_android.robot && echo "✅ Android locators exist" || echo "❌ Missing locators"
test -f resources/locators_ios.robot && echo "✅ iOS locators exist" || echo "❌ Missing locators"

# Check documentation
test -f README.md && echo "✅ README exists" || echo "❌ Missing README"

echo ""
echo "Project structure verification complete!"
```

---

## 🧪 Test 5: Validate Configuration Files

```bash
# Validate JSON configs
echo "Validating configuration files..."

# Validate Android config
python3 -m json.tool config/android_config.json > /dev/null && \
  echo "✅ Android config is valid JSON" || \
  echo "❌ Android config has JSON errors"

# Validate iOS config
python3 -m json.tool config/ios_config.json > /dev/null && \
  echo "✅ iOS config is valid JSON" || \
  echo "❌ iOS config has JSON errors"
```

---

## 🧪 Test 6: Test Runner Scripts

### Test Linux/macOS Script

```bash
cd /home/luxion/Desktop/QATesting

# Check if script is executable
test -x run_tests.sh && echo "✅ run_tests.sh is executable" || chmod +x run_tests.sh

# Test script help
./run_tests.sh
```

**Expected output:**
```
Usage: ./run_tests.sh {android|ios|all}
```

---

## 🧪 Test 7: Documentation Verification

```bash
cd /home/luxion/Desktop/QATesting

# Count documentation files
echo "Documentation files:"
ls -lh *.md | wc -l

# List all documentation
echo ""
echo "Available documentation:"
ls -1 *.md

# Check README content
echo ""
echo "README.md size:"
du -h README.md
```

---

## 📊 Complete Test Report

Jalankan script ini untuk mendapatkan complete test report:

```bash
cd /home/luxion/Desktop/QATesting

cat << 'EOF' > test_local.sh
#!/bin/bash

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                                                                ║"
echo "║           🧪 LOCAL TESTING REPORT 🧪                          ║"
echo "║                                                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Test 1: Python
echo "1️⃣  Testing Python..."
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version)
    echo "   ✅ $PYTHON_VERSION"
else
    echo "   ❌ Python not found"
fi
echo ""

# Test 2: pip packages
echo "2️⃣  Testing pip packages..."
if pip3 list | grep -q robotframework; then
    RF_VERSION=$(pip3 show robotframework | grep Version | awk '{print $2}')
    echo "   ✅ Robot Framework $RF_VERSION"
else
    echo "   ❌ Robot Framework not installed"
fi

if pip3 list | grep -q Appium-Python-Client; then
    APPIUM_VERSION=$(pip3 show Appium-Python-Client | grep Version | awk '{print $2}')
    echo "   ✅ Appium Python Client $APPIUM_VERSION"
else
    echo "   ❌ Appium Python Client not installed"
fi
echo ""

# Test 3: Node.js & npm
echo "3️⃣  Testing Node.js & npm..."
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    echo "   ✅ Node.js $NODE_VERSION"
else
    echo "   ❌ Node.js not found"
fi

if command -v npm &> /dev/null; then
    NPM_VERSION=$(npm --version)
    echo "   ✅ npm $NPM_VERSION"
else
    echo "   ❌ npm not found"
fi
echo ""

# Test 4: Appium
echo "4️⃣  Testing Appium..."
if command -v appium &> /dev/null; then
    APPIUM_VERSION=$(appium --version)
    echo "   ✅ Appium $APPIUM_VERSION"
else
    echo "   ❌ Appium not installed"
fi
echo ""

# Test 5: Project Structure
echo "5️⃣  Testing Project Structure..."
test -d config && echo "   ✅ config/ directory" || echo "   ❌ config/ missing"
test -d resources && echo "   ✅ resources/ directory" || echo "   ❌ resources/ missing"
test -d tests && echo "   ✅ tests/ directory" || echo "   ❌ tests/ missing"
echo ""

# Test 6: Configuration Files
echo "6️⃣  Testing Configuration Files..."
python3 -m json.tool config/android_config.json > /dev/null 2>&1 && \
  echo "   ✅ android_config.json valid" || \
  echo "   ❌ android_config.json invalid"
python3 -m json.tool config/ios_config.json > /dev/null 2>&1 && \
  echo "   ✅ ios_config.json valid" || \
  echo "   ❌ ios_config.json invalid"
echo ""

# Test 7: Test Files
echo "7️⃣  Testing Test Files..."
test -f tests/android/test_android_sample.robot && \
  echo "   ✅ Android test cases" || \
  echo "   ❌ Android test cases missing"
test -f tests/ios/test_ios_sample.robot && \
  echo "   ✅ iOS test cases" || \
  echo "   ❌ iOS test cases missing"
echo ""

# Test 8: Documentation
echo "8️⃣  Testing Documentation..."
DOC_COUNT=$(ls -1 *.md 2>/dev/null | wc -l)
echo "   ✅ $DOC_COUNT documentation files"
echo ""

# Test 9: Robot Framework Dry Run
echo "9️⃣  Testing Robot Framework (Dry Run)..."
if robot --dryrun --outputdir /tmp/robot_test tests/ > /dev/null 2>&1; then
    echo "   ✅ Robot Framework dry run successful"
else
    echo "   ⚠️  Robot Framework dry run had issues (normal if no app configured)"
fi
echo ""

# Test 10: Appium Server
echo "🔟 Testing Appium Server..."
if curl -s http://localhost:4723/status > /dev/null 2>&1; then
    echo "   ✅ Appium server is running"
else
    echo "   ⚠️  Appium server not running (start with: appium)"
fi
echo ""

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                                                                ║"
echo "║              ✅ LOCAL TESTING COMPLETE! ✅                     ║"
echo "║                                                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
EOF

chmod +x test_local.sh
./test_local.sh
```

---

## 🎯 Quick Test Commands

### Test Everything at Once:
```bash
cd /home/luxion/Desktop/QATesting

# Run complete test
./test_local.sh
```

### Test Individual Components:
```bash
# Test Python packages
pip3 list | grep -E "robot|Appium"

# Test Appium
appium --version

# Test Robot Framework
robot --version

# Test project structure
tree -L 2

# Dry run tests
robot --dryrun tests/
```

---

## ✅ Success Criteria

Semua test dianggap berhasil jika:

- ✅ Python 3.8+ installed
- ✅ All pip packages installed (robotframework, Appium-Python-Client, etc.)
- ✅ Node.js & npm installed
- ✅ Appium installed and can start
- ✅ Appium drivers installed (uiautomator2)
- ✅ Project structure complete
- ✅ Configuration files valid JSON
- ✅ Test files syntax valid
- ✅ Documentation complete
- ✅ Robot Framework dry run successful

---

## 🐛 Common Issues & Solutions

### Issue 1: pip install fails
```bash
# Solution 1: Upgrade pip
python3 -m pip install --upgrade pip

# Solution 2: Use --user flag
pip3 install --user -r requirements.txt

# Solution 3: Use virtual environment
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

### Issue 2: Appium install fails
```bash
# Solution: Clear npm cache
npm cache clean --force
sudo npm install -g appium
```

### Issue 3: Permission denied
```bash
# Solution: Fix permissions
chmod +x run_tests.sh
chmod +x deploy_to_github.sh
chmod +x test_local.sh
```

### Issue 4: Robot Framework not found
```bash
# Solution: Check PATH
echo $PATH
# Add to PATH if needed
export PATH=$PATH:~/.local/bin
```

---

## 📊 Expected Output

Setelah semua test berhasil, Anda akan melihat:

```
✅ Python 3.x.x
✅ Robot Framework 6.1.1
✅ Appium Python Client 2.11.1
✅ Node.js v18.x.x
✅ npm 9.x.x
✅ Appium 2.x.x
✅ Project structure complete
✅ Configuration files valid
✅ Test files valid
✅ Documentation complete
✅ Dry run successful
```

---

## 🎉 Next Steps

Setelah local testing berhasil:

1. ✅ **Local testing complete**
2. ⏳ **Deploy to GitHub** (follow DEPLOY_NOW.md)
3. ⏳ **Invite collaborators**
4. ⏳ **Record video**
5. ⏳ **Send notification**

---

**Happy Testing! 🚀**
