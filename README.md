# QA Automation Framework - Appium & Robot Framework

## 📱 Introduction

Proyek ini adalah framework otomasi pengujian untuk aplikasi mobile menggunakan **Appium** dan **Robot Framework**. Framework ini mendukung pengujian otomatis untuk platform **Android** dan **iOS**, memungkinkan tim QA untuk menjalankan test case secara konsisten dan efisien.

### Business Values
- ✅ Automated testing untuk platform Android dan iOS
- ✅ Mengurangi kesalahan akibat pengujian manual
- ✅ Mempercepat proses rilis aplikasi
- ✅ Pengujian konsisten di seluruh perangkat dan versi aplikasi
- ✅ Framework yang dapat diperluas untuk pengujian masa depan

---

## 🛠️ Teknologi yang Digunakan

### Core Framework & Runtime
| Teknologi | Versi | Deskripsi |
|-----------|-------|-----------|
| **Python** | 3.12.3 | Bahasa pemrograman untuk menjalankan framework |
| **Robot Framework** | 6.1.1 | Framework untuk menulis dan menjalankan test automation |
| **Node.js** | 22.20.0 | Runtime untuk Appium Server |
| **npm** | 11.6.1 | Package manager untuk Node.js |

### Mobile Testing (Appium)
| Teknologi | Versi | Deskripsi |
|-----------|-------|-----------|
| **Appium Server** | 3.0.2 | Server untuk otomasi aplikasi mobile (Android & iOS) |
| **Appium Python Client** | 2.11.1 | Python client untuk berkomunikasi dengan Appium Server |
| **AppiumLibrary** | 2.0.0 | Library Robot Framework untuk integrasi dengan Appium |
| **UiAutomator2 Driver** | 5.0.3 | Automation driver untuk Android |
| **Espresso Driver** | 5.0.3 | Alternative Android automation driver |
| **XCUITest Driver** | - | Automation driver untuk iOS (macOS only) |

### Web Testing
| Teknologi | Versi | Deskripsi |
|-----------|-------|-----------|
| **SeleniumLibrary** | 6.1.3 | Library Robot Framework untuk web testing |
| **Selenium** | 4.35.0 | Web automation framework |
| **Chrome** | 140.0.7339.207 | Browser untuk web testing |
| **webdriver-manager** | 4.0.2 | Auto-manage ChromeDriver untuk web testing |

### Additional Libraries
| Teknologi | Versi | Deskripsi |
|-----------|-------|-----------|
| **robotframework-pabot** | 2.16.0 | Parallel test execution untuk Robot Framework |
| **robotframework-requests** | 0.9.5 | HTTP/REST API testing library |
| **pytest** | 7.4.0 | Python testing framework |
| **Pillow** | 10.0.0 | Python imaging library untuk screenshot |

### Development Tools
| Teknologi | Versi | Deskripsi |
|-----------|-------|-----------|
| **Git** | 2.43.0 | Version control system |
| **Java (OpenJDK)** | 17.0.16 | Required untuk Android SDK |
| **Android SDK** | Latest | Android development kit (ANDROID_HOME configured) |

---

## 📁 Struktur Folder

```
QATesting/
├── config/                      # Konfigurasi untuk Android dan iOS
│   ├── android_config.json      # Konfigurasi Appium untuk Android
│   └── ios_config.json          # Konfigurasi Appium untuk iOS
├── resources/                   # Resource files dan keywords
│   └── common_keywords.robot    # Reusable keywords untuk testing
├── tests/                       # Test cases
│   ├── android/                 # Test cases untuk Android
│   │   └── test_android_sample.robot
│   └── ios/                     # Test cases untuk iOS
│       └── test_ios_sample.robot
├── results/                     # Test results (auto-generated)
├── screenshots/                 # Screenshots (auto-generated)
├── .gitignore                   # Git ignore file
├── requirements.txt             # Python dependencies
└── README.md                    # Dokumentasi proyek
```

---

## 🚀 Prerequisites

Sebelum memulai, pastikan Anda telah menginstal:

### 1. **Python 3.8+**
```bash
python --version
```

### 2. **Node.js & npm** (untuk Appium)
```bash
node --version
npm --version
```

### 3. **Java JDK** (untuk Android)
```bash
java -version
```

### 4. **Android SDK** (untuk Android testing)
- Install Android Studio
- Set environment variable `ANDROID_HOME`

### 5. **Xcode** (untuk iOS testing - hanya di macOS)
```bash
xcode-select --install
```

---

## 📦 Installation

### Step 1: Clone Repository
```bash
git clone <repository-url>
cd QATesting
```

### Step 2: Install Python Dependencies
```bash
pip install -r requirements.txt
```

### Step 3: Install Appium
```bash
npm install -g appium
appium -v
```

### Step 4: Install Appium Drivers
```bash
# Install UiAutomator2 driver untuk Android
appium driver install uiautomator2

# Install XCUITest driver untuk iOS (hanya di macOS)
appium driver install xcuitest
```

### Step 5: Verify Installation
```bash
appium driver list
```

---

## ⚙️ Configuration

