# 🚀 Сайт-визитка / Портфолио

Современный многостраничный сайт-портфолио с адаптивным дизайном, плавными анимациями и красивым интерфейсом.

## ✨ Особенности

- 🎨 **Современный дизайн** - Градиенты, плавные переходы, анимации
- 📱 **Полностью адаптивный** - Отлично работает на всех устройствах
- ⚡ **Быстрая загрузка** - Оптимизированный код и ресурсы
- 🎯 **Многостраничный** - Главная, Портфолио, Отзывы, Контакты
- 🔒 **Безопасный** - Валидация форм, защита от XSS
- 🎭 **Плавные анимации** - CSS и JavaScript анимации
- 🌈 **Градиенты и эффекты** - Красивые визуальные эффекты
- 📧 **Рабочая форма обратной связи** - Реальная отправка email через SMTP

## 📁 Структура проекта

```
мой сайт визитка/
├── index.html          # Главная страница
├── portfolio.html      # Страница портфолио
├── reviews.html        # Страница отзывов
├── contact.html        # Страница контактов
├── css/
│   └── style.css      # Основные стили
├── js/
│   ├── main.js        # Основной JavaScript
│   ├── portfolio.js   # Логика портфолио
│   └── contact.js     # Логика формы контактов
├── package.json        # Зависимости Node.js
├── server.js          # Express сервер с API для email
├── .env.example       # Пример настроек SMTP
├── EMAIL-SETUP.md     # Инструкция по настройке email
└── README.md          # Документация
```

## 🚀 Быстрый старт

### Вариант 1: Node.js сервер (рекомендуется)

```bash
# Установить зависимости
npm install

# Настроить email (опционально, см. EMAIL-SETUP.md)
# Скопируйте .env.example в .env и заполните настройки SMTP

# Запустить сервер
npm start
```

Сайт будет доступен по адресу: `http://localhost:3000`

**Примечание:** Форма обратной связи работает и без настройки SMTP (сообщения выводятся в консоль сервера). Для реальной отправки писем настройте SMTP (см. `EMAIL-SETUP.md`).

### Вариант 2: Live Server (с автоперезагрузкой)

```bash
npm run live-server
```

### Вариант 3: Python HTTP сервер

```bash
python server-python.py
```

Сайт будет доступен по адресу: `http://localhost:8000`

### Вариант 4: PHP встроенный сервер

```bash
php -S localhost:8080
```

Сайт будет доступен по адресу: `http://localhost:8080`

### Вариант 5: Использование скриптов запуска

**Windows PowerShell:**
```powershell
.\start-servers.ps1
```

**Windows CMD:**
```cmd
start-servers.bat
```

## 📄 Страницы сайта

### 🏠 Главная страница (`index.html`)
- Hero секция с приветствием
- О себе
- Преимущества работы со мной
- Статистика проектов

### 💼 Портфолио (`portfolio.html`)
- Галерея проектов с фильтрацией
- Карточки проектов с hover эффектами
- Категории: Сайты, Приложения, Дизайн

### ⭐ Отзывы (`reviews.html`)
- Отзывы клиентов с рейтингами
- Статистика отзывов
- Карточки отзывов с аватарами

### 📧 Контакты (`contact.html`)
- Контактная информация
- Форма обратной связи
- Валидация полей

## 🎨 Кастомизация

### Изменение цветов

Откройте `css/style.css` и измените CSS переменные:

```css
:root {
    --primary-color: #667eea;
    --secondary-color: #764ba2;
    --accent-color: #f093fb;
    /* ... */
}
```

### Добавление проектов в портфолио

Откройте `portfolio.html` и добавьте новый элемент:

```html
<div class="portfolio-item" data-category="website">
    <div class="portfolio-image">
        <!-- ... -->
    </div>
    <div class="portfolio-content">
        <!-- ... -->
    </div>
</div>
```

### Добавление отзывов

Откройте `reviews.html` и добавьте новую карточку отзыва:

```html
<div class="review-card">
    <div class="review-header">
        <!-- ... -->
    </div>
    <!-- ... -->
</div>
```

## 🔧 Технологии

- **HTML5** - Семантическая разметка
- **CSS3** - Современные стили, градиенты, анимации
- **JavaScript (ES6+)** - Интерактивность и анимации
- **Node.js** - Локальный сервер разработки
- **Express** - Веб-сервер (опционально)

## 📱 Адаптивность

Сайт полностью адаптивен и оптимизирован для:
- 📱 Мобильных устройств (320px+)
- 📱 Планшетов (768px+)
- 💻 Ноутбуков (1024px+)
- 🖥️ Десктопов (1200px+)

## 🎯 Функциональность

- ✅ Адаптивное меню-бургер для мобильных
- ✅ Плавная прокрутка
- ✅ Фильтрация проектов в портфолио
- ✅ Валидация формы контактов
- ✅ Анимация счетчиков статистики
- ✅ Эффекты при наведении
- ✅ Плавные переходы между страницами

## 🔒 Безопасность

- Валидация всех полей формы
- Защита от XSS атак
- Безопасная обработка пользовательского ввода
- HTTPS готовность (для продакшена)
- Санитизация данных перед отправкой

## 📧 Настройка отправки email

Форма обратной связи полностью функциональна! Для настройки реальной отправки писем:

1. **Скопируйте файл настроек:**
   ```bash
   # Windows PowerShell
   Copy-Item .env.example .env
   
   # Windows CMD
   copy .env.example .env
   ```

