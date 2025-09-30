*** Settings ***
Documentation    Chrome browser setup dengan webdriver-manager
Library          SeleniumLibrary

*** Keywords ***
Open Chrome Browser
    [Documentation]    Open Chrome browser dengan auto ChromeDriver management
    [Arguments]    ${url}
    
    # Get ChromeDriver path using webdriver-manager
    ${driver_path}=    Evaluate    __import__('webdriver_manager.chrome').chrome.ChromeDriverManager().install()
    Log    ChromeDriver path: ${driver_path}
    
    # Create Chrome options
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${options}    add_argument    --no-sandbox
    Call Method    ${options}    add_argument    --disable-dev-shm-usage
    
    # Open browser with executable_path
    Open Browser    ${url}    chrome    executable_path=${driver_path}    options=${options}

Open Chrome Browser Headless
    [Documentation]    Open Chrome browser in headless mode
    [Arguments]    ${url}
    
    # Get ChromeDriver path
    ${driver_path}=    Evaluate    __import__('webdriver_manager.chrome').chrome.ChromeDriverManager().install()
    
    # Create options with headless
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${options}    add_argument    --headless
    Call Method    ${options}    add_argument    --no-sandbox
    Call Method    ${options}    add_argument    --disable-dev-shm-usage
    
    # Open browser
    Open Browser    ${url}    chrome    executable_path=${driver_path}    options=${options}
