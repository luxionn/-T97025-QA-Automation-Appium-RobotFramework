*** Settings ***
Documentation    iOS element locators
Library          AppiumLibrary

*** Variables ***
# Login Screen Locators
${IOS_TXT_USERNAME}             accessibility_id=txtUsername
${IOS_TXT_PASSWORD}             accessibility_id=txtPassword
${IOS_BTN_LOGIN}                accessibility_id=btnLogin
${IOS_BTN_SIGNUP}               accessibility_id=btnSignup
${IOS_LBL_ERROR}                accessibility_id=lblError
${IOS_LINK_FORGOT_PWD}          accessibility_id=linkForgotPassword

# Home Screen Locators
${IOS_LBL_WELCOME}              accessibility_id=lblWelcome
${IOS_BTN_MENU}                 accessibility_id=btnMenu
${IOS_BTN_LOGOUT}               accessibility_id=btnLogout
${IOS_BTN_PROFILE}              accessibility_id=btnProfile

# Profile Screen Locators
${IOS_TXT_NAME}                 accessibility_id=txtName
${IOS_TXT_EMAIL}                accessibility_id=txtEmail
${IOS_TXT_PHONE}                accessibility_id=txtPhone
${IOS_BTN_SAVE}                 accessibility_id=btnSave
${IOS_BTN_CANCEL}               accessibility_id=btnCancel

# Settings Screen Locators
${IOS_BTN_SETTINGS}             accessibility_id=btnSettings
${IOS_SWITCH_NOTIF}             accessibility_id=switchNotifications
${IOS_SWITCH_DARK_MODE}         accessibility_id=switchDarkMode

# Common Locators
${IOS_BTN_BACK}                 accessibility_id=Back
${IOS_BTN_CONFIRM}              accessibility_id=Confirm
${IOS_BTN_CANCEL_DIALOG}        accessibility_id=Cancel
${IOS_ACTIVITY_INDICATOR}       class_name=XCUIElementTypeActivityIndicator
${IOS_ALERT}                    class_name=XCUIElementTypeAlert

# List/TableView Locators
${IOS_TABLE_VIEW}               accessibility_id=tableView
${IOS_TABLE_CELL}               class_name=XCUIElementTypeCell
${IOS_CELL_TITLE}               accessibility_id=cellTitle
${IOS_CELL_DESC}                accessibility_id=cellDescription

*** Keywords ***
Get iOS Locator
    [Documentation]    Get iOS locator by name
    [Arguments]    ${locator_name}
    ${locator}=    Get Variable Value    ${IOS_${locator_name}}
    [Return]    ${locator}
