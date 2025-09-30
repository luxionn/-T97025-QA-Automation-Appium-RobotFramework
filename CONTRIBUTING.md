# 🤝 Contributing Guide

Panduan untuk berkontribusi pada QA Automation Framework.

---

## 📋 How to Contribute

### 1. Setup Development Environment

```bash
# Fork dan clone repository
git clone https://github.com/YOUR_USERNAME/QA-Automation-Appium-RobotFramework.git
cd QATesting

# Create virtual environment
python -m venv venv
source venv/bin/activate  # Linux/macOS
# atau
venv\Scripts\activate  # Windows

# Install dependencies
pip install -r requirements.txt
```

---

### 2. Create a New Branch

```bash
# Create feature branch
git checkout -b feature/your-feature-name

# Or bugfix branch
git checkout -b bugfix/issue-description
```

---

### 3. Writing Test Cases

#### Test Case Naming Convention:
```robot
TC[NUMBER] - [Action Description]
```

Example:
```robot
TC001 - Verify App Launch
TC002 - Verify Login Functionality
TC003 - Verify Invalid Login Error Message
```

#### Test Case Structure:
```robot
*** Settings ***
Documentation    Clear description of test suite
Resource         ../../resources/common_keywords.robot
Suite Setup      Setup Android Test    ${APP_PATH}    ${APP_PACKAGE}    ${APP_ACTIVITY}
Suite Teardown   Teardown Test
Test Teardown    Take Screenshot On Failure

*** Variables ***
${APP_PATH}         /path/to/app
${ELEMENT_ID}       id=element_id

*** Test Cases ***
TC001 - Test Name
    [Documentation]    Clear description of what this test does
    [Tags]    smoke    regression
    Wait And Click Element    ${ELEMENT_ID}
    Element Should Be Visible    ${EXPECTED_ELEMENT}
```

---

### 4. Adding New Keywords

Tambahkan reusable keywords di `resources/common_keywords.robot`:

```robot
*** Keywords ***
Your New Keyword
    [Documentation]    Description of what this keyword does
    [Arguments]    ${arg1}    ${arg2}
    # Implementation
    Log    Executing keyword with ${arg1} and ${arg2}
```

---

### 5. Code Style Guidelines

#### Robot Framework:
- Use 4 spaces for indentation
- Use descriptive variable names in UPPERCASE
- Add documentation for all test cases and keywords
- Use tags appropriately (smoke, regression, negative, etc.)

#### Python (if adding Python libraries):
- Follow PEP 8 style guide
- Add docstrings to all functions
- Use type hints where applicable

---

### 6. Testing Your Changes

```bash
# Run tests locally
./run_tests.sh android
./run_tests.sh ios

# Or specific test file
robot tests/android/your_new_test.robot

# Verify no errors
robot --dryrun tests/
```

---

### 7. Commit Guidelines

#### Commit Message Format:
```
<type>: <subject>

<body>

<footer>
```

#### Types:
- **feat**: New feature
- **fix**: Bug fix
- **docs**: Documentation changes
- **test**: Adding or updating tests
- **refactor**: Code refactoring
- **style**: Code style changes (formatting)
- **chore**: Maintenance tasks

#### Examples:
```bash
git commit -m "feat: Add login test cases for Android"
git commit -m "fix: Resolve timeout issue in iOS tests"
git commit -m "docs: Update installation guide with macOS steps"
git commit -m "test: Add negative test cases for registration"
```

---

### 8. Push and Create Pull Request

```bash
# Push your branch
git push origin feature/your-feature-name

# Create Pull Request on GitHub
# Include:
# - Clear description of changes
# - Test results
# - Screenshots (if UI changes)
# - Related issue number (if applicable)
```

---

## 📝 Pull Request Template

```markdown
## Description
Brief description of changes

## Type of Change
- [ ] New feature
- [ ] Bug fix
- [ ] Documentation update
- [ ] Test addition/update

## Test Cases Added/Modified
- TC001 - Description
- TC002 - Description

## Test Results
- [ ] All tests passing
- [ ] No new errors introduced

## Screenshots (if applicable)
Add screenshots here

## Checklist
- [ ] Code follows project style guidelines
- [ ] Documentation updated
- [ ] Tests added/updated
- [ ] All tests passing locally
```

---

## 🐛 Reporting Issues

### Issue Template:

```markdown
## Bug Description
Clear description of the bug

## Steps to Reproduce
1. Step 1
2. Step 2
3. Step 3

## Expected Behavior
What should happen

## Actual Behavior
What actually happens

## Environment
- OS: [e.g., Ubuntu 20.04]
- Python Version: [e.g., 3.9]
- Appium Version: [e.g., 2.0.0]
- Device: [e.g., Android Emulator API 33]

## Screenshots/Logs
Add relevant screenshots or logs
```

---

## 🔍 Code Review Checklist

### For Reviewers:
- [ ] Code follows project conventions
- [ ] Tests are comprehensive
- [ ] Documentation is clear and updated
- [ ] No hardcoded values (use variables)
- [ ] Error handling is appropriate
- [ ] Performance considerations addressed
- [ ] Security best practices followed

---

## 📚 Resources for Contributors

- [Robot Framework User Guide](https://robotframework.org/robotframework/latest/RobotFrameworkUserGuide.html)
- [Appium Documentation](http://appium.io/docs/en/latest/)
- [AppiumLibrary Keywords](https://serhatbolsu.github.io/robotframework-appiumlibrary/AppiumLibrary.html)
- [Git Best Practices](https://git-scm.com/book/en/v2)

---

## 🎯 Areas for Contribution

### High Priority:
- [ ] Add more test cases for common scenarios
- [ ] Improve error handling in keywords
- [ ] Add data-driven testing examples
- [ ] Create Page Object Model examples

### Medium Priority:
- [ ] Add CI/CD pipeline configuration
- [ ] Integrate with test management tools
- [ ] Add performance testing capabilities
- [ ] Create test data management utilities

### Low Priority:
- [ ] Add more documentation examples
- [ ] Create video tutorials
- [ ] Translate documentation to other languages
- [ ] Add more utility keywords

---

## 💬 Communication

### Questions or Discussions:
- Open an issue with label `question`
- Tag relevant team members
- Be respectful and constructive

### Getting Help:
- Check existing documentation first
- Search closed issues
- Ask in discussions section
- Contact maintainers

---

## ✅ Definition of Done

A contribution is considered complete when:
- [ ] Code is written and tested
- [ ] Tests are passing
- [ ] Documentation is updated
- [ ] Code is reviewed and approved
- [ ] No merge conflicts
- [ ] CI/CD pipeline passes (if configured)

---

**Thank you for contributing! 🙏**
