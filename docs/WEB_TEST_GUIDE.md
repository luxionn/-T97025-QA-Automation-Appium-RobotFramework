# 🌐 Web Testing Guide - Chromium/Chrome

Panduan lengkap untuk testing web menggunakan Chromium/Chrome browser.

---

## 🚀 Quick Start

### Step 1: Install Chrome/Chromium (Jika Belum Ada)

```bash
# Ubuntu/Debian
sudo apt update
sudo apt install chromium-browser

# Atau Google Chrome
wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
sudo dpkg -i google-chrome-stable_current_amd64.deb
sudo apt-get install -f
```

### Step 2: Activate Virtual Environment

```bash
cd /home/luxion/Desktop/QATesting
source .venv/bin/activate
```

### Step 3: Run Web Tests

```bash
# Run all web tests
./run_web_tests.sh

# Atau manual
robot --outputdir results/web tests/web/

# Run specific test
robot --outputdir results/web tests/web/test_web_simple.robot
```

---

## 📁 Test Files

### 1. **test_web_simple.robot**
Test dasar dengan Google:
- Open browser
- Search functionality
- Multiple tabs
- Navigation

### 2. **test_form_example.robot**
Test form interaction:
- Input text fields
- Button clicks
- Form validation
- Screenshot capture

---

## 🎯 Test Examples

### Example 1: Simple Browser Test

```robot
*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Open Google
    Open Browser    https://www.google.com    chrome
    Title Should Be    Google
    Close Browser
```

### Example 2: Form Interaction

```robot
*** Test Cases ***
Fill Form
    Open Browser    https://example.com    chrome
    Input Text    id=username    testuser
    Input Text    id=password    testpass
    Click Button    id=submit
    Close Browser
```

### Example 3: Wait and Verify

```robot
*** Test Cases ***
Search and Verify
    Open Browser    https://www.google.com    chrome
    Wait Until Element Is Visible    name=q    10s
    Input Text    name=q    Robot Framework
    Press Keys    name=q    RETURN
    Wait Until Page Contains    Robot Framework    10s
    Close Browser
```

---

## 🔧 Common Keywords

### Browser Control
```robot
Open Browser    ${URL}    ${BROWSER}
Close Browser
Close All Browsers
Maximize Browser Window
Set Window Size    1920    1080
```

### Element Interaction
```robot
Click Element    ${LOCATOR}
Click Button    ${LOCATOR}
Input Text    ${LOCATOR}    ${TEXT}
Press Keys    ${LOCATOR}    RETURN
Clear Element Text    ${LOCATOR}
```

### Waits
```robot
Wait Until Element Is Visible    ${LOCATOR}    10s
Wait Until Page Contains    ${TEXT}    10s
Wait Until Page Contains Element    ${LOCATOR}    10s
```

### Verification
```robot
Title Should Be    ${EXPECTED_TITLE}
Page Should Contain    ${TEXT}
Element Should Be Visible    ${LOCATOR}
Element Should Contain    ${LOCATOR}    ${TEXT}
```

### Screenshots
```robot
Capture Page Screenshot    filename.png
Capture Element Screenshot    ${LOCATOR}    filename.png
```

---

## 📊 Locator Strategies

### 1. ID
```robot
Click Element    id=submit-button
```

### 2. Name
```robot
Input Text    name=username    testuser
```

### 3. CSS Selector
```robot
Click Element    css=.btn-primary
Click Element    css=#submit-button
Click Element    css=button[type='submit']
```

### 4. XPath
```robot
Click Element    xpath=//button[text()='Submit']
Click Element    xpath=//input[@name='username']
```

### 5. Link Text
```robot
Click Link    Login
Click Link    partial link:Log
```

---

## 🎨 Advanced Examples

### Test dengan Multiple Windows

```robot
*** Test Cases ***
Test Multiple Windows
    Open Browser    https://www.google.com    chrome
    ${main}=    Get Window Handles
    Execute Javascript    window.open('https://www.github.com')
    ${all}=    Get Window Handles
    Switch Window    ${all}[1]
    Title Should Contain    GitHub
    Close All Browsers
```

