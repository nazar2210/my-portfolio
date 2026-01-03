# Скрипт для настройки email
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Настройка отправки email через Mail.ru" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Проверяем существование .env
if (Test-Path .env) {
    Write-Host "⚠️  Файл .env уже существует!" -ForegroundColor Yellow
    $overwrite = Read-Host "Перезаписать? (y/n)"
    if ($overwrite -ne "y") {
        Write-Host "Отменено." -ForegroundColor Red
        exit
    }
}

Write-Host "Введите данные для настройки Mail.ru:" -ForegroundColor Green
Write-Host ""

$smtpUser = Read-Host "Ваш email на Mail.ru (например: ivan@mail.ru)"
# Очищаем email от лишних пробелов и берем только первую часть (до пробела, если есть)
$smtpUser = ($smtpUser -split '\s+')[0].Trim()

# Проверяем формат email
if ($smtpUser -notmatch '^[^\s@]+@[^\s@]+\.[^\s@]+$') {
    Write-Host "❌ Ошибка: Некорректный формат email!" -ForegroundColor Red
    Write-Host "Используйте формат: name@mail.ru" -ForegroundColor Yellow
    exit
}

Write-Host "Пароль будет скрыт при вводе (для безопасности)" -ForegroundColor Yellow
$smtpPass = Read-Host "Пароль от почты Mail.ru" -AsSecureString
$smtpPassPlain = [Runtime.InteropServices.Marshal]::PtrToStringAuto(
    [Runtime.InteropServices.Marshal]::SecureStringToBSTR($smtpPass)
)

# Создаем содержимое .env файла
$envContent = @"
# Настройки SMTP для Mail.ru
PORT=3000
SMTP_HOST=smtp.mail.ru
SMTP_PORT=465
SMTP_USER=$smtpUser
SMTP_PASS=$smtpPassPlain
CONTACT_EMAIL=$smtpUser
"@

# Сохраняем в файл
$envContent | Out-File -FilePath .env -Encoding utf8 -NoNewline

Write-Host ""
Write-Host "✅ Файл .env создан!" -ForegroundColor Green
Write-Host ""
Write-Host "Теперь запустите сервер:" -ForegroundColor Yellow
Write-Host "  npm start" -ForegroundColor Cyan
Write-Host ""
Write-Host "После запуска проверьте консоль - должно быть:" -ForegroundColor Yellow
Write-Host "  ✅ SMTP сервер готов к отправке писем" -ForegroundColor Green
Write-Host ""
