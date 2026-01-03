# Настройка отправки email через Cloudflare Workers

Поскольку Cloudflare Pages - это статический хостинг и не поддерживает Node.js серверы, нужно использовать Cloudflare Workers для обработки формы контактов.

## Вариант 1: Cloudflare Workers (Рекомендуется)

### Шаг 1: Создание Worker

1. В Cloudflare Dashboard перейдите в **Workers & Pages**
2. Нажмите **"Create application"** → **"Create Worker"**
3. Назовите Worker: `contact-form-handler`
4. Замените код на следующий:

```javascript
export default {
  async fetch(request, env) {
    // Разрешаем только POST запросы
    if (request.method !== 'POST') {
      return new Response('Method not allowed', { status: 405 });
    }

    // Проверяем CORS
    if (request.method === 'OPTIONS') {
      return new Response(null, {
        headers: {
          'Access-Control-Allow-Origin': '*',
          'Access-Control-Allow-Methods': 'POST, OPTIONS',
          'Access-Control-Allow-Headers': 'Content-Type',
        },
      });
    }

    try {
      const data = await request.json();
      const { name, email, message } = data;

      // Валидация
      if (!name || !email || !message) {
        return new Response(
          JSON.stringify({ success: false, error: 'Все поля обязательны' }),
          {
            status: 400,
            headers: { 'Content-Type': 'application/json', 'Access-Control-Allow-Origin': '*' },
          }
        );
      }

      // Отправка email через Mail.ru SMTP (используя переменные окружения)
      const emailBody = `
Новое сообщение с сайта портфолио:

Имя: ${name}
Email: ${email}

Сообщение:
${message}
      `;

      // Используем Mailgun, SendGrid или другой сервис через Worker
      // Или используйте встроенный email API Cloudflare (если доступен)
      
      // Пример с использованием внешнего сервиса (Mailgun, SendGrid и т.д.)
      const response = await fetch('https://api.mailgun.net/v3/YOUR_DOMAIN/messages', {
        method: 'POST',
        headers: {
          'Authorization': `Basic ${btoa(`api:${env.MAILGUN_API_KEY}`)}`,
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: new URLSearchParams({
          from: env.FROM_EMAIL,
          to: env.TO_EMAIL,
          subject: 'Новое сообщение с сайта портфолио',
          text: emailBody,
        }),
      });

      if (response.ok) {
        return new Response(
          JSON.stringify({ success: true, message: 'Сообщение отправлено!' }),
          {
            status: 200,
            headers: { 'Content-Type': 'application/json', 'Access-Control-Allow-Origin': '*' },
          }
        );
      } else {
        throw new Error('Ошибка отправки email');
      }
    } catch (error) {
      return new Response(
        JSON.stringify({ success: false, error: 'Ошибка сервера' }),
        {
          status: 500,
          headers: { 'Content-Type': 'application/json', 'Access-Control-Allow-Origin': '*' },
        }
      );
    }
  },
};
```

### Шаг 2: Настройка переменных окружения

1. В настройках Worker перейдите в **Settings** → **Variables**
2. Добавьте переменные:
   - `FROM_EMAIL`: ваш email (например, `nazarchcherstvov@mail.ru`)
   - `TO_EMAIL`: email для получения сообщений
   - `MAILGUN_API_KEY`: API ключ от Mailgun (или другого сервиса)

### Шаг 3: Обновление frontend кода

Обновите `js/contact.js`:

```javascript
// Замените URL на ваш Worker URL
const WORKER_URL = 'https://contact-form-handler.YOUR_SUBDOMAIN.workers.dev';

// В функции отправки формы замените fetch на:
fetch(WORKER_URL, {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
  },
  body: JSON.stringify({
    name: name,
    email: email,
    message: message,
  }),
})
```

---

## Вариант 2: Использование EmailJS (Проще)

### Шаг 1: Регистрация на EmailJS

1. Зарегистрируйтесь на [EmailJS](https://www.emailjs.com/)
2. Создайте email сервис (Gmail, Mail.ru и т.д.)
3. Создайте email template
4. Получите ваш **Public Key** и **Service ID**

### Шаг 2: Обновление contact.js

Замените код отправки формы в `js/contact.js`:

```javascript
// Добавьте в <head> index.html:
// <script src="https://cdn.jsdelivr.net/npm/@emailjs/browser@3/dist/email.min.js"></script>
// <script>emailjs.init('YOUR_PUBLIC_KEY');</script>

// В функции отправки формы:
emailjs.send('YOUR_SERVICE_ID', 'YOUR_TEMPLATE_ID', {
  from_name: name,
  from_email: email,
  message: message,
})
.then(() => {
  showFormMessage('success', 'Сообщение отправлено!');
  form.reset();
}, (error) => {
  showFormMessage('error', 'Ошибка отправки. Попробуйте позже.');
});
```

---

## Вариант 3: Formspree (Самый простой)

1. Зарегистрируйтесь на [Formspree](https://formspree.io/)
2. Создайте новую форму
3. Получите endpoint URL (например: `https://formspree.io/f/YOUR_FORM_ID`)

### Обновление contact.js

```javascript
// Замените URL в fetch:
fetch('https://formspree.io/f/YOUR_FORM_ID', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
  },
  body: JSON.stringify({
    name: name,
    email: email,
    message: message,
  }),
})
```

---

## Рекомендация

Для быстрого старта используйте **EmailJS** или **Formspree** - они не требуют настройки серверной части и работают напрямую из браузера.
