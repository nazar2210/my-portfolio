@echo off
echo Removing files with tokens from Git...
echo.

git rm --cached .env.token.txt 2>nul
git rm --cached create-token-file.bat 2>nul
git rm --cached create-env-token.bat 2>nul

echo Files removed from Git index.
echo.
echo Now creating a new commit without these files...
echo.

git add .gitignore
git commit -m "Remove token files from repository"

echo.
echo Done! Now try pushing again.
pause
