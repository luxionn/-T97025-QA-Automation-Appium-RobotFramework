*** Settings ***
Documentation    Test data dan variables untuk test cases

*** Variables ***
# Application URLs and Paths
${ANDROID_APP_PATH}         /path/to/android/app.apk
${IOS_APP_PATH}             /path/to/ios/app.app

# Android Configuration
${ANDROID_PACKAGE}          com.example.app
${ANDROID_ACTIVITY}         .MainActivity
${ANDROID_PLATFORM}         13.0
${ANDROID_DEVICE}           Android Emulator

# iOS Configuration
${IOS_BUNDLE_ID}            com.example.app
${IOS_PLATFORM}             16.0
${IOS_DEVICE}               iPhone 14

# Appium Server
${APPIUM_SERVER}            http://localhost:4723/wd/hub
${APPIUM_TIMEOUT}           30s

# Test Users
${VALID_USERNAME}           testuser
${VALID_PASSWORD}           testpass123
${INVALID_USERNAME}         invaliduser
${INVALID_PASSWORD}         wrongpass

# Test Data
${TEST_EMAIL}               test@example.com
${TEST_PHONE}               +1234567890
${TEST_NAME}                Test User

# Timeouts
${SHORT_TIMEOUT}            5s
${MEDIUM_TIMEOUT}           10s
${LONG_TIMEOUT}             30s
${VERY_LONG_TIMEOUT}        60s

# Common Messages
${LOGIN_SUCCESS_MSG}        Welcome
${LOGIN_ERROR_MSG}          Invalid credentials
${NETWORK_ERROR_MSG}        Network error
${VALIDATION_ERROR_MSG}     Please fill all fields

*** Keywords ***
Get Test User Credentials
    [Documentation]    Return test user credentials
    [Arguments]    ${user_type}=valid
    ${username}=    Set Variable If    '${user_type}' == 'valid'    ${VALID_USERNAME}    ${INVALID_USERNAME}
    ${password}=    Set Variable If    '${user_type}' == 'valid'    ${VALID_PASSWORD}    ${INVALID_PASSWORD}
    [Return]    ${username}    ${password}

Get Random Email
    [Documentation]    Generate random email for testing
    ${timestamp}=    Get Time    epoch
    ${email}=    Set Variable    test${timestamp}@example.com
    [Return]    ${email}

Get Random Phone
    [Documentation]    Generate random phone number
    ${timestamp}=    Get Time    epoch
    ${phone}=    Set Variable    +1${timestamp}
    [Return]    ${phone}