### Test dengan Dropdown

```robot
*** Test Cases ***
Test Dropdown
    Open Browser    ${URL}    chrome
    Select From List By Label    id=country    Indonesia
    Select From List By Value    id=country    ID
    Close Browser
```

### Test dengan Checkbox

```robot
*** Test Cases ***
Test Checkbox
    Open Browser    ${URL}    chrome
    Select Checkbox    id=terms
    Checkbox Should Be Selected    id=terms
    Unselect Checkbox    id=terms
    Close Browser
```

### Test dengan Alert

```robot
*** Test Cases ***
Test Alert
    Open Browser    ${URL}    chrome
    Click Button    id=alert-button
    Alert Should Be Present    Are you sure?
    Handle Alert    accept
    Close Browser
```

---

## 🚀 Running Tests

### Run All Web Tests
```bash
./run_web_tests.sh
```

### Run Specific Test File
```bash
robot --outputdir results/web tests/web/test_web_simple.robot
```

### Run with Tags
```bash
# Run smoke tests only
robot --include smoke --outputdir results/web tests/web/

# Run form tests only
robot --include form --outputdir results/web tests/web/
```

### Run in Headless Mode
```robot
*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Headless Test
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${options}    add_argument    --headless
    Call Method    ${options}    add_argument    --no-sandbox
    Open Browser    https://www.google.com    chrome    options=${options}
    Close Browser
```

---

## 📸 Screenshots

Screenshots otomatis disimpan di:
- Current directory (untuk manual screenshot)
- `results/web/` (untuk test execution screenshots)

View screenshots:
```bash
ls -lh *.png
xdg-open test_simple_form.png
```

---

## 🐛 Troubleshooting

### Issue 1: Chrome/Chromium not found
```bash
# Install Chromium
sudo apt install chromium-browser

# Or Chrome
sudo apt install google-chrome-stable
```

### Issue 2: ChromeDriver version mismatch
```bash
# SeleniumLibrary akan auto-download ChromeDriver yang sesuai
# Jika masalah, install manual:
pip install webdriver-manager
```

### Issue 3: Element not found
```robot
# Tambahkan wait
Wait Until Element Is Visible    ${LOCATOR}    10s

# Atau increase implicit wait
Set Selenium Implicit Wait    10s
```

### Issue 4: Browser tidak close
```robot
# Gunakan Suite Teardown
*** Settings ***
Suite Teardown    Close All Browsers
```

---

## 📊 Test Results

Setelah run test, buka report:

```bash
# Open report in browser
xdg-open results/web/report.html

# View log
xdg-open results/web/log.html

# View in terminal
cat results/web/output.xml
```

---

## 🎯 Best Practices

1. **Always use waits** - Jangan langsung interact dengan element
2. **Use meaningful test names** - TC001 - Test Login Functionality
3. **Add documentation** - [Documentation] tag untuk setiap test
4. **Use tags** - Untuk filtering tests (smoke, regression, etc.)
5. **Capture screenshots** - Especially on failure
6. **Close browsers** - Always cleanup di Suite Teardown
7. **Use variables** - Untuk URL, credentials, etc.
8. **Maximize window** - Untuk consistency

---

## 🔗 Useful Resources

- [SeleniumLibrary Documentation](https://robotframework.org/SeleniumLibrary/)
- [Selenium WebDriver](https://www.selenium.dev/documentation/)
- [Robot Framework User Guide](https://robotframework.org/robotframework/)

---

## 🎉 Quick Test Commands

```bash
# Activate venv
source .venv/bin/activate

# Run all web tests
./run_web_tests.sh

# Run specific test
robot tests/web/test_web_simple.robot

# Run with specific browser
robot --variable BROWSER:chrome tests/web/

# Run in headless mode (add to test file)
# See headless example above

# View results
xdg-open results/web/report.html
```

---

**Happy Web Testing! 🌐**
