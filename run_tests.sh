#!/bin/bash

# QA Automation Test Runner Script
# Usage: ./run_tests.sh [android|ios|all]

echo "=========================================="
echo "QA Automation Framework - Test Runner"
echo "=========================================="

# Check if Appium server is running
check_appium() {
    if ! curl -s http://localhost:4723/status > /dev/null 2>&1; then
        echo "❌ Appium server is not running!"
        echo "Please start Appium server first: appium"
        exit 1
    else
        echo "✅ Appium server is running"
    fi
}

# Run Android tests
run_android() {
    echo ""
    echo "🤖 Running Android Tests..."
    echo "=========================================="
    robot --outputdir results/android \
          --name "Android Test Suite" \
          --loglevel INFO \
          tests/android/
    echo "✅ Android tests completed!"
}

# Run iOS tests
run_ios() {
    echo ""
    echo "🍎 Running iOS Tests..."
    echo "=========================================="
    robot --outputdir results/ios \
          --name "iOS Test Suite" \
          --loglevel INFO \
          tests/ios/
    echo "✅ iOS tests completed!"
}

# Run all tests
run_all() {
    echo ""
    echo "📱 Running All Tests..."
    echo "=========================================="
    robot --outputdir results/all \
          --name "Complete Test Suite" \
          --loglevel INFO \
          tests/
    echo "✅ All tests completed!"
}

# Main script
check_appium

case "$1" in
    android)
        run_android
        ;;
    ios)
        run_ios
        ;;
    all)
        run_all
        ;;
    *)
        echo "Usage: $0 {android|ios|all}"
        echo ""
        echo "Examples:"
        echo "  $0 android  - Run Android tests only"
        echo "  $0 ios      - Run iOS tests only"
        echo "  $0 all      - Run all tests"
        exit 1
        ;;
esac

echo ""
echo "=========================================="
echo "📊 Test Results Location:"
echo "   results/"
echo ""
echo "📄 View Reports:"
echo "   - report.html"
echo "   - log.html"
echo "=========================================="
