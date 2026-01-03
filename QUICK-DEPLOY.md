# Быстрый деплой на Cloudflare Pages

## 🚀 Пошаговая инструкция (5 минут)

### 1. Создайте репозиторий на GitHub

1. Откройте [github.com](https://github.com)
2. Нажмите **"New repository"** (зеленая кнопка справа)
3. Название: `my-portfolio` (или любое другое)
4. Выберите **Public**
5. **НЕ** ставьте галочки на README, .gitignore, license
6. Нажмите **"Create repository"**

### 2. Загрузите файлы на GitHub

**Вариант A: Через командную строку (PowerShell)**

```powershell
# Перейдите в папку проекта
cd "C:\Users\nazar\OneDrive\Рабочий стол\мой сайт визитка"

# Инициализация Git (если еще не сделано)
git init

# Добавьте все файлы
git add .

# Создайте первый коммит
git commit -m "Initial commit: Portfolio website"

# Добавьте удаленный репозиторий (замените YOUR_USERNAME на ваш GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/my-portfolio.git

# Отправьте файлы
git branch -M main
git push -u origin main
```

**Вариант B: Через GitHub Desktop**

1. Скачайте [GitHub Desktop](https://desktop.github.com/)
2. Установите и войдите в аккаунт
3. File → Add Local Repository
4. Выберите папку проекта
5. Нажмите "Publish repository"
6. Выберите название и нажмите "Publish"

### 3. Деплой на Cloudflare Pages

1. Откройте [dash.cloudflare.com](https://dash.cloudflare.com/)
2. Войдите или создайте аккаунт (бесплатно)
3. В левом меню нажмите **"Workers & Pages"**
4. Нажмите **"Create application"**
5. Выберите вкладку **"Pages"** → **"Connect to Git"**
6. Авторизуйтесь через GitHub
7. Выберите репозиторий `my-portfolio`
8. Настройки проекта:
   - **Project name**: `my-portfolio`
   - **Production branch**: `main`
   - **Framework preset**: `None`
   - **Build command**: (оставьте пустым)
   - **Build output directory**: `/` (корневая папка)
9. Нажмите **"Save and Deploy"**
10. Дождитесь завершения (1-2 минуты)

### 4. Готово! 🎉

Ваш сайт будет доступен по адресу:
**`https://my-portfolio.pages.dev`**

---

## ⚠️ Важно: Форма контактов

После деплоя форма контактов не будет работать, так как Cloudflare Pages - статический хостинг.

**Быстрое решение:**

1. Откройте файл `CLOUDFLARE-EMAIL-SETUP.md`
2. Выберите один из вариантов:
   - **EmailJS** (самый простой, 5 минут)
   - **Formspree** (очень просто, 2 минуты)
   - **Cloudflare Workers** (для продвинутых)

---

## 📝 Что дальше?

- Настройте кастомный домен (если есть)
- Добавьте форму контактов (см. CLOUDFLARE-EMAIL-SETUP.md)
- Обновляйте сайт: просто делайте `git push` и Cloudflare автоматически обновит сайт

---

## 🔗 Полезные ссылки

- [Cloudflare Pages](https://pages.cloudflare.com/)
- [GitHub](https://github.com/)
- [EmailJS](https://www.emailjs.com/) - для формы контактов