### Android Configuration
Edit file `config/android_config.json`:
```json
{
  "platformName": "Android",
  "platformVersion": "13.0",
  "deviceName": "Android Emulator",
  "app": "/path/to/your/app.apk",
  "appPackage": "com.example.app",
  "appActivity": ".MainActivity"
}
```

### iOS Configuration
Edit file `config/ios_config.json`:
```json
{
  "platformName": "iOS",
  "platformVersion": "16.0",
  "deviceName": "iPhone 14",
  "app": "/path/to/your/app.app",
  "bundleId": "com.example.app"
}
```

---

## 🏃 Running Tests

### Step 1: Start Appium Server
```bash
appium
```

### Step 2: Run Android Tests
```bash
robot --outputdir results tests/android/test_android_sample.robot
```

### Step 3: Run iOS Tests
```bash
robot --outputdir results tests/ios/test_ios_sample.robot
```

### Step 4: Run All Tests
```bash
robot --outputdir results tests/
```

### Step 5: Run Tests with Tags
```bash
# Run smoke tests only
robot --outputdir results --include smoke tests/

# Run regression tests only
robot --outputdir results --include regression tests/
```

---

## 📊 Test Reports

Setelah menjalankan test, Robot Framework akan menghasilkan:
- **report.html** - Test execution report dengan visualisasi
- **log.html** - Detailed log dari setiap test step
- **output.xml** - Raw test results dalam format XML

File-file ini akan tersimpan di folder `results/`.

---

## 📝 Writing Test Cases

### Contoh Test Case Structure:
```robot
*** Settings ***
Documentation    Deskripsi test suite
Resource         ../../resources/common_keywords.robot
Suite Setup      Setup Android Test    ${APP_PATH}    ${APP_PACKAGE}    ${APP_ACTIVITY}
Suite Teardown   Teardown Test

*** Variables ***
${APP_PATH}         /path/to/app.apk
${BTN_LOGIN}        id=btnLogin

*** Test Cases ***
TC001 - Verify Login
    [Documentation]    Verifikasi fungsi login
    [Tags]    smoke
    Wait And Click Element    ${BTN_LOGIN}
    Element Should Be Visible    ${LBL_WELCOME}
```

---

## 🔧 Common Keywords

Framework ini menyediakan reusable keywords di `resources/common_keywords.robot`:

| Keyword | Deskripsi |
|---------|-----------|
| `Setup Android Test` | Initialize Appium untuk Android |
| `Setup iOS Test` | Initialize Appium untuk iOS |
| `Teardown Test` | Close aplikasi dan cleanup |
| `Wait And Click Element` | Tunggu element muncul dan klik |
| `Wait And Input Text` | Tunggu element muncul dan input text |
| `Verify Element Text` | Verifikasi text pada element |
| `Swipe Up` | Swipe dari bawah ke atas |
| `Swipe Down` | Swipe dari atas ke bawah |

---

## 🐛 Troubleshooting

### Issue 1: Appium Server Not Running
**Solution:**
```bash
appium --allow-insecure chromedriver_autodownload
```

### Issue 2: Device Not Found
**Solution:**
```bash
# Untuk Android
adb devices

# Untuk iOS
xcrun simctl list devices
```

### Issue 3: Element Not Found
**Solution:**
- Gunakan Appium Inspector untuk menemukan locator yang benar
- Tingkatkan timeout value
- Pastikan aplikasi sudah fully loaded

### Issue 4: Version Compatibility
**Solution:**
- Pastikan versi Appium, Robot Framework, dan AppiumLibrary kompatibel
- Lihat `requirements.txt` untuk versi yang direkomendasikan

---

## 🔒 Risks & Mitigations

| Risk | Mitigation |
|------|------------|
| Versi Appium dan Robot Framework tidak kompatibel | Gunakan versi yang sudah ditest di `requirements.txt` |
| Emulator tidak konsisten | Gunakan perangkat fisik atau cloud testing platform (Sauce Labs, BrowserStack) |
| Koneksi jaringan lambat menyebabkan timeout | Tingkatkan timeout setting di konfigurasi Appium |
| Element locator berubah | Gunakan accessibility ID atau resource ID yang stabil |

---

## 📚 Resources

- [Appium Official Documentation](http://appium.io/docs/en/latest/)
- [Robot Framework Documentation](https://robotframework.org/robotframework/)
- [AppiumLibrary Documentation](https://serhatbolsu.github.io/robotframework-appiumlibrary/AppiumLibrary.html)
- [Appium Inspector](https://github.com/appium/appium-inspector)

---

## 👥 Contributors

Proyek ini dikembangkan untuk automated testing aplikasi mobile dengan kolaborasi tim QA.

**Reviewers:**
- muhammadandika@refactory.id
- bayuagung@refactory.id

---

## 📄 License

This project is created for QA automation testing purposes.

---

## 🎯 Next Steps

1. ✅ Setup framework dan struktur proyek
2. ⏳ Tambahkan test cases sesuai requirement aplikasi
3. ⏳ Integrasikan dengan CI/CD pipeline
4. ⏳ Tambahkan parallel testing dengan Pabot
5. ⏳ Setup cloud testing platform untuk device coverage

---

**Happy Testing! 🚀**
