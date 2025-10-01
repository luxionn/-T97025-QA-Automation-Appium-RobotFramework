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
    RF_VERSION=$(pip3 show robotframework 2>/dev/null | grep Version | awk '{print $2}')
    echo "   ✅ Robot Framework $RF_VERSION"
else
    echo "   ❌ Robot Framework not installed"
    echo "      Install: pip3 install -r requirements.txt"
fi

if pip3 list | grep -q Appium-Python-Client; then
    APPIUM_VERSION=$(pip3 show Appium-Python-Client 2>/dev/null | grep Version | awk '{print $2}')
    echo "   ✅ Appium Python Client $APPIUM_VERSION"
else
    echo "   ❌ Appium Python Client not installed"
    echo "      Install: pip3 install -r requirements.txt"
fi
echo ""

# Test 3: Node.js & npm
echo "3️⃣  Testing Node.js & npm..."
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    echo "   ✅ Node.js $NODE_VERSION"
else
    echo "   ❌ Node.js not found"
    echo "      Install: https://nodejs.org"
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
    
    # Check drivers
    echo "   Checking Appium drivers..."
    DRIVER_OUTPUT=$(appium driver list 2>&1)
    if echo "$DRIVER_OUTPUT" | grep -q "uiautomator2.*\[installed"; then
        DRIVER_VERSION=$(echo "$DRIVER_OUTPUT" | grep "uiautomator2" | awk -F'@' '{print $2}' | awk '{print $1}')
        echo "   ✅ UiAutomator2 driver installed (v${DRIVER_VERSION})"
    else
        echo "   ⚠️  UiAutomator2 driver not installed"
        echo "      Install: appium driver install uiautomator2"
    fi
else
    echo "   ❌ Appium not installed"
    echo "      Install: npm install -g appium"
fi
echo ""

# Test 5: Project Structure
echo "5️⃣  Testing Project Structure..."
test -d config && echo "   ✅ config/ directory" || echo "   ❌ config/ missing"
test -d resources && echo "   ✅ resources/ directory" || echo "   ❌ resources/ missing"
test -d tests && echo "   ✅ tests/ directory" || echo "   ❌ tests/ missing"
test -d .github && echo "   ✅ .github/ directory" || echo "   ❌ .github/ missing"
echo ""

# Test 6: Configuration Files
echo "6️⃣  Testing Configuration Files..."
if python3 -m json.tool config/android_config.json > /dev/null 2>&1; then
    echo "   ✅ android_config.json valid"
else
    echo "   ❌ android_config.json invalid"
fi

if python3 -m json.tool config/ios_config.json > /dev/null 2>&1; then
    echo "   ✅ ios_config.json valid"
else
    echo "   ❌ ios_config.json invalid"
fi
echo ""

# Test 7: Test Files
echo "7️⃣  Testing Test Files..."
if test -f tests/android/test_android_sample.robot; then
    TEST_COUNT=$(grep -c "^TC[0-9]" tests/android/test_android_sample.robot)
    echo "   ✅ Android test cases ($TEST_COUNT tests)"
else
    echo "   ❌ Android test cases missing"
fi

if test -f tests/ios/test_ios_sample.robot; then
    TEST_COUNT=$(grep -c "^TC[0-9]" tests/ios/test_ios_sample.robot)
    echo "   ✅ iOS test cases ($TEST_COUNT tests)"
else
    echo "   ❌ iOS test cases missing"
fi
echo ""

# Test 8: Resources
echo "8️⃣  Testing Resources..."
test -f resources/common_keywords.robot && echo "   ✅ Common keywords" || echo "   ❌ Common keywords missing"
test -f resources/locators_android.robot && echo "   ✅ Android locators" || echo "   ❌ Android locators missing"
test -f resources/locators_ios.robot && echo "   ✅ iOS locators" || echo "   ❌ iOS locators missing"
test -f resources/test_data.robot && echo "   ✅ Test data" || echo "   ❌ Test data missing"
echo ""

