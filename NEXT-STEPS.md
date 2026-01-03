# 📋 Что делать дальше - Пошаговая инструкция

## ✅ Шаг 1: Убедитесь, что репозиторий на GitHub создан

1. Откройте [github.com](https://github.com) в браузере
2. Войдите в аккаунт
3. Нажмите **"New repository"** (зеленая кнопка)
4. Заполните:
   - **Repository name**: `my-portfolio`
   - **Description**: (опционально) "Мой сайт-портфолио"
   - Выберите **Public**
   - **НЕ** ставьте галочки на README, .gitignore, license
5. Нажмите **"Create repository"**
6. **Скопируйте URL** репозитория (например: `https://github.com/nazar2210/my-portfolio.git`)

---

## ✅ Шаг 2: Настройте Git в папке проекта

### Вариант A: Через GitHub Desktop (Проще)

1. Откройте **GitHub Desktop**
2. **File** → **Add Local Repository**
3. Выберите папку: `C:\Users\nazar\OneDrive\Рабочий стол\мой сайт визитка`
4. Если GitHub Desktop спросит, инициализировать ли репозиторий - нажмите **"Yes"**
5. **Repository** → **Repository settings...** → **Remote**
6. Добавьте remote:
   - **Name**: `origin`
   - **URL**: `https://github.com/YOUR_USERNAME/my-portfolio.git` (ваш URL из шага 1)
7. Нажмите **"Save"**

### Вариант B: Через командную строку

Откройте PowerShell в папке проекта и выполните:

```powershell
# Перейдите в папку проекта
cd "C:\Users\nazar\OneDrive\Рабочий стол\мой сайт визитка"

# Инициализируйте Git (если еще не сделано)
git init

# Удалите старый remote (если есть)
git remote remove origin

# Добавьте правильный remote (замените YOUR_USERNAME на ваш GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/my-portfolio.git

# Проверьте remote
git remote -v
```

---

## ✅ Шаг 3: Добавьте файлы и отправьте на GitHub

### Через GitHub Desktop:

1. В GitHub Desktop вы увидите все файлы проекта
2. Внизу слева введите сообщение коммита: `Initial commit: Portfolio website`
3. Нажмите **"Commit to main"**
4. Нажмите **"Publish branch"** (или **"Push origin"**)

### Через командную строку:

```powershell
# Добавьте все файлы проекта
git add .

# Создайте коммит
git commit -m "Initial commit: Portfolio website"

# Отправьте на GitHub
git branch -M main
git push -u origin main
```

**Если попросит авторизацию:**
- Используйте ваш GitHub username
- Для пароля используйте **Personal Access Token** (не обычный пароль)
- Создать токен: GitHub → Settings → Developer settings → Personal access tokens → Generate new token

---

## ✅ Шаг 4: Деплой на Cloudflare Pages

После успешной отправки на GitHub:

1. **Откройте Cloudflare Dashboard:**
   - Перейдите на [dash.cloudflare.com](https://dash.cloudflare.com/)
   - Войдите или создайте аккаунт (бесплатно)

2. **Создайте проект:**
   - В левом меню нажмите **"Workers & Pages"**
   - Нажмите **"Create application"**
   - Выберите вкладку **"Pages"**
   - Нажмите **"Connect to Git"**

3. **Подключите GitHub:**
   - Авторизуйтесь через GitHub
   - Разрешите доступ к репозиториям
   - Выберите репозиторий `my-portfolio`

4. **Настройте проект:**
   - **Project name**: `my-portfolio`
   - **Production branch**: `main`
   - **Framework preset**: `None` (или `Static Site`)
   - **Build command**: (оставьте пустым)
   - **Build output directory**: `/` (корневая папка)

5. **Деплой:**
   - Нажмите **"Save and Deploy"**
   - Дождитесь завершения (1-2 минуты)

6. **Готово!** 🎉
   - Ваш сайт будет доступен по адресу: `https://my-portfolio.pages.dev`
   - Каждый раз при `git push` сайт будет автоматически обновляться

---

## ✅ Шаг 5: Настройка формы контактов (Важно!)

После деплоя форма контактов не будет работать (Cloudflare Pages - статический хостинг).

### Быстрое решение - EmailJS (5 минут):

1. Зарегистрируйтесь на [EmailJS](https://www.emailjs.com/) (бесплатно)
2. Создайте email сервис (Gmail, Mail.ru и т.д.)
3. Создайте email template
4. Получите **Public Key** и **Service ID**
5. Обновите `js/contact.js` (см. `CLOUDFLARE-EMAIL-SETUP.md`)

**Или используйте Formspree** (еще проще, 2 минуты):
- Зарегистрируйтесь на [Formspree](https://formspree.io/)
- Создайте форму
- Получите endpoint URL
- Обновите `js/contact.js`

Подробные инструкции в файле `CLOUDFLARE-EMAIL-SETUP.md`

---

## 📝 Чек-лист

- [ ] Репозиторий создан на GitHub
- [ ] Git remote настроен правильно
- [ ] Файлы отправлены на GitHub (видно на github.com)
- [ ] Проект создан в Cloudflare Pages
- [ ] Сайт доступен по адресу `https://my-portfolio.pages.dev`
- [ ] Форма контактов настроена (EmailJS или Formspree)

---

## 🔗 Полезные ссылки

- [GitHub](https://github.com) - создание репозитория
- [Cloudflare Pages](https://pages.cloudflare.com/) - деплой сайта
- [EmailJS](https://www.emailjs.com/) - для формы контактов
- [Formspree](https://formspree.io/) - альтернатива для формы

---

## ❓ Если что-то не работает

- **Ошибка при push:** См. `FIX-GIT-ERROR.md`
- **Сайт не деплоится:** Проверьте настройки в Cloudflare Pages
- **Форма не работает:** См. `CLOUDFLARE-EMAIL-SETUP.md`

---

**Удачи! 🚀**
