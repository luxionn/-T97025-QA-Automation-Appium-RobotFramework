*** Settings ***
Documentation    Test Chrome Integration dengan webdriver-manager
Resource         resources/chrome_setup.robot
Suite Teardown   Close All Browsers

*** Test Cases ***
TC001 - Test Chrome Integration
    [Documentation]    Test Chrome browser integration
    [Tags]    chrome    integration
    Log    Testing Chrome integration...
    
    Open Chrome Browser    https://www.google.com
    Maximize Browser Window
    Sleep    2s
    Title Should Be    Google
    Capture Page Screenshot    chrome_integration_success.png
    Log    ✅ Chrome integration successful!

TC002 - Test Chrome Search
    [Documentation]    Test search functionality
    [Tags]    chrome    search
    Open Chrome Browser    https://www.google.com
    Wait Until Element Is Visible    name=q    10s
    Input Text    name=q    Robot Framework
    Press Keys    name=q    RETURN
    Wait Until Page Contains    Robot Framework    10s
    Capture Page Screenshot    chrome_search_success.png
    Log    ✅ Search test successful!
