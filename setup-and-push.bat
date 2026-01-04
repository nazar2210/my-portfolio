@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo === Настройка Git и отправка на GitHub ===
echo.

set TOKEN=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
set REPO_URL=https://github.com/nazar2210/my-portfolio.git
set REPO_URL_WITH_TOKEN=https://%TOKEN%@github.com/nazar2210/my-portfolio.git

if not exist index.html (
    echo ОШИБКА: index.html не найден!
    pause
    exit /b 1
)

echo 1. Проверка Git репозитория...
if not exist .git (
    echo Инициализация Git репозитория...
    git init
    git branch -M main
) else (
    echo Git репозиторий уже существует
)

echo.
echo 2. Настройка remote...
git remote remove origin 2>nul
git remote add origin %REPO_URL_WITH_TOKEN%
echo Remote настроен с токеном

echo.
echo 3. Добавление всех файлов...
git add .

echo.
echo 4. Создание коммита...
git commit -m "Update: Portfolio website" 2>nul
if errorlevel 1 (
    echo Нет изменений для коммита (возможно, все уже закоммичено)
) else (
    echo Коммит создан успешно
)

echo.
echo 5. Отправка на GitHub...
git push --set-upstream origin main

if errorlevel 1 (
    echo.
    echo ОШИБКА при отправке на GitHub
    echo Проверьте:
    echo - Репозиторий существует на GitHub: %REPO_URL%
    echo - Токен имеет права доступа (repo)
) else (
    echo.
    echo УСПЕХ! Изменения отправлены на GitHub!
    echo Репозиторий: %REPO_URL%
    
    rem Удаляем токен из URL для безопасности
    git remote set-url origin %REPO_URL%
    echo Токен удален из настроек для безопасности
)

echo.
echo === Готово ===
pause
