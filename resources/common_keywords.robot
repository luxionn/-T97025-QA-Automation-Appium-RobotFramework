*** Settings ***
Documentation    Common keywords untuk mobile testing
Library          AppiumLibrary
Library          BuiltIn
Library          Collections

*** Variables ***
${TIMEOUT}       30s
${ANDROID_APP}   ${CURDIR}/../config/android_config.json
${IOS_APP}       ${CURDIR}/../config/ios_config.json

*** Keywords ***
Setup Android Test
    [Documentation]    Initialize Appium connection untuk Android
    [Arguments]    ${app_path}    ${package}    ${activity}
    Open Application    http://localhost:4723
    ...    platformName=Android
    ...    platformVersion=13
    ...    deviceName=Android Device
    ...    automationName=UiAutomator2
    ...    app=${app_path}
    ...    appPackage=${package}
    ...    appActivity=${activity}
    ...    autoGrantPermissions=${True}
    ...    noReset=${False}
    ...    newCommandTimeout=300
    Set Appium Timeout    ${TIMEOUT}

Setup iOS Test
    [Documentation]    Initialize Appium connection untuk iOS
    [Arguments]    ${app_path}    ${bundle_id}
    Open Application    http://localhost:4723/wd/hub
    ...    platformName=iOS
    ...    platformVersion=16.0
    ...    deviceName=iPhone 14
    ...    automationName=XCUITest
    ...    app=${app_path}
    ...    bundleId=${bundle_id}
    ...    autoAcceptAlerts=true
    Set Appium Timeout    ${TIMEOUT}

Teardown Test
    [Documentation]    Close aplikasi dan cleanup
    Close Application

Wait And Click Element
    [Documentation]    Tunggu element muncul dan klik
    [Arguments]    ${locator}    ${timeout}=${TIMEOUT}
    Wait Until Element Is Visible    ${locator}    ${timeout}
    Click Element    ${locator}

Wait And Input Text
    [Documentation]    Tunggu element muncul dan input text
    [Arguments]    ${locator}    ${text}    ${timeout}=${TIMEOUT}
    Wait Until Element Is Visible    ${locator}    ${timeout}
    Input Text    ${locator}    ${text}

Verify Element Text
    [Documentation]    Verifikasi text pada element
    [Arguments]    ${locator}    ${expected_text}
    ${actual_text}=    Get Text    ${locator}
    Should Be Equal    ${actual_text}    ${expected_text}

Take Screenshot On Failure
    [Documentation]    Ambil screenshot jika test gagal
    Run Keyword If Test Failed    Capture Page Screenshot

Swipe Up
    [Documentation]    Swipe dari bawah ke atas
    ${width}=    Get Window Width
    ${height}=    Get Window Height
    ${start_x}=    Evaluate    ${width} * 0.5
    ${start_y}=    Evaluate    ${height} * 0.8
    ${end_y}=    Evaluate    ${height} * 0.2
    Swipe    ${start_x}    ${start_y}    ${start_x}    ${end_y}    1000

Swipe Down
    [Documentation]    Swipe dari atas ke bawah
    ${width}=    Get Window Width
    ${height}=    Get Window Height
    ${start_x}=    Evaluate    ${width} * 0.5
    ${start_y}=    Evaluate    ${height} * 0.2
    ${end_y}=    Evaluate    ${height} * 0.8
    Swipe    ${start_x}    ${start_y}    ${start_x}    ${end_y}    1000
