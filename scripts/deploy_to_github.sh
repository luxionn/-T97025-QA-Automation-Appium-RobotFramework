#!/bin/bash

# Automated GitHub Deployment Script for luxionn
# Repository: QA-Automation-Appium-RobotFramework

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                                                                ║"
echo "║        🚀 GitHub Deployment Script - luxionn 🚀               ║"
echo "║                                                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Configuration
GITHUB_USERNAME="luxionn"
REPO_NAME="QA-Automation-Appium-RobotFramework"
REPO_URL="https://github.com/${GITHUB_USERNAME}/${REPO_NAME}.git"

echo "📋 Configuration:"
echo "   GitHub Username: ${GITHUB_USERNAME}"
echo "   Repository Name: ${REPO_NAME}"
echo "   Repository URL: ${REPO_URL}"
echo ""

# Check if git is initialized
if [ ! -d .git ]; then
    echo "❌ Error: Not a git repository!"
    echo "   Run: git init"
    exit 1
fi

echo "✅ Git repository detected"
echo ""

# Check if remote already exists
if git remote | grep -q "origin"; then
    echo "⚠️  Remote 'origin' already exists"
    echo "   Current remote:"
    git remote -v
    echo ""
    read -p "   Do you want to remove and re-add? (y/n): " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git remote remove origin
        echo "   ✅ Removed old remote"
    else
        echo "   ℹ️  Keeping existing remote"
    fi
fi

# Add remote if not exists
if ! git remote | grep -q "origin"; then
    echo "🔗 Adding remote repository..."
    git remote add origin ${REPO_URL}
    echo "   ✅ Remote added: ${REPO_URL}"
else
    echo "ℹ️  Remote 'origin' already configured"
fi

echo ""

# Show current branch
CURRENT_BRANCH=$(git branch --show-current)
echo "📌 Current branch: ${CURRENT_BRANCH}"

# Rename to main if needed
if [ "${CURRENT_BRANCH}" != "main" ]; then
    read -p "   Rename branch to 'main'? (y/n): " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git branch -M main
        echo "   ✅ Branch renamed to 'main'"
        CURRENT_BRANCH="main"
    fi
fi

echo ""

# Show what will be pushed
echo "📦 Files to be pushed:"
git log --oneline -5
echo ""

# Confirm push
echo "⚠️  IMPORTANT:"
echo "   1. Make sure you have created the repository on GitHub:"
echo "      https://github.com/new"
echo ""
echo "   2. Repository name should be: ${REPO_NAME}"
echo ""
echo "   3. You will need your GitHub Personal Access Token"
echo "      (not your password!)"
echo ""
echo "   Get token at: https://github.com/settings/tokens"
echo ""

read -p "Ready to push to GitHub? (y/n): " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ Deployment cancelled"
    exit 1
fi

echo ""
echo "🚀 Pushing to GitHub..."
echo ""

# Push to GitHub
if git push -u origin ${CURRENT_BRANCH}; then
    echo ""
    echo "╔════════════════════════════════════════════════════════════════╗"
    echo "║                                                                ║"
    echo "║              ✅ DEPLOYMENT SUCCESSFUL! ✅                      ║"
    echo "║                                                                ║"
    echo "╚════════════════════════════════════════════════════════════════╝"
    echo ""
    echo "🎉 Your repository is now live at:"
    echo "   https://github.com/${GITHUB_USERNAME}/${REPO_NAME}"
    echo ""
    echo "📋 Next Steps:"
    echo "   1. ✅ Verify files at: https://github.com/${GITHUB_USERNAME}/${REPO_NAME}"
    echo "   2. ⏳ Invite collaborators:"
    echo "      - muhammadandika@refactory.id"
    echo "      - bayuagung@refactory.id"
    echo "   3. ⏳ Record video with jam.dev (max 90s)"
    echo "   4. ⏳ Send notification email"
    echo ""
    echo "📖 See DEPLOY_NOW.md for detailed next steps"
    echo ""
else
    echo ""
    echo "╔════════════════════════════════════════════════════════════════╗"
    echo "║                                                                ║"
    echo "║              ❌ DEPLOYMENT FAILED! ❌                          ║"
    echo "║                                                                ║"
    echo "╚════════════════════════════════════════════════════════════════╝"
    echo ""
    echo "🔍 Possible issues:"
    echo "   1. Repository not created on GitHub yet"
    echo "      → Create at: https://github.com/new"
    echo ""
    echo "   2. Authentication failed"
    echo "      → Use Personal Access Token, not password"
    echo "      → Get token: https://github.com/settings/tokens"
    echo ""
    echo "   3. Remote URL incorrect"
    echo "      → Check: git remote -v"
    echo ""
    echo "📖 See DEPLOY_NOW.md for troubleshooting"
    echo ""
    exit 1
fi
