@echo off
chcp 65001 >nul
cd /d "%~dp0"

if not exist .env.token (
    echo ERROR: .env.token file not found!
    echo.
    echo Create .env.token file with your GitHub token:
    echo   ghp_your_token_here
    echo.
    pause
    exit /b 1
)

for /f "delims=" %%a in (.env.token) do set TOKEN=%%a

set REPO_URL=https://github.com/nazar2210/my-portfolio.git
set REPO_URL_WITH_TOKEN=https://%TOKEN%@github.com/nazar2210/my-portfolio.git

echo === Git Setup and Push to GitHub ===
echo.

if not exist index.html (
    echo ERROR: index.html not found!
    pause
    exit /b 1
)

echo 1. Checking Git repository...
if not exist .git (
    echo Initializing Git repository...
    git init
    git branch -M main
) else (
    echo Git repository already exists
)

echo.
echo 2. Setting up remote...
git remote remove origin 2>nul
git remote add origin %REPO_URL_WITH_TOKEN%
echo Remote configured with token

echo.
echo 3. Adding all files...
git add .

echo.
echo 4. Creating commit...
git commit -m "Update: Portfolio website" 2>nul
if errorlevel 1 (
    echo No changes to commit (maybe already committed)
) else (
    echo Commit created successfully
)

echo.
echo 5. Pushing to GitHub...
git push --set-upstream origin main

if errorlevel 1 (
    echo.
    echo ERROR: Push failed to GitHub
    echo Check:
    echo - Repository exists on GitHub: %REPO_URL%
    echo - Token has repo access permissions
) else (
    echo.
    echo SUCCESS! Changes pushed to GitHub!
    echo Repository: %REPO_URL%
    
    rem Remove token from URL for security
    git remote set-url origin %REPO_URL%
    echo Token removed from config for security
)

echo.
echo === Done ===
pause