2. **Откройте `.env` и заполните настройки SMTP для Mail.ru:**
   ```env
   SMTP_HOST=smtp.mail.ru
   SMTP_PORT=465
   SMTP_USER=ваш-email@mail.ru
   SMTP_PASS=ваш-пароль
   CONTACT_EMAIL=ваш-email@mail.ru
   ```

3. **Перезапустите сервер:** `npm start`

**Подробные инструкции:**
- 📘 **Mail.ru:** См. файл `MAILRU-SETUP.md` (пошаговая инструкция)
- 📗 **Другие сервисы:** См. файл `EMAIL-SETUP.md` (Gmail, Yandex, Outlook)

**Без настройки SMTP:** Форма все равно работает - сообщения выводятся в консоль сервера для разработки.

## 🌐 Альтернативные сервисы хостинга

Если Cloudflare Pages не работает, используйте другие сервисы:

📘 **Подробная инструкция:** См. файл `ALTERNATIVE-HOSTING.md`

**Рекомендуемые варианты:**
- **Vercel** - самый простой (1 клик деплой) ⭐
- **Netlify** - с встроенной поддержкой форм
- **GitHub Pages** - прямо из GitHub
- **Surge.sh** - быстрый деплой через командную строку

---

## 🚀 Деплой на Cloudflare Pages

### Быстрый деплой (5 минут)

1. **Создайте репозиторий на GitHub:**
   - Откройте [github.com](https://github.com)
   - Нажмите "New repository"
   - Название: `my-portfolio` (или любое другое)
   - Выберите **Public**
   - **НЕ** ставьте галочки на README, .gitignore, license
   - Нажмите "Create repository"

2. **Настройте Git remote:**
   ```powershell
   # Удалите старый remote (если есть)
   git remote remove origin
   
   # Добавьте новый remote (замените YOUR_USERNAME на ваш GitHub username)
   git remote add origin https://github.com/YOUR_USERNAME/my-portfolio.git
   ```

3. **Загрузите файлы на GitHub:**
   ```powershell
   # Добавьте все файлы
   git add .
   
   # Создайте коммит
   git commit -m "Initial commit: Portfolio website"
   
   # Отправьте на GitHub
   git branch -M main
   git push -u origin main
   ```

4. **Деплой на Cloudflare Pages:**
   - Откройте [dash.cloudflare.com](https://dash.cloudflare.com/)
   - Войдите или создайте аккаунт (бесплатно)
   - **Workers & Pages** → **Create application** → **Pages** → **Connect to Git**
   - Авторизуйтесь через GitHub
   - Выберите репозиторий `my-portfolio`
   - Настройки:
     - **Project name**: `my-portfolio`
     - **Production branch**: `main`
     - **Framework preset**: `None`
     - **Build output directory**: `/`
   - Нажмите **"Save and Deploy"**

5. **Готово!** Ваш сайт будет доступен по адресу: `https://my-portfolio.pages.dev`

### ❌ Решение ошибок деплоя

#### Ошибка 404 "Страница не найдена"

Если сайт загружен, но показывает **404 Not Found**:

📘 **Подробная инструкция:** См. файл `FIX-CLOUDFLARE-DEPLOY.md`

**Быстрое решение:**
1. Откройте **Settings** → **Builds & deployments** в Cloudflare Dashboard
2. **Build output directory**: должен быть **`/`** (корневая папка)
3. **Root directory**: должен быть **пустым** или **`/`**
4. Сохраните и нажмите **"Retry deployment"**

#### Ошибка "Missing entry-point to Worker script"

**Краткое решение:**
1. Откройте настройки проекта в Cloudflare Dashboard
2. **Build command**: **ОСТАВЬТЕ ПУСТЫМ** (удалите `npx wrangler deploy`)
3. **Build output directory**: `/` (корневая папка)
4. **Framework preset**: `None` или `Static Site`
5. Сохраните и перезапустите деплой

### ⚠️ Важно: Форма контактов

После деплоя форма контактов не будет работать (Cloudflare Pages - статический хостинг).

**Быстрое решение:**
- Используйте **EmailJS** или **Formspree** (см. `CLOUDFLARE-EMAIL-SETUP.md`)
- Или настройте **Cloudflare Workers** для обработки формы

Подробные инструкции в файле `CLOUDFLARE-EMAIL-SETUP.md`.

### Решение ошибки "Failed to push"

Если в GitHub Desktop появляется ошибка **"The repository does not seem to exist anymore"**:

📘 **Подробная инструкция:** См. файл `FIX-GIT-ERROR.md`

**Краткое решение:**

1. **Создайте репозиторий на GitHub** (если еще не создан):
   - Откройте [github.com](https://github.com)
   - Нажмите "New repository"
   - Название: `my-portfolio`
   - Выберите **Public**
   - **НЕ** ставьте галочки на README, .gitignore, license
   - Нажмите "Create repository"

2. **В GitHub Desktop:**
   - **Repository** → **Repository settings...** → **Remote**
   - Удалите старый remote (если есть)
   - Добавьте новый: `https://github.com/YOUR_USERNAME/my-portfolio.git`
   - Нажмите **"Publish branch"**

3. **Или через командную строку:**
   ```powershell
   git remote remove origin
   git remote add origin https://github.com/YOUR_USERNAME/my-portfolio.git
   git push -u origin main
   ```

## 📝 Лицензия

Этот проект создан для личного использования. Вы можете свободно использовать и модифицировать код.

## 🤝 Поддержка

Если у вас возникли вопросы или предложения, создайте issue в репозитории проекта.

---

**Создано с ❤️ для демонстрации навыков веб-разработки**

