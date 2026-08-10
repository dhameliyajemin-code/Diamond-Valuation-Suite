@echo off
cd /d "%~dp0"

echo =========================================
echo  Git Push Helper (Diamond-Valuation-Suite)
echo =========================================
echo.

:: Show status of files in this repo
echo Repository Status:
echo -----------------------------------------
git status -s
echo -----------------------------------------
echo.

:: Stage changes
echo Staging changes...
git add -A
echo.

:: Message prompt
set "msg="
set /p msg="Enter commit message (press Enter for 'quick update'): "
if "%msg%"=="" set msg=quick update

echo.
echo Committing changes...
git commit -m "%msg%"
echo.

echo Pushing to GitHub...
git push
echo.

echo =========================================
echo  Process completed!
echo =========================================
pause
