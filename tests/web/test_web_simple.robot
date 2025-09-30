*** Settings ***
Documentation    Simple web test using Chrome/Chromium browser
Library          SeleniumLibrary
Suite Setup      Setup Chrome Options
Suite Teardown   Close All Browsers

*** Variables ***
${BROWSER}          chrome
${URL}              https://www.google.com
${SEARCH_TERM}      Robot Framework
${CHROME_OPTIONS}   ${NONE}

*** Keywords ***
Setup Chrome Options
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${options}    add_argument    --no-sandbox
    Call Method    ${options}    add_argument    --disable-dev-shm-usage
    Set Suite Variable    ${CHROME_OPTIONS}    ${options}

Open Chrome Browser
    [Arguments]    ${url}
    Open Browser    ${url}    ${BROWSER}    options=${CHROME_OPTIONS}

*** Test Cases ***
TC001 - Open Google Homepage
    [Documentation]    Test membuka Google homepage
    [Tags]    smoke    web
    Open Chrome Browser    ${URL}
    Title Should Be    Google
    Close Browser

TC002 - Search on Google
    [Documentation]    Test melakukan pencarian di Google
    [Tags]    regression    web
    Open Chrome Browser    ${URL}
    Wait Until Element Is Visible    name=q    10s
    Input Text    name=q    ${SEARCH_TERM}
    Press Keys    name=q    RETURN
    Wait Until Page Contains    Robot Framework    10s
    Page Should Contain    Robot Framework
    Close Browser

TC003 - Navigate to Robot Framework Website
    [Documentation]    Test navigasi ke website Robot Framework
    [Tags]    smoke    web
    Open Chrome Browser    https://robotframework.org
    Wait Until Element Is Visible    css=body    10s
    Title Should Contain    Robot Framework
    Close Browser

TC004 - Test Multiple Tabs
    [Documentation]    Test membuka multiple tabs
    [Tags]    ui    web
    Open Chrome Browser    ${URL}
    ${main_window}=    Get Window Handles
    Execute Javascript    window.open('https://www.github.com')
    ${all_windows}=    Get Window Handles
    Length Should Be    ${all_windows}    2
    Switch Window    ${all_windows}[1]
    Title Should Contain    GitHub
    Close All Browsers
