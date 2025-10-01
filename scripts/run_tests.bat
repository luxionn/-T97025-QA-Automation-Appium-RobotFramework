@echo off
REM QA Automation Test Runner Script for Windows
REM Usage: run_tests.bat [android|ios|all]

echo ==========================================
echo QA Automation Framework - Test Runner
echo ==========================================

REM Check if Appium server is running
curl -s http://localhost:4723/status >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Appium server is not running!
    echo Please start Appium server first: appium
    exit /b 1
) else (
    echo ✅ Appium server is running
)

if "%1"=="android" goto android
if "%1"=="ios" goto ios
if "%1"=="all" goto all
goto usage

:android
echo.
echo 🤖 Running Android Tests...
echo ==========================================
robot --outputdir results\android --name "Android Test Suite" --loglevel INFO tests\android\
echo ✅ Android tests completed!
goto end

:ios
echo.
echo 🍎 Running iOS Tests...
echo ==========================================
robot --outputdir results\ios --name "iOS Test Suite" --loglevel INFO tests\ios\
echo ✅ iOS tests completed!
goto end

:all
echo.
echo 📱 Running All Tests...
echo ==========================================
robot --outputdir results\all --name "Complete Test Suite" --loglevel INFO tests\
echo ✅ All tests completed!
goto end

:usage
echo Usage: %0 {android^|ios^|all}
echo.
echo Examples:
echo   %0 android  - Run Android tests only
echo   %0 ios      - Run iOS tests only
echo   %0 all      - Run all tests
exit /b 1

:end
echo.
echo ==========================================
echo 📊 Test Results Location:
echo    results\
echo.
echo 📄 View Reports:
echo    - report.html
echo    - log.html
echo ==========================================
