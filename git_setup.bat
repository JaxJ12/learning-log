@echo off
cd /d "%~dp0"
echo ============================================
echo  Learning Log - Git Setup
echo ============================================
echo.

git --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Git not found. Download from: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo Setting git identity...
git config --global user.email "student@baylor.edu"
git config --global user.name "Learning Log"

echo Removing any broken git folder...
if exist ".git" rmdir /s /q ".git"

echo Initializing fresh git repository...
git init
git branch -M main

echo.
echo Staging files...
git add -A

echo.
echo Committing...
git commit -m "Initial commit - Learning Log Django project"

echo.
echo ============================================
echo  SUCCESS - Local repo is ready\!
echo ============================================
echo.
echo Now run push_to_github.bat with:
echo   https://github.com/JaxJ12/learning-log.git
echo.
pause
