# PowerShell скрипт для запуска локальных серверов
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Локальные серверы для разработки" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Выберите сервер для запуска:" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Node.js + Express (порт 3000)" -ForegroundColor Green
Write-Host "2. Node.js Live Server (порт 3000)" -ForegroundColor Green
Write-Host "3. Node.js HTTP Server (порт 3000)" -ForegroundColor Green
Write-Host "4. Python HTTP Server (порт 8000)" -ForegroundColor Green
Write-Host "5. PHP встроенный сервер (порт 8080)" -ForegroundColor Green
Write-Host "6. Запустить все серверы (разные порты)" -ForegroundColor Green
Write-Host ""

$choice = Read-Host "Введите номер (1-6)"

switch ($choice) {
    "1" {
        Write-Host "`nЗапуск Node.js Express сервера..." -ForegroundColor Cyan
        npm start
    }
    "2" {
        Write-Host "`nЗапуск Live Server..." -ForegroundColor Cyan
        npm run live-server
    }
    "3" {
        Write-Host "`nЗапуск HTTP Server..." -ForegroundColor Cyan
        npm run http-server
    }
    "4" {
        Write-Host "`nЗапуск Python HTTP Server..." -ForegroundColor Cyan
        python server-python.py
    }
    "5" {
        Write-Host "`nЗапуск PHP сервера..." -ForegroundColor Cyan
        php -S localhost:8080
    }
    "6" {
        Write-Host "`nЗапуск всех серверов в отдельных окнах..." -ForegroundColor Cyan
        Start-Process powershell -ArgumentList "-NoExit", "-Command", "npm start" -WindowStyle Normal
        Start-Sleep -Seconds 2
        Start-Process powershell -ArgumentList "-NoExit", "-Command", "python server-python.py" -WindowStyle Normal
        Start-Sleep -Seconds 2
        Start-Process powershell -ArgumentList "-NoExit", "-Command", "php -S localhost:8080" -WindowStyle Normal
        Write-Host ""
        Write-Host "Все серверы запущены!" -ForegroundColor Green
        Write-Host "- Node.js: http://localhost:3000" -ForegroundColor Yellow
        Write-Host "- Python: http://localhost:8000" -ForegroundColor Yellow
        Write-Host "- PHP: http://localhost:8080" -ForegroundColor Yellow
    }
    default {
        Write-Host "Неверный выбор!" -ForegroundColor Red
    }
}

