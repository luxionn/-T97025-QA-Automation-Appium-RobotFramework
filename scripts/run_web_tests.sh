#!/bin/bash

# Web Test Runner Script
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                                                                ║"
echo "║           🌐 Web Testing with Chromium 🌐                     ║"
echo "║                                                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Check if virtual environment is activated
if [[ -z "$VIRTUAL_ENV" ]]; then
    echo "⚠️  Virtual environment not activated"
    echo "   Activating virtual environment..."
    source .venv/bin/activate
fi

# Check if Chrome/Chromium is installed
if command -v google-chrome &> /dev/null; then
    CHROME_VERSION=$(google-chrome --version)
    echo "✅ Chrome installed: $CHROME_VERSION"
elif command -v chromium-browser &> /dev/null; then
    CHROME_VERSION=$(chromium-browser --version)
    echo "✅ Chromium installed: $CHROME_VERSION"
elif command -v chromium &> /dev/null; then
    CHROME_VERSION=$(chromium --version)
    echo "✅ Chromium installed: $CHROME_VERSION"
else
    echo "❌ Chrome/Chromium not found!"
    echo "   Install with: sudo apt install chromium-browser"
    exit 1
fi

echo ""
echo "🚀 Running Web Tests..."
echo "════════════════════════════════════════════════════════════════"
echo ""

# Run web tests
robot --outputdir results/web \
      --name "Web Test Suite" \
      --loglevel INFO \
      tests/web/

echo ""
echo "════════════════════════════════════════════════════════════════"
echo "✅ Web tests completed!"
echo ""
echo "📊 Test Results:"
echo "   Location: results/web/"
echo "   Report:   results/web/report.html"
echo "   Log:      results/web/log.html"
echo ""
echo "📸 Screenshots saved in current directory"
echo ""
echo "🌐 Open report:"
echo "   xdg-open results/web/report.html"
echo "════════════════════════════════════════════════════════════════"
