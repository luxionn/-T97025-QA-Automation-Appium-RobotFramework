#!/bin/bash

# Quick Installation Script for QA Automation Framework
# This script will install all required dependencies

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                                                                ║"
echo "║        🚀 QA Automation Framework - Quick Install 🚀          ║"
echo "║                                                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Check if running from correct directory
if [ ! -f "requirements.txt" ]; then
    echo "❌ Error: requirements.txt not found!"
    echo "   Please run this script from the QATesting directory"
    exit 1
fi

echo "📋 Installation Steps:"
echo ""

# Step 1: Install Python dependencies
echo "1️⃣  Installing Python dependencies..."
echo "   Running: pip3 install -r requirements.txt"
echo ""

if pip3 install -r requirements.txt; then
    echo "   ✅ Python dependencies installed successfully!"
else
    echo "   ⚠️  Installation had some issues. Trying with --user flag..."
    if pip3 install --user -r requirements.txt; then
        echo "   ✅ Python dependencies installed successfully!"
    else
        echo "   ❌ Failed to install Python dependencies"
        echo "   Please install manually: pip3 install -r requirements.txt"
    fi
fi
echo ""

# Step 2: Check Appium
echo "2️⃣  Checking Appium installation..."
if command -v appium &> /dev/null; then
    APPIUM_VERSION=$(appium --version)
    echo "   ✅ Appium $APPIUM_VERSION already installed"
else
    echo "   ⚠️  Appium not found"
    echo ""
    read -p "   Do you want to install Appium now? (y/n): " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "   Installing Appium..."
        if sudo npm install -g appium; then
            echo "   ✅ Appium installed successfully!"
        else
            echo "   ❌ Failed to install Appium"
            echo "   Please install manually: sudo npm install -g appium"
        fi
    else
        echo "   ⏭️  Skipping Appium installation"
        echo "   Install later with: sudo npm install -g appium"
    fi
fi
echo ""

# Step 3: Install Appium drivers
echo "3️⃣  Installing Appium drivers..."
if command -v appium &> /dev/null; then
    echo "   Installing UiAutomator2 driver..."
    if appium driver install uiautomator2; then
        echo "   ✅ UiAutomator2 driver installed"
    else
        echo "   ⚠️  Failed to install UiAutomator2 driver"
    fi
    
    # Ask for iOS driver (macOS only)
    if [[ "$OSTYPE" == "darwin"* ]]; then
        echo ""
        read -p "   Install XCUITest driver for iOS? (y/n): " -n 1 -r
        echo ""
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            if appium driver install xcuitest; then
                echo "   ✅ XCUITest driver installed"
            else
                echo "   ⚠️  Failed to install XCUITest driver"
            fi
        fi
    fi
else
    echo "   ⏭️  Skipping driver installation (Appium not installed)"
fi
echo ""

# Step 4: Verify installation
echo "4️⃣  Verifying installation..."
echo ""

# Run test script
if [ -f "test_local.sh" ]; then
    ./test_local.sh
else
    echo "   ⚠️  test_local.sh not found, running manual checks..."
    
    # Manual checks
    echo "   Checking Python..."
    python3 --version
    
    echo ""
    echo "   Checking pip packages..."
    pip3 list | grep -E "robotframework|Appium"
    
    echo ""
    echo "   Checking Appium..."
    appium --version 2>/dev/null || echo "   Appium not installed"
fi

echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                                                                ║"
echo "║              ✅ INSTALLATION COMPLETE! ✅                      ║"
echo "║                                                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""
echo "📖 Next Steps:"
echo ""
echo "   1. Start Appium server:"
echo "      $ appium"
echo ""
echo "   2. Run local tests:"
echo "      $ ./test_local.sh"
echo ""
echo "   3. Read documentation:"
echo "      $ cat LOCAL_TEST_GUIDE.md"
echo ""
echo "   4. Deploy to GitHub:"
echo "      $ cat DEPLOY_NOW.md"
echo ""
echo "🎉 Happy Testing!"
echo ""
