*** Settings ***
Documentation    Android element locators
Library          AppiumLibrary

*** Variables ***
# Login Screen Locators
${ANDROID_TXT_USERNAME}         id=com.example.app:id/txtUsername
${ANDROID_TXT_PASSWORD}         id=com.example.app:id/txtPassword
${ANDROID_BTN_LOGIN}            id=com.example.app:id/btnLogin
${ANDROID_BTN_SIGNUP}           id=com.example.app:id/btnSignup
${ANDROID_LBL_ERROR}            id=com.example.app:id/lblError
${ANDROID_LINK_FORGOT_PWD}      id=com.example.app:id/linkForgotPassword

# Home Screen Locators
${ANDROID_LBL_WELCOME}          id=com.example.app:id/lblWelcome
${ANDROID_BTN_MENU}             id=com.example.app:id/btnMenu
${ANDROID_BTN_LOGOUT}           id=com.example.app:id/btnLogout
${ANDROID_BTN_PROFILE}          id=com.example.app:id/btnProfile

# Profile Screen Locators
${ANDROID_TXT_NAME}             id=com.example.app:id/txtName
${ANDROID_TXT_EMAIL}            id=com.example.app:id/txtEmail
${ANDROID_TXT_PHONE}            id=com.example.app:id/txtPhone
${ANDROID_BTN_SAVE}             id=com.example.app:id/btnSave
${ANDROID_BTN_CANCEL}           id=com.example.app:id/btnCancel

# Settings Screen Locators
${ANDROID_BTN_SETTINGS}         id=com.example.app:id/btnSettings
${ANDROID_SWITCH_NOTIF}         id=com.example.app:id/switchNotifications
${ANDROID_SWITCH_DARK_MODE}     id=com.example.app:id/switchDarkMode

# Common Locators
${ANDROID_BTN_BACK}             accessibility_id=Navigate up
${ANDROID_BTN_CONFIRM}          id=android:id/button1
${ANDROID_BTN_CANCEL_DIALOG}    id=android:id/button2
${ANDROID_PROGRESS_BAR}         id=com.example.app:id/progressBar
${ANDROID_TOAST_MESSAGE}        xpath=//android.widget.Toast

# List/RecyclerView Locators
${ANDROID_LIST_ITEMS}           id=com.example.app:id/recyclerView
${ANDROID_LIST_ITEM}            id=com.example.app:id/itemView
${ANDROID_LIST_ITEM_TITLE}      id=com.example.app:id/txtItemTitle
${ANDROID_LIST_ITEM_DESC}       id=com.example.app:id/txtItemDescription

*** Keywords ***
Get Android Locator
    [Documentation]    Get Android locator by name
    [Arguments]    ${locator_name}
    ${locator}=    Get Variable Value    ${ANDROID_${locator_name}}
    [Return]    ${locator}
