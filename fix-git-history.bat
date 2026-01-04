@echo off
echo Fixing Git history - removing token files...
echo.

echo Removing files from Git index...
git rm --cached .env.token.txt 2>nul
git rm --cached create-token-file.bat 2>nul
git rm --cached create-env-token.bat 2>nul

echo.
echo Adding .gitignore update...
git add .gitignore

echo.
echo Creating commit to remove token files...
git commit -m "Remove token files and update .gitignore"

echo.
echo ==========================================
echo IMPORTANT: GitHub will still block push because
echo tokens exist in previous commits!
echo.
echo You have 2 options:
echo.
echo Option 1: Use GitHub's bypass link (easier)
echo Open this URL and allow the secret:
echo https://github.com/nazar2210/my-portfolio/security/secret-scanning/unblock-secret/37nB8pa53h6Hz0AUXzSHnj3sNXp
echo.
echo Option 2: Create a fresh repository (cleaner)
echo Delete .git folder and start fresh
echo.
echo ==========================================
pause