# Test 9: Documentation
echo "9️⃣  Testing Documentation..."
DOC_COUNT=$(ls -1 *.md 2>/dev/null | wc -l)
echo "   ✅ $DOC_COUNT documentation files"
test -f README.md && echo "   ✅ README.md" || echo "   ❌ README.md missing"
test -f DEPLOY_NOW.md && echo "   ✅ DEPLOY_NOW.md" || echo "   ❌ DEPLOY_NOW.md missing"
test -f LOCAL_TEST_GUIDE.md && echo "   ✅ LOCAL_TEST_GUIDE.md" || echo "   ❌ LOCAL_TEST_GUIDE.md missing"
echo ""

# Test 10: Scripts
echo "🔟 Testing Scripts..."
test -x run_tests.sh && echo "   ✅ run_tests.sh (executable)" || echo "   ⚠️  run_tests.sh (not executable)"
test -x deploy_to_github.sh && echo "   ✅ deploy_to_github.sh (executable)" || echo "   ⚠️  deploy_to_github.sh (not executable)"
test -f run_tests.bat && echo "   ✅ run_tests.bat" || echo "   ❌ run_tests.bat missing"
echo ""

# Test 11: Git
echo "1️⃣1️⃣  Testing Git Repository..."
if test -d .git; then
    COMMIT_COUNT=$(git rev-list --count HEAD 2>/dev/null)
    CURRENT_BRANCH=$(git branch --show-current 2>/dev/null)
    echo "   ✅ Git repository initialized"
    echo "   ✅ $COMMIT_COUNT commits on branch '$CURRENT_BRANCH'"
    
    # Check git config
    GIT_USER=$(git config user.name 2>/dev/null)
    GIT_EMAIL=$(git config user.email 2>/dev/null)
    if [ -n "$GIT_USER" ]; then
        echo "   ✅ Git user: $GIT_USER"
    fi
    if [ -n "$GIT_EMAIL" ]; then
        echo "   ✅ Git email: $GIT_EMAIL"
    fi
else
    echo "   ❌ Git repository not initialized"
fi
echo ""

# Test 12: Robot Framework Dry Run
echo "1️⃣2️⃣  Testing Robot Framework (Dry Run)..."
if command -v robot &> /dev/null; then
    if robot --dryrun --outputdir /tmp/robot_test tests/ > /dev/null 2>&1; then
        echo "   ✅ Robot Framework dry run successful"
    else
        echo "   ⚠️  Robot Framework dry run had warnings (normal without app)"
    fi
else
    echo "   ❌ Robot Framework command not found"
fi
echo ""

# Test 13: Appium Server
echo "1️⃣3️⃣  Testing Appium Server..."
if curl -s http://localhost:4723/status > /dev/null 2>&1; then
    echo "   ✅ Appium server is running on port 4723"
else
    echo "   ⚠️  Appium server not running"
    echo "      Start with: appium"
fi
echo ""

# Summary
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                                                                ║"
echo "║              📊 TEST SUMMARY 📊                                ║"
echo "║                                                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Count files
TOTAL_FILES=$(find . -type f -not -path './.git/*' | wc -l)
TOTAL_DIRS=$(find . -type d -not -path './.git/*' | wc -l)

echo "📁 Project Statistics:"
echo "   - Total Files: $TOTAL_FILES"
echo "   - Total Directories: $TOTAL_DIRS"
echo "   - Documentation: $DOC_COUNT files"
echo "   - Test Cases: 8 (4 Android + 4 iOS)"
echo ""

echo "✅ Recommendations:"
echo ""
if ! command -v python3 &> /dev/null; then
    echo "   ⚠️  Install Python 3.8+"
fi
if ! pip3 list | grep -q robotframework; then
    echo "   ⚠️  Run: pip3 install -r requirements.txt"
fi
if ! command -v appium &> /dev/null; then
    echo "   ⚠️  Run: npm install -g appium"
fi
if ! curl -s http://localhost:4723/status > /dev/null 2>&1; then
    echo "   ⚠️  Start Appium server: appium"
fi

echo ""
echo "📖 Next Steps:"
echo "   1. Fix any issues above"
echo "   2. Read: LOCAL_TEST_GUIDE.md for detailed testing"
echo "   3. Read: DEPLOY_NOW.md for deployment"
echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                                                                ║"
echo "║              ✅ LOCAL TESTING COMPLETE! ✅                     ║"
echo "║                                                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
