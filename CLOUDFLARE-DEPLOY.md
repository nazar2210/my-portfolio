# Деплой сайта на Cloudflare Pages

## Способ 1: Через веб-интерфейс Cloudflare Pages (Рекомендуется)

### Шаг 1: Подготовка проекта

1. Убедитесь, что все файлы готовы к деплою
2. Удалите или добавьте в `.gitignore` файлы, которые не нужны на продакшене:
   - `.env` (не загружайте файл с паролями!)
   - `node_modules/`
   - Локальные серверные скрипты (опционально)

### Шаг 2: Создание репозитория на GitHub

1. Создайте аккаунт на [GitHub](https://github.com) (если еще нет)
2. Создайте новый репозиторий:
   - Нажмите "New repository"
   - Название: `my-portfolio-site` (или любое другое)
   - Выберите "Public" или "Private"
   - НЕ добавляйте README, .gitignore или лицензию (если файлы уже есть)
3. Загрузите файлы в репозиторий:

```bash
# Инициализация Git (если еще не сделано)
git init

# Добавление всех файлов
git add .

# Создание первого коммита
git commit -m "Initial commit: Portfolio website"

# Добавление удаленного репозитория (замените YOUR_USERNAME и YOUR_REPO)
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git

# Отправка файлов на GitHub
git branch -M main
git push -u origin main
```

### Шаг 3: Деплой на Cloudflare Pages

1. Войдите в [Cloudflare Dashboard](https://dash.cloudflare.com/)
2. Перейдите в раздел **Pages** (в левом меню)
3. Нажмите **"Create a project"**
4. Выберите **"Connect to Git"**
5. Авторизуйтесь через GitHub и выберите ваш репозиторий
6. Настройте проект:
   - **Project name**: `my-portfolio` (или любое другое)
   - **Production branch**: `main` (или `master`)
   - **Framework preset**: `None` (или `Static Site`)
   - **Build command**: оставьте пустым
   - **Build output directory**: `/` (корневая папка)
7. Нажмите **"Save and Deploy"**
8. Дождитесь завершения деплоя (обычно 1-2 минуты)

### Шаг 4: Настройка домена (опционально)

1. В настройках проекта Cloudflare Pages нажмите **"Custom domains"**
2. Добавьте ваш домен (если есть)
3. Следуйте инструкциям для настройки DNS

---

## Способ 2: Прямая загрузка файлов (Wrangler CLI)

### Установка Wrangler

```bash
npm install -g wrangler
```

### Авторизация

```bash
wrangler login
```

### Деплой

```bash
# Перейдите в папку проекта
cd "C:\Users\nazar\OneDrive\Рабочий стол\мой сайт визитка"

# Деплой на Cloudflare Pages
wrangler pages deploy . --project-name=my-portfolio
```

---

## Важные замечания

### ⚠️ Отправка email через форму контактов

Ваш сайт использует `server.js` для отправки email, но Cloudflare Pages - это **статический хостинг** и не поддерживает Node.js серверы напрямую.

**Решения:**

1. **Cloudflare Workers** (рекомендуется):
   - Создайте Worker для обработки POST запросов с формы
   - Настройте CORS и отправку email через Nodemailer

2. **Внешний сервис**:
   - Используйте Formspree, EmailJS или другой сервис
   - Обновите `js/contact.js` для отправки на внешний API

3. **Отключить отправку email**:
   - Оставить форму только для демонстрации
   - Показывать контактную информацию напрямую

### 📁 Структура файлов

Убедитесь, что все необходимые файлы включены:
- ✅ `index.html`, `portfolio.html`, `reviews.html`, `contact.html`
- ✅ `css/style.css`
- ✅ `js/*.js`
- ✅ `images/*` (все изображения)

### 🔒 Безопасность

- **НЕ загружайте** файл `.env` в репозиторий!
- Добавьте `.env` в `.gitignore`
- Для продакшена используйте переменные окружения Cloudflare

---

## Быстрый старт (GitHub + Cloudflare Pages)

1. Создайте репозиторий на GitHub
2. Загрузите файлы через Git или веб-интерфейс
3. В Cloudflare Pages подключите репозиторий
4. Дождитесь деплоя
5. Ваш сайт будет доступен по адресу: `https://your-project.pages.dev`

---

## Полезные ссылки

- [Cloudflare Pages Documentation](https://developers.cloudflare.com/pages/)
- [GitHub Documentation](https://docs.github.com/)
- [Wrangler CLI Documentation](https://developers.cloudflare.com/workers/wrangler/)
