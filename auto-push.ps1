# Автоматический push на GitHub
# Запустите этот скрипт в PowerShell

Write-Host "=== Автоматический push на GitHub ===" -ForegroundColor Green

# Проверка, что мы в правильной папке
if (-not (Test-Path "index.html")) {
    Write-Host "ОШИБКА: index.html не найден. Убедитесь, что вы в папке проекта!" -ForegroundColor Red
    exit 1
}

Write-Host "`n1. Проверка Git статуса..." -ForegroundColor Yellow
git status

Write-Host "`n2. Проверка remote..." -ForegroundColor Yellow
$remote = git remote -v
if ([string]::IsNullOrEmpty($remote)) {
    Write-Host "Remote не настроен!" -ForegroundColor Red
    Write-Host "Введите URL вашего репозитория на GitHub:" -ForegroundColor Yellow
    Write-Host "Пример: https://github.com/nazar2210/my-portfolio.git" -ForegroundColor Gray
    $repoUrl = Read-Host "URL репозитория"
    
    if ($repoUrl) {
        git remote add origin $repoUrl
        Write-Host "Remote добавлен!" -ForegroundColor Green
    } else {
        Write-Host "Отмена. Настройте remote вручную." -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "Remote настроен:" -ForegroundColor Green
    Write-Host $remote
}

Write-Host "`n3. Добавление изменений..." -ForegroundColor Yellow
git add .

Write-Host "`n4. Создание коммита..." -ForegroundColor Yellow
$commitMessage = "Update: Fix CSS and JS paths for Render"
git commit -m $commitMessage

if ($LASTEXITCODE -eq 0) {
    Write-Host "Коммит создан успешно!" -ForegroundColor Green
} else {
    Write-Host "Нет изменений для коммита или ошибка." -ForegroundColor Yellow
}

Write-Host "`n5. Отправка на GitHub..." -ForegroundColor Yellow
git push --set-upstream origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✅ УСПЕХ! Изменения отправлены на GitHub!" -ForegroundColor Green
    Write-Host "Render автоматически обновит сайт через 1-2 минуты." -ForegroundColor Cyan
} else {
    Write-Host "`n❌ ОШИБКА при отправке." -ForegroundColor Red
    Write-Host "Возможные причины:" -ForegroundColor Yellow
    Write-Host "- Нет авторизации (используйте GitHub Desktop)" -ForegroundColor Gray
    Write-Host "- Неправильный remote URL" -ForegroundColor Gray
    Write-Host "- Репозиторий не существует на GitHub" -ForegroundColor Gray
    Write-Host "`nПопробуйте использовать GitHub Desktop для push." -ForegroundColor Yellow
}

Write-Host "`n=== Готово ===" -ForegroundColor Green
