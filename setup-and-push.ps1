# Автоматическая настройка Git и отправка на GitHub
# Использование токена: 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

$ErrorActionPreference = "Stop"

Write-Host "=== Настройка Git и отправка на GitHub ===" -ForegroundColor Green

# Токен GitHub
$token = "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"
$repoUrl = "https://github.com/nazar2210/my-portfolio.git"
$repoUrlWithToken = "https://$token@github.com/nazar2210/my-portfolio.git"

# Проверка, что мы в правильной папке
if (-not (Test-Path "index.html")) {
    Write-Host "ОШИБКА: index.html не найден. Убедитесь, что вы в папке проекта!" -ForegroundColor Red
    exit 1
}

# 1. Инициализация Git репозитория (если нужно)
Write-Host "`n1. Проверка Git репозитория..." -ForegroundColor Yellow
if (-not (Test-Path ".git")) {
    Write-Host "Инициализация Git репозитория..." -ForegroundColor Yellow
    git init
    git branch -M main
} else {
    Write-Host "Git репозиторий уже инициализирован" -ForegroundColor Green
}

# 2. Настройка remote
Write-Host "`n2. Настройка remote..." -ForegroundColor Yellow
$remote = git remote -v 2>$null
if ([string]::IsNullOrEmpty($remote)) {
    Write-Host "Добавление remote с токеном..." -ForegroundColor Yellow
    git remote add origin $repoUrlWithToken
    Write-Host "Remote добавлен!" -ForegroundColor Green
} else {
    Write-Host "Remote уже настроен. Обновляем с токеном..." -ForegroundColor Yellow
    git remote set-url origin $repoUrlWithToken
    Write-Host "Remote обновлен!" -ForegroundColor Green
}

# 3. Добавление всех файлов
Write-Host "`n3. Добавление всех файлов..." -ForegroundColor Yellow
git add .
$addedFiles = git status --short
if ($addedFiles) {
    Write-Host "Добавлены файлы:" -ForegroundColor Cyan
    Write-Host $addedFiles
} else {
    Write-Host "Нет новых файлов для добавления" -ForegroundColor Gray
}

# 4. Создание коммита
Write-Host "`n4. Создание коммита..." -ForegroundColor Yellow
$commitMessage = "Update: Portfolio website"
git commit -m $commitMessage 2>&1 | Out-Null

if ($LASTEXITCODE -eq 0) {
    Write-Host "Коммит создан успешно!" -ForegroundColor Green
} else {
    Write-Host "Нет изменений для коммита (возможно, все уже закоммичено)" -ForegroundColor Yellow
}

# 5. Отправка на GitHub
Write-Host "`n5. Отправка на GitHub..." -ForegroundColor Yellow
try {
    git push --set-upstream origin main --force 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "`n✅ УСПЕХ! Изменения отправлены на GitHub!" -ForegroundColor Green
        Write-Host "Репозиторий: $repoUrl" -ForegroundColor Cyan
        
        # Удаляем токен из URL для безопасности
        git remote set-url origin $repoUrl
        Write-Host "Токен удален из настроек для безопасности" -ForegroundColor Green
    } else {
        # Попробуем без force
        Write-Host "Пробуем без force..." -ForegroundColor Yellow
        git push --set-upstream origin main 2>&1 | Out-Null
        if ($LASTEXITCODE -eq 0) {
            Write-Host "`n✅ УСПЕХ! Изменения отправлены на GitHub!" -ForegroundColor Green
            git remote set-url origin $repoUrl
        } else {
            throw "Ошибка при push"
        }
    }
} catch {
    Write-Host "`n❌ ОШИБКА при отправке на GitHub" -ForegroundColor Red
    Write-Host "Возможные причины:" -ForegroundColor Yellow
    Write-Host "- Репозиторий не существует на GitHub" -ForegroundColor Gray
    Write-Host "- Токен неверный или не имеет прав" -ForegroundColor Gray
    Write-Host "- Проблемы с сетью" -ForegroundColor Gray
    Write-Host "`nПроверьте, что репозиторий https://github.com/nazar2210/my-portfolio существует" -ForegroundColor Yellow
    
    # Удаляем токен из URL для безопасности
    git remote set-url origin $repoUrl
    
    exit 1
}

Write-Host "`n=== Готово ===" -ForegroundColor Green
Write-Host "Ваш код теперь на GitHub: $repoUrl" -ForegroundColor Cyan
