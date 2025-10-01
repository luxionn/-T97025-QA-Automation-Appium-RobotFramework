*** Settings ***
Documentation    Sample test case untuk Android application
Resource         ../../resources/common_keywords.robot
Suite Setup      Setup Android Test    ${APP_PATH}    ${APP_PACKAGE}    ${APP_ACTIVITY}
Suite Teardown   Teardown Test
Test Teardown    Take Screenshot On Failure

*** Variables ***
${APP_PATH}         /home/luxion/Desktop/QATesting/apps/TheApp.apk
${APP_PACKAGE}      com.appiumpro.the_app
${APP_ACTIVITY}     .MainActivity

# Locators - Update dengan locator aplikasi Anda
${BTN_LOGIN}        id=com.example.app:id/btnLogin
${TXT_USERNAME}     id=com.example.app:id/txtUsername
${TXT_PASSWORD}     id=com.example.app:id/txtPassword
${LBL_WELCOME}      id=com.example.app:id/lblWelcome

*** Test Cases ***
TC001 - Verify App Launch
    [Documentation]    Verifikasi aplikasi dapat diluncurkan dengan sukses
    [Tags]    smoke    android
    Wait Until Element Is Visible    ${BTN_LOGIN}    30s
    Element Should Be Visible    ${BTN_LOGIN}

TC002 - Verify Login Functionality
    [Documentation]    Verifikasi fungsi login dengan kredensial valid
    [Tags]    regression    android
    Wait And Input Text    ${TXT_USERNAME}    testuser
    Wait And Input Text    ${TXT_PASSWORD}    testpass123
    Wait And Click Element    ${BTN_LOGIN}
    Wait Until Element Is Visible    ${LBL_WELCOME}    10s
    Element Should Be Visible    ${LBL_WELCOME}

TC003 - Verify Login With Empty Credentials
    [Documentation]    Verifikasi validasi saat login dengan kredensial kosong
    [Tags]    negative    android
    Wait And Click Element    ${BTN_LOGIN}
    # Tambahkan assertion untuk error message
    # Element Should Be Visible    ${ERROR_MESSAGE}

TC004 - Verify Swipe Gesture
    [Documentation]    Verifikasi gesture swipe berfungsi
    [Tags]    ui    android
    Wait Until Element Is Visible    ${BTN_LOGIN}
    Swipe Up
    Sleep    1s
    Swipe Down
    Sleep    1s
