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

echo Pushing changes to GitHub...
echo.

git remote remove origin 2>nul
git remote add origin %REPO_URL_WITH_TOKEN%

git add .
git commit -m "Update: Latest changes" 2>nul
git push --set-upstream origin main

if errorlevel 1 (
    echo.
    echo Error occurred during push.
) else (
    echo.
    echo SUCCESS! Changes pushed to GitHub!
    git remote set-url origin %REPO_URL%
)

echo.
pause
