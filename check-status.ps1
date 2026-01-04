# Скрипт для проверки статуса Git и GitHub

Write-Host "=== Проверка статуса Git ===" -ForegroundColor Green
Write-Host ""

# Проверка Git репозитория
if (Test-Path ".git") {
    Write-Host "✅ Git репозиторий инициализирован" -ForegroundColor Green
} else {
    Write-Host "❌ Git репозиторий не найден" -ForegroundColor Red
    exit
}

Write-Host ""
Write-Host "Текущий статус Git:" -ForegroundColor Yellow
git status

Write-Host ""
Write-Host "Настроенные remote репозитории:" -ForegroundColor Yellow
git remote -v

Write-Host ""
Write-Host "Последние коммиты:" -ForegroundColor Yellow
git log --oneline -5

Write-Host ""
Write-Host "Информация о ветке:" -ForegroundColor Yellow
git branch -vv

Write-Host ""
Write-Host "=== Проверка подключения к GitHub ===" -ForegroundColor Green
$remoteUrl = git remote get-url origin 2>$null
if ($remoteUrl) {
    Write-Host "Remote URL: $remoteUrl" -ForegroundColor Cyan
    if ($remoteUrl -like "*github.com*") {
        Write-Host "✅ Подключено к GitHub" -ForegroundColor Green
        $repoUrl = $remoteUrl -replace 'https://.*@', 'https://' -replace '\.git$', ''
        Write-Host "Репозиторий: $repoUrl" -ForegroundColor Cyan
    }
} else {
    Write-Host "❌ Remote не настроен" -ForegroundColor Red
}

Write-Host ""
Write-Host "=== Готово ===" -ForegroundColor Green
