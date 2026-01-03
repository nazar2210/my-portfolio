@echo off
chcp 65001 >nul
echo ========================================
echo  Локальные серверы для разработки
echo ========================================
echo.
echo Выберите сервер для запуска:
echo.
echo 1. Node.js + Express (порт 3000)
echo 2. Node.js Live Server (порт 3000)
echo 3. Node.js HTTP Server (порт 3000)
echo 4. Python HTTP Server (порт 8000)
echo 5. PHP встроенный сервер (порт 8080)
echo 6. Запустить все серверы (разные порты)
echo.
set /p choice="Введите номер (1-6): "

if "%choice%"=="1" (
    echo.
    echo Запуск Node.js Express сервера...
    npm start
) else if "%choice%"=="2" (
    echo.
    echo Запуск Live Server...
    npm run live-server
) else if "%choice%"=="3" (
    echo.
    echo Запуск HTTP Server...
    npm run http-server
) else if "%choice%"=="4" (
    echo.
    echo Запуск Python HTTP Server...
    python server-python.py
) else if "%choice%"=="5" (
    echo.
    echo Запуск PHP сервера...
    php -S localhost:8080
) else if "%choice%"=="6" (
    echo.
    echo Запуск всех серверов в отдельных окнах...
    start "Node Express" cmd /k "npm start"
    timeout /t 2 /nobreak >nul
    start "Python Server" cmd /k "python server-python.py"
    timeout /t 2 /nobreak >nul
    start "PHP Server" cmd /k "php -S localhost:8080"
    echo.
    echo Все серверы запущены!
    echo - Node.js: http://localhost:3000
    echo - Python: http://localhost:8000
    echo - PHP: http://localhost:8080
) else (
    echo Неверный выбор!
    pause
)

