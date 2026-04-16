@echo off
cd /d "%~dp0"
call django_venv\Scripts\activate.bat
echo.
echo Checking Django setup...
python manage.py check
if errorlevel 1 (
    echo.
    echo ERROR FOUND - copy everything above and send it to Claude.
    pause
    exit /b 1
)
echo.
echo ============================================
echo  Server is starting...
echo  WAIT until you see the line:
echo  "Starting development server at http://..."
echo  THEN open your browser and go to:
echo  http://127.0.0.1:8080
echo ============================================
echo.
python manage.py runserver 8080
pause
