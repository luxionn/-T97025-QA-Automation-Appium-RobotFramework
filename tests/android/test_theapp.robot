*** Settings ***
Documentation    Test cases untuk TheApp - Appium Demo Application
Resource         ../../resources/common_keywords.robot
Suite Setup      Setup Android Test    ${APP_PATH}    ${APP_PACKAGE}    ${APP_ACTIVITY}
Suite Teardown   Teardown Test
Test Setup       Ensure Main Screen
Test Teardown    Run Keyword If Test Failed    Capture Page Screenshot

*** Variables ***
${APP_PATH}         /home/luxion/Desktop/QATesting/apps/TheApp.apk
${APP_PACKAGE}      com.appiumpro.the_app
${APP_ACTIVITY}     .MainActivity

# Locators menggunakan accessibility id (content-desc)
${ECHO_BOX}         Echo Box
${LOGIN_SCREEN}     Login Screen
${CLIPBOARD_DEMO}   Clipboard Demo
${WEBVIEW_DEMO}     Webview Demo
${LIST_DEMO}        List Demo

*** Test Cases ***
TC001 - Verify App Launch
    [Documentation]    Verifikasi TheApp dapat diluncurkan dengan sukses
    [Tags]    smoke    android
    Wait Until Element Is Visible    accessibility_id=${ECHO_BOX}    30s
    Element Should Be Visible    accessibility_id=${ECHO_BOX}
    Element Should Be Visible    accessibility_id=${LOGIN_SCREEN}
    Element Should Be Visible    accessibility_id=${CLIPBOARD_DEMO}
    Capture Page Screenshot    tc001_app_launch.png

TC002 - Test Echo Box Feature
    [Documentation]    Test Echo Box - input dan save text
    [Tags]    functional    android
    # Click Echo Box
    Click Element    accessibility_id=${ECHO_BOX}
    Sleep    2s
    
    # Input text ke message box
    Wait Until Element Is Visible    accessibility_id=messageInput    10s
    Input Text    accessibility_id=messageInput    Hello from Robot Framework!
    
    # Click Save button
    Click Element    accessibility_id=messageSaveBtn
    Sleep    3s
    
    # Verify saved message appears (using XPath with resource-id)
    Wait Until Page Contains    Here's what you said before:    10s
    Wait Until Element Is Visible    xpath=//*[@resource-id="savedMessage"]    10s
    ${saved_text}=    Get Text    xpath=//*[@resource-id="savedMessage"]
    Should Be Equal    ${saved_text}    Hello from Robot Framework!
    Capture Page Screenshot    tc002_echo_box.png
    
    # Go back to main screen
    Press Keycode    4
    Sleep    1s

TC003 - Test Login Screen
    [Documentation]    Test Login Screen dengan kredensial
    [Tags]    functional    android
    # Click Login Screen
    Click Element    accessibility_id=${LOGIN_SCREEN}
    Sleep    2s
    
    # Input username
    Wait Until Element Is Visible    accessibility_id=username    10s
    Input Text    accessibility_id=username    alice
    
    # Input password
    Input Text    accessibility_id=password    mypassword
    
    # Click Login button
    Click Element    accessibility_id=loginBtn
    Sleep    3s
    
    # Verify success - check for "Secret Area" title and logged in message
    Wait Until Page Contains    Secret Area    10s
    Wait Until Page Contains    You are logged in as alice    10s
    Page Should Contain Text    Secret Area
    Page Should Contain Text    alice
    Capture Page Screenshot    tc003_login_success.png
    
    # Go back to main screen (need 2x back: Secret Area -> Login Screen -> Main)
    Press Keycode    4
    Sleep    1s
    Press Keycode    4
    Sleep    1s

TC004 - Test Login With Invalid Credentials
    [Documentation]    Test Login dengan kredensial invalid
    [Tags]    negative    android
    # Click Login Screen
    Click Element    accessibility_id=${LOGIN_SCREEN}
    Sleep    2s
    
    # Input invalid credentials
    Wait Until Element Is Visible    accessibility_id=username    10s
    Input Text    accessibility_id=username    invaliduser
    Input Text    accessibility_id=password    wrongpass
    
    # Click Login button
    Click Element    accessibility_id=loginBtn
    Sleep    3s
    
    # Verify we're still on login screen (not in Secret Area)
    Page Should Not Contain Text    Secret Area
    Capture Page Screenshot    tc004_login_failed.png
    
    # Go back to main screen
    Press Keycode    4
    Sleep    1s

TC005 - Test Clipboard Demo
    [Documentation]    Test Clipboard functionality
    [Tags]    functional    android
    # Click Clipboard Demo
    Click Element    accessibility_id=${CLIPBOARD_DEMO}
    Sleep    2s
    
    # Input text
    Wait Until Element Is Visible    accessibility_id=messageInput    10s
    Input Text    accessibility_id=messageInput    Test Clipboard Text
    
    # Click refresh button to get clipboard
    Click Element    accessibility_id=refreshClipboardBtn
    Sleep    2s
    
    Capture Page Screenshot    tc005_clipboard.png
    
    # Go back to main screen
    Press Keycode    4
    Sleep    1s

TC006 - Navigate Through Menu Items
    [Documentation]    Test navigasi melalui semua menu items
    [Tags]    smoke    android
    # Verify all main menu items visible
    Element Should Be Visible    accessibility_id=${ECHO_BOX}
    Element Should Be Visible    accessibility_id=${LOGIN_SCREEN}
    Element Should Be Visible    accessibility_id=${CLIPBOARD_DEMO}
    Element Should Be Visible    accessibility_id=${WEBVIEW_DEMO}
    
    # Scroll to see more items
    Swipe    500    1500    500    500    1000
    Sleep    1s
    
    Element Should Be Visible    accessibility_id=${LIST_DEMO}
    Capture Page Screenshot    tc006_menu_navigation.png

TC007 - Test List Demo
    [Documentation]    Test List Demo - scroll functionality
    [Tags]    functional    android
    # Scroll to List Demo if needed
    Swipe    500    1500    500    500    1000
    Sleep    1s
    
    # Click List Demo
    Click Element    accessibility_id=${LIST_DEMO}
    Sleep    2s
    
    # Verify list loaded
    Wait Until Element Is Visible    xpath=//android.widget.TextView[@text="Altocumulus"]    10s
    Element Should Be Visible    xpath=//android.widget.TextView[@text="Altocumulus"]
    
    # Scroll in list
    Swipe    500    1500    500    500    1000
    Sleep    1s
    
    Capture Page Screenshot    tc007_list_demo.png
    
    # Go back to main screen
    Press Keycode    4
    Sleep    1s

*** Keywords ***
Ensure Main Screen
    [Documentation]    Ensure we are on main screen before each test
    # Try to find Echo Box first (check if already on main screen)
    ${status}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    accessibility_id=${ECHO_BOX}    5s
    
    # If not on main screen, press back buttons
    Run Keyword If    not ${status}    Navigate To Main Screen
    
    # Final verification with longer timeout
    Wait Until Element Is Visible    accessibility_id=${ECHO_BOX}    15s

Navigate To Main Screen
    [Documentation]    Navigate back to main screen
    # Press back button multiple times to ensure we're at main
    FOR    ${i}    IN RANGE    5
        Run Keyword And Ignore Error    Press Keycode    4
        Sleep    0.5s
    END
    Sleep    2s

Element Text Should Be
    [Arguments]    ${locator}    ${expected_text}
    ${actual_text}=    Get Text    ${locator}
    Should Be Equal    ${actual_text}    ${expected_text}
