@echo off
echo ============================================
echo  Learning Log - Automated Setup
echo ============================================
echo.

cd /d "%~dp0"

echo [1/5] Creating virtual environment...
python -m venv django_venv
if errorlevel 1 (
    echo ERROR: Python not found. Make sure Python is installed.
    pause
    exit /b 1
)
echo     Done\!

echo [2/5] Installing dependencies (takes ~1 min)...
call django_venv\Scripts\activate.bat
pip install -r requirements.txt --quiet
if errorlevel 1 (
    echo ERROR: Failed to install requirements.
    pause
    exit /b 1
)
echo     Done\!

echo [3/5] Running database migrations...
python manage.py migrate
if errorlevel 1 (
    echo ERROR: Migrations failed.
    pause
    exit /b 1
)
echo     Done\!

echo [4/5] Creating admin account...
set DJANGO_SUPERUSER_USERNAME=admin
set DJANGO_SUPERUSER_EMAIL=admin@example.com
set DJANGO_SUPERUSER_PASSWORD=admin1234
python manage.py createsuperuser --noinput
echo     Done\!

echo [5/5] Setup complete\!
echo.
echo ============================================
echo  SUCCESS - Your app is ready\!
echo ============================================
echo.
echo  Double-click run_server.bat to start the app.
echo.
echo  Admin panel: http://127.0.0.1:8000/admin
echo    Username: admin
echo    Password: admin1234
echo.
pause
