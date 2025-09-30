*** Settings ***
Documentation    Simple web test using Chrome/Chromium browser
Library          SeleniumLibrary
Suite Teardown   Close All Browsers

*** Variables ***
${BROWSER}          chrome
${URL}              https://www.google.com
${SEARCH_TERM}      Robot Framework

*** Test Cases ***
TC001 - Open Google Homepage
    [Documentation]    Test membuka Google homepage
    [Tags]    smoke    web
    Open Browser    ${URL}    ${BROWSER}
    Title Should Be    Google
    Close Browser

TC002 - Search on Google
    [Documentation]    Test melakukan pencarian di Google
    [Tags]    regression    web
    Open Browser    ${URL}    ${BROWSER}
    Wait Until Element Is Visible    name=q    10s
    Input Text    name=q    ${SEARCH_TERM}
    Press Keys    name=q    RETURN
    Wait Until Page Contains    Robot Framework    10s
    Page Should Contain    Robot Framework
    Close Browser

TC003 - Navigate to Robot Framework Website
    [Documentation]    Test navigasi ke website Robot Framework
    [Tags]    smoke    web
    Open Browser    https://robotframework.org    ${BROWSER}
    Wait Until Element Is Visible    css=body    10s
    Title Should Contain    Robot Framework
    Close Browser

TC004 - Test Multiple Tabs
    [Documentation]    Test membuka multiple tabs
    [Tags]    ui    web
    Open Browser    ${URL}    ${BROWSER}
    ${main_window}=    Get Window Handles
    Execute Javascript    window.open('https://www.github.com')
    ${all_windows}=    Get Window Handles
    Length Should Be    ${all_windows}    2
    Switch Window    ${all_windows}[1]
    Title Should Contain    GitHub
    Close All Browsers
