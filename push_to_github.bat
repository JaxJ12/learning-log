@echo off
cd /d "%~dp0"
echo ============================================
echo  Learning Log - Push to GitHub
echo ============================================
echo.
set /p REPO_URL="Paste your GitHub repo URL and press Enter: "
echo.
echo Connecting to GitHub...
git remote remove origin 2>nul
git remote add origin %REPO_URL%
echo.
echo Pushing to GitHub...
git push -u origin main
if errorlevel 1 (
    echo.
    echo If you see an authentication error, make sure you are logged
    echo into GitHub in your browser. Git may open a login window.
    pause
    exit /b 1
)
echo.
echo ============================================
echo  SUCCESS - Code is on GitHub\!
echo ============================================
echo.
echo  Now go to https://render.com to deploy.
echo  See DEPLOY_INSTRUCTIONS.txt for next steps.
echo.
pause
