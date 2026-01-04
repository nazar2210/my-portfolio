@echo off
cd /d "%~dp0"
echo Creating .env.token file...
echo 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> .env.token
echo.
echo File created in: %CD%
dir .env.token
echo.
echo File created successfully!
pause
