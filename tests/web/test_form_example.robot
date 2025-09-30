*** Settings ***
Documentation    Test form interaction dengan Chromium
Library          SeleniumLibrary
Suite Setup      Setup Chrome Options
Suite Teardown   Close All Browsers

*** Variables ***
${BROWSER}          chrome
${DEMO_URL}         https://www.seleniumeasy.com/test/basic-first-form-demo.html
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
TC001 - Test Simple Form
    [Documentation]    Test input text sederhana
    [Tags]    form    web
    Open Chrome Browser    ${DEMO_URL}
    Maximize Browser Window
    
    # Input single field
    Wait Until Element Is Visible    id=user-message    10s
    Input Text    id=user-message    Hello Robot Framework!
    Click Button    xpath=//button[contains(text(),'Show Message')]
    
    # Verify output
    Wait Until Element Is Visible    id=display    5s
    Element Should Contain    id=display    Hello Robot Framework!
    
    Capture Page Screenshot    test_simple_form.png
    Close Browser

TC002 - Test Two Input Fields
    [Documentation]    Test form dengan dua input
    [Tags]    form    web
    Open Chrome Browser    ${DEMO_URL}
    Maximize Browser Window
    
    # Scroll ke section
    Execute Javascript    window.scrollTo(0, 300)
    
    # Input dua angka
    Wait Until Element Is Visible    id=sum1    10s
    Input Text    id=sum1    10
    Input Text    id=sum2    20
    Click Button    xpath=//button[contains(text(),'Get Total')]
    
    # Verify hasil
    Wait Until Element Is Visible    id=displayvalue    5s
    Element Should Contain    id=displayvalue    30
    
    Capture Page Screenshot    test_two_inputs.png
    Close Browser
