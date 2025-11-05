@echo off
echo Checking for updates...
cd /d "C:\Path\To\Your\App"

git pull origin main
if %ERRORLEVEL% NEQ 0 (
    echo Failed to update from Git
    pause
    exit /b 1
)

echo Installing dependencies...
pip install -r requirements.txt --quiet
if %ERRORLEVEL% NEQ 0 (
    echo Failed to install dependencies
    pause
    exit /b 1
)

echo Update complete!