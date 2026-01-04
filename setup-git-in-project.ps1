# Настройка Git в правильной папке проекта

$projectPath = "C:\Users\nazar\OneDrive\Рабочий стол\мой сайт визитка"

Write-Host "Переход в папку проекта..." -ForegroundColor Yellow
Set-Location $projectPath

$token = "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"
$repoUrl = "https://github.com/nazar2210/my-portfolio.git"
$repoUrlWithToken = "https://$token@github.com/nazar2210/my-portfolio.git"

Write-Host "Проверка Git..." -ForegroundColor Yellow
if (-not (Test-Path ".git")) {
    Write-Host "Инициализация Git репозитория..." -ForegroundColor Yellow
    git init
    git branch -M main
    Write-Host "Git репозиторий инициализирован" -ForegroundColor Green
} else {
    Write-Host "Git репозиторий уже существует" -ForegroundColor Green
}

Write-Host "Проверка remote..." -ForegroundColor Yellow
$remote = git remote -v 2>$null
if ([string]::IsNullOrEmpty($remote)) {
    Write-Host "Добавление remote..." -ForegroundColor Yellow
    git remote add origin $repoUrlWithToken
    Write-Host "Remote добавлен с токеном" -ForegroundColor Green
} else {
    Write-Host "Remote уже настроен. Обновляем с токеном..." -ForegroundColor Yellow
    git remote set-url origin $repoUrlWithToken
    Write-Host "Remote обновлен с токеном" -ForegroundColor Green
}

Write-Host "Добавление всех файлов проекта..." -ForegroundColor Yellow
git add .

Write-Host "Создание коммита..." -ForegroundColor Yellow
git commit -m "Update: Portfolio website" 2>&1 | Out-Null

if ($LASTEXITCODE -eq 0) {
    Write-Host "Коммит создан успешно" -ForegroundColor Green
} else {
    Write-Host "Нет изменений для коммита (возможно, все уже закоммичено)" -ForegroundColor Yellow
}

Write-Host "Отправка на GitHub..." -ForegroundColor Yellow
git push --set-upstream origin main 2>&1 | Out-Null

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "УСПЕХ! Изменения отправлены на GitHub!" -ForegroundColor Green
    Write-Host "Репозиторий: $repoUrl" -ForegroundColor Cyan
    
    # Удаляем токен из URL для безопасности
    git remote set-url origin $repoUrl
    Write-Host "Токен удален из настроек для безопасности" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "ОШИБКА при отправке." -ForegroundColor Red
    Write-Host "Проверьте:" -ForegroundColor Yellow
    Write-Host "- Репозиторий существует на GitHub: $repoUrl" -ForegroundColor Gray
    Write-Host "- Токен имеет права доступа repo" -ForegroundColor Gray
    
    # Удаляем токен из URL для безопасности
    git remote set-url origin $repoUrl
}
