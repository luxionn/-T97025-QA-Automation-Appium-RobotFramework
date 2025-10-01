# 🚀 GitHub Setup Guide

Panduan untuk upload project ke GitHub dan invite collaborators.

---

## 📝 Step-by-Step Guide

### Step 1: Create GitHub Repository

1. Login ke [GitHub](https://github.com)
2. Click tombol **"+"** di pojok kanan atas → **"New repository"**
3. Isi detail repository:
   - **Repository name**: `QA-Automation-Appium-RobotFramework`
   - **Description**: `Mobile QA Automation Framework using Appium and Robot Framework for Android and iOS testing`
   - **Visibility**: Public atau Private (sesuai kebutuhan)
   - **JANGAN** centang "Initialize this repository with a README" (karena sudah ada)
4. Click **"Create repository"**

---

### Step 2: Connect Local Repository to GitHub

Setelah repository dibuat, GitHub akan menampilkan instruksi. Jalankan command berikut di terminal:

```bash
cd /home/luxion/Desktop/QATesting

# Add remote repository
git remote add origin https://github.com/YOUR_USERNAME/QA-Automation-Appium-RobotFramework.git

# Rename branch to main (optional, recommended)
git branch -M main

# Push to GitHub
git push -u origin main
```

**Note:** Ganti `YOUR_USERNAME` dengan username GitHub Anda.

---

### Step 3: Verify Upload

1. Refresh halaman repository di GitHub
2. Pastikan semua file sudah terupload:
   - ✅ README.md
   - ✅ requirements.txt
   - ✅ config/
   - ✅ resources/
   - ✅ tests/
   - ✅ .gitignore
   - ✅ INSTALLATION_GUIDE.md

---

### Step 4: Invite Collaborators

#### Method 1: Via GitHub Web Interface

1. Buka repository di GitHub
2. Click tab **"Settings"**
3. Di sidebar kiri, click **"Collaborators"**
4. Click tombol **"Add people"**
5. Masukkan email atau username:
   - `muhammadandika@refactory.id`
   - `bayuagung@refactory.id`
6. Click **"Add [username] to this repository"**
7. Collaborator akan menerima email invitation

#### Method 2: Via GitHub CLI (jika sudah install)

```bash
# Install GitHub CLI (jika belum)
# Linux:
sudo apt install gh

# macOS:
brew install gh

# Login
gh auth login

# Invite collaborators
gh api \
  --method PUT \
  -H "Accept: application/vnd.github+json" \
  /repos/YOUR_USERNAME/QA-Automation-Appium-RobotFramework/collaborators/muhammadandika

gh api \
  --method PUT \
  -H "Accept: application/vnd.github+json" \
  /repos/YOUR_USERNAME/QA-Automation-Appium-RobotFramework/collaborators/bayuagung
```

---

### Step 5: Add Repository Description and Topics

1. Di halaman repository, click ⚙️ (gear icon) di sebelah "About"
2. Tambahkan:
   - **Description**: `Mobile QA Automation Framework using Appium and Robot Framework`
   - **Topics**: `appium`, `robot-framework`, `qa-automation`, `mobile-testing`, `android`, `ios`, `test-automation`
3. Click **"Save changes"**

---

## 📋 Repository Checklist

Pastikan repository Anda memiliki:

- ✅ **README.md** - Dokumentasi lengkap project
- ✅ **INSTALLATION_GUIDE.md** - Panduan instalasi step-by-step
- ✅ **requirements.txt** - Python dependencies
- ✅ **.gitignore** - Ignore unnecessary files
- ✅ **config/** - Konfigurasi Android dan iOS
- ✅ **resources/** - Reusable keywords
- ✅ **tests/** - Sample test cases
- ✅ **run_tests.sh** - Test runner untuk Linux/macOS
- ✅ **run_tests.bat** - Test runner untuk Windows

---

## 🎥 Recording Video with Jam.dev

Untuk memenuhi requirement recording video:

### Step 1: Install Jam Extension
1. Buka [jam.dev](https://jam.dev)
2. Install browser extension (Chrome/Edge/Firefox)

### Step 2: Record Video
1. Click Jam extension icon
2. Select **"Record video"**
3. Choose screen/window to record
4. **Maximum duration: 90 seconds**

### Step 3: What to Show in Video
Dalam 90 detik, tunjukkan:

1. **Project Structure** (10 detik)
   - Buka folder QATesting
   - Tunjukkan struktur directory

2. **README.md** (15 detik)
   - Scroll README untuk show dokumentasi
   - Highlight teknologi yang digunakan

3. **Configuration Files** (15 detik)
   - Buka `config/android_config.json`
   - Buka `config/ios_config.json`

4. **Test Cases** (20 detik)
   - Buka `tests/android/test_android_sample.robot`
   - Highlight beberapa test cases

5. **GitHub Repository** (20 detik)
   - Buka repository di GitHub
   - Show README preview
   - Show collaborators invited

6. **Closing** (10 detek)
   - Show requirements.txt
   - Show installation guide

### Step 4: Share Video
1. Setelah recording selesai, Jam akan generate link
2. Copy link dan share ke reviewer

---

## 🔗 Quick Commands Reference

```bash
# Clone repository (untuk collaborators)
git clone https://github.com/YOUR_USERNAME/QA-Automation-Appium-RobotFramework.git

# Update repository
git pull origin main

# Make changes and push
git add .
git commit -m "Your commit message"
git push origin main

# Create new branch
git checkout -b feature/new-feature

# View remote
git remote -v

# View commit history
git log --oneline
```

---

## 📧 Email Template untuk Collaborators

Setelah invite collaborators, Anda bisa kirim email:

```
Subject: Invitation to QA Automation Framework Repository

Hi Muhammad Andika & Bayu Agung,

Saya telah membuat QA Automation Framework menggunakan Appium dan Robot Framework untuk mobile testing (Android & iOS).

Repository GitHub:
https://github.com/YOUR_USERNAME/QA-Automation-Appium-RobotFramework

Anda telah diinvite sebagai collaborator. Silakan check email untuk accept invitation.

Project ini mencakup:
✅ Setup Appium & Robot Framework
✅ Sample test cases untuk Android & iOS
✅ Dokumentasi lengkap (README & Installation Guide)
✅ Reusable keywords untuk testing
✅ Test runner scripts

Silakan review dan berikan feedback jika ada.

Terima kasih!
```

---

## ✅ Verification Checklist

Sebelum submit, pastikan:

- [ ] Repository sudah public/accessible
- [ ] README.md tampil dengan baik di GitHub
- [ ] Semua file terupload (tidak ada yang missing)
- [ ] .gitignore bekerja (tidak ada file unnecessary)
- [ ] Collaborators sudah diinvite
- [ ] Repository description dan topics sudah ditambahkan
- [ ] Video recording sudah dibuat (max 90 detik)
- [ ] Video mencakup semua scope yang diminta

---

## 🎯 Next Steps After GitHub Setup

1. ✅ Repository uploaded to GitHub
2. ✅ Collaborators invited
3. ⏳ Wait for collaborators to accept invitation
4. ⏳ Setup CI/CD pipeline (optional)
5. ⏳ Add more test cases based on actual app
6. ⏳ Integrate with test management tools

---

**Happy Collaborating! 🚀**
