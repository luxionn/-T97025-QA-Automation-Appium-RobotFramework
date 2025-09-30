*** Settings ***
Documentation    Sample test case untuk iOS application
Resource         ../../resources/common_keywords.robot
Suite Setup      Setup iOS Test    ${APP_PATH}    ${BUNDLE_ID}
Suite Teardown   Teardown Test
Test Teardown    Take Screenshot On Failure

*** Variables ***
${APP_PATH}         /path/to/your/ios/app.app
${BUNDLE_ID}        com.example.app

# Locators - Update dengan locator aplikasi Anda
${BTN_LOGIN}        accessibility_id=btnLogin
${TXT_USERNAME}     accessibility_id=txtUsername
${TXT_PASSWORD}     accessibility_id=txtPassword
${LBL_WELCOME}      accessibility_id=lblWelcome

*** Test Cases ***
TC001 - Verify App Launch
    [Documentation]    Verifikasi aplikasi dapat diluncurkan dengan sukses
    [Tags]    smoke    ios
    Wait Until Element Is Visible    ${BTN_LOGIN}    30s
    Element Should Be Visible    ${BTN_LOGIN}

TC002 - Verify Login Functionality
    [Documentation]    Verifikasi fungsi login dengan kredensial valid
    [Tags]    regression    ios
    Wait And Input Text    ${TXT_USERNAME}    testuser
    Wait And Input Text    ${TXT_PASSWORD}    testpass123
    Wait And Click Element    ${BTN_LOGIN}
    Wait Until Element Is Visible    ${LBL_WELCOME}    10s
    Element Should Be Visible    ${LBL_WELCOME}

TC003 - Verify Login With Empty Credentials
    [Documentation]    Verifikasi validasi saat login dengan kredensial kosong
    [Tags]    negative    ios
    Wait And Click Element    ${BTN_LOGIN}
    # Tambahkan assertion untuk error message
    # Element Should Be Visible    ${ERROR_MESSAGE}

TC004 - Verify Swipe Gesture
    [Documentation]    Verifikasi gesture swipe berfungsi
    [Tags]    ui    ios
    Wait Until Element Is Visible    ${BTN_LOGIN}
    Swipe Up
    Sleep    1s
    Swipe Down
    Sleep    1s
