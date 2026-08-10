@echo off
:: Navigate to the project root (one level up from this script's directory)
cd /d "%~dp0.."

echo =========================================
echo  Git Automated Push Helper
echo =========================================
echo.

:: Show current status
echo Current Git Status:
echo -----------------------------------------
git status -s
echo -----------------------------------------
echo.

:: Stage all changes
echo Staging all changes...
git add -A
echo.

:: Prompt for commit message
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
