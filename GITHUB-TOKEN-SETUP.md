# Настройка GitHub токена

## Проблема
Токен GitHub недействителен или истек. Нужно создать новый.

## Решение: Создать новый Personal Access Token

### Шаг 1: Создайте новый токен на GitHub

1. Откройте https://github.com/settings/tokens
2. Нажмите **"Generate new token"** → **"Generate new token (classic)"**
3. Заполните форму:
   - **Note**: `My Portfolio Push Token` (любое название)
   - **Expiration**: Выберите срок действия (например, 90 дней или No expiration)
   - **Select scopes**: Отметьте галочку **`repo`** (полный контроль приватных репозиториев)
     - Это даст права на чтение/запись репозиториев
4. Прокрутите вниз и нажмите **"Generate token"**
5. **ВАЖНО**: Скопируйте токен сразу! Он показывается только один раз.
   - Токен будет выглядеть как: `ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`

### Шаг 2: Обновите токен в скриптах

Откройте файлы и замените старый токен на новый:

1. **setup-and-push.bat** (строка 8)
2. **push-now.bat** (строка 4)
3. **setup-git-in-project.ps1** (строка 8)
4. **setup-git-en.ps1** (строка 7)
5. **push-now.ps1** (строка 1)

Найдите строку с токеном (начинается с `ghp_`) и замените на ваш новый токен.

### Шаг 3: Запустите скрипт снова

После обновления токена запустите:
```
.\push-now.bat
```

---

## Альтернативный способ: Использовать GitHub Desktop

Если создание токена вызывает проблемы, используйте GitHub Desktop:

1. Скачайте GitHub Desktop: https://desktop.github.com/
2. Войдите в свой аккаунт GitHub
3. GitHub Desktop автоматически настроит аутентификацию
4. Используйте GitHub Desktop для push изменений

---

## Проверка токена

Чтобы проверить, работает ли токен, выполните в PowerShell:

```powershell
$token = "ваш_новый_токен"
git remote set-url origin "https://$token@github.com/nazar2210/my-portfolio.git"
git ls-remote origin
```

Если команда выполнится без ошибок, токен работает.
