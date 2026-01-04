# Безопасный push с токеном
# ВАЖНО: Не делитесь этим скриптом с токеном!

param(
    [Parameter(Mandatory=$true)]
    [string]$GitHubToken,
    
    [Parameter(Mandatory=$false)]
    [string]$RepoUrl = ""
)

Write-Host "=== Настройка push с токеном ===" -ForegroundColor Green

# Проверка, что мы в правильной папке
if (-not (Test-Path "index.html")) {
    Write-Host "ОШИБКА: index.html не найден. Убедитесь, что вы в папке проекта!" -ForegroundColor Red
    exit 1
}

# Проверка remote
Write-Host "`n1. Проверка remote..." -ForegroundColor Yellow
$remote = git remote -v

if ([string]::IsNullOrEmpty($remote)) {
    if ([string]::IsNullOrEmpty($RepoUrl)) {
        Write-Host "Remote не настроен. Введите URL репозитория:" -ForegroundColor Yellow
        Write-Host "Пример: https://github.com/nazar2210/my-portfolio.git" -ForegroundColor Gray
        $RepoUrl = Read-Host "URL репозитория"
    }
    
    # Добавляем токен в URL для авторизации
    $urlWithToken = $RepoUrl -replace 'https://', "https://$GitHubToken@"
    git remote add origin $urlWithToken
    Write-Host "Remote добавлен с токеном!" -ForegroundColor Green
} else {
    Write-Host "Remote уже настроен. Обновляем с токеном..." -ForegroundColor Yellow
    $currentUrl = (git remote get-url origin)
    if ($currentUrl -notlike "*@*") {
        $urlWithToken = $currentUrl -replace 'https://', "https://$GitHubToken@"
        git remote set-url origin $urlWithToken
        Write-Host "Remote обновлен с токеном!" -ForegroundColor Green
    }
}

Write-Host "`n2. Добавление изменений..." -ForegroundColor Yellow
git add .

Write-Host "`n3. Создание коммита..." -ForegroundColor Yellow
$commitMessage = "Update: Fix CSS and JS paths for Render"
git commit -m $commitMessage

if ($LASTEXITCODE -ne 0) {
    Write-Host "Нет изменений для коммита или ошибка." -ForegroundColor Yellow
}

Write-Host "`n4. Отправка на GitHub..." -ForegroundColor Yellow
git push --set-upstream origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✅ УСПЕХ! Изменения отправлены на GitHub!" -ForegroundColor Green
    Write-Host "Render автоматически обновит сайт через 1-2 минуты." -ForegroundColor Cyan
    
    # Удаляем токен из URL для безопасности
    $currentUrl = (git remote get-url origin)
    $urlWithoutToken = $currentUrl -replace "https://[^@]+@", "https://"
    git remote set-url origin $urlWithoutToken
    Write-Host "Токен удален из настроек для безопасности." -ForegroundColor Green
} else {
    Write-Host "`n❌ ОШИБКА при отправке." -ForegroundColor Red
    Write-Host "Проверьте:" -ForegroundColor Yellow
    Write-Host "- Правильность токена" -ForegroundColor Gray
    Write-Host "- URL репозитория" -ForegroundColor Gray
    Write-Host "- Права токена (repo)" -ForegroundColor Gray
}

Write-Host "`n=== Готово ===" -ForegroundColor Green
