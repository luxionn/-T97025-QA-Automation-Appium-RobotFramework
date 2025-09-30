# ⚡ Quick Start Guide

Panduan cepat untuk memulai menggunakan QA Automation Framework.

---

## 🚀 Quick Installation (5 Minutes)

```bash
# 1. Clone repository
git clone <your-repo-url>
cd QATesting

# 2. Install Python dependencies
pip install -r requirements.txt

# 3. Install Appium
npm install -g appium

# 4. Install Appium drivers
appium driver install uiautomator2
appium driver install xcuitest  # macOS only

# 5. Verify installation
appium driver list
```

---

## 🏃 Quick Run

```bash
# Terminal 1: Start Appium server
appium

# Terminal 2: Run tests
# Android
robot --outputdir results tests/android/

# iOS
robot --outputdir results tests/ios/

# Or use test runner
./run_tests.sh android
./run_tests.sh ios
./run_tests.sh all
```

---

## 📁 Quick File Reference

| File | Purpose |
|------|---------|
| `README.md` | 📖 Main documentation |
| `INSTALLATION_GUIDE.md` | 🛠️ Detailed installation steps |
| `GITHUB_SETUP.md` | 🚀 GitHub upload guide |
| `PROJECT_SUMMARY.md` | 📊 Project completion summary |
| `requirements.txt` | 📦 Python dependencies |
| `config/android_config.json` | ⚙️ Android configuration |
| `config/ios_config.json` | ⚙️ iOS configuration |
| `resources/common_keywords.robot` | 🔧 Reusable keywords |
| `tests/android/` | 🤖 Android test cases |
| `tests/ios/` | 🍎 iOS test cases |

---

## 🎯 Quick Commands

```bash
# Run specific test
robot tests/android/test_android_sample.robot

# Run with tags
robot --include smoke tests/

# Generate report only
robot --outputdir results --report report.html --log NONE tests/

# Run in parallel (requires pabot)
pabot --processes 2 tests/

# View test results
open results/report.html  # macOS
xdg-open results/report.html  # Linux
start results/report.html  # Windows
```

---

## 🔧 Quick Configuration

### Update Android App:
Edit `config/android_config.json`:
```json
{
  "app": "/path/to/your/app.apk",
  "appPackage": "com.your.app",
  "appActivity": ".MainActivity"
}
```

### Update iOS App:
Edit `config/ios_config.json`:
```json
{
  "app": "/path/to/your/app.app",
  "bundleId": "com.your.app"
}
```

---

## 🐛 Quick Troubleshooting

| Problem | Solution |
|---------|----------|
| Appium not found | `npm install -g appium` |
| Device not found | `adb devices` (Android) or `xcrun simctl list` (iOS) |
| Element not found | Use Appium Inspector to find correct locator |
| Timeout error | Increase timeout in test or config |
| Import error | `pip install -r requirements.txt` |

---

## 📞 Quick Help

- **Full Documentation**: See `README.md`
- **Installation Help**: See `INSTALLATION_GUIDE.md`
- **GitHub Upload**: See `GITHUB_SETUP.md`
- **Project Status**: See `PROJECT_SUMMARY.md`

---

## 🎥 Video Recording Checklist

- [ ] Record using [jam.dev](https://jam.dev)
- [ ] Max 90 seconds
- [ ] Show project structure
- [ ] Show documentation
- [ ] Show test cases
- [ ] Show GitHub repository
- [ ] Share link with reviewers

---

## 👥 Collaborators

- muhammadandika@refactory.id
- bayuagung@refactory.id

---

**Need more details? Check the full documentation in README.md**
