*** Settings ***
Documentation    Test Chrome Integration
Library          SeleniumLibrary

*** Test Cases ***
Test Chrome Integration
    [Documentation]    Simple test untuk verify Chrome integration
    Log    Testing Chrome integration...
    
    # Create Chrome options
    ${chrome_options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${chrome_options}    add_argument    --no-sandbox
    Call Method    ${chrome_options}    add_argument    --disable-dev-shm-usage
    
    # Open browser with options
    Open Browser    https://www.google.com    chrome    options=${chrome_options}
    Maximize Browser Window
    Title Should Be    Google
    Capture Page Screenshot    chrome_integration_test.png
    Close Browser
    Log    Chrome integration successful!
