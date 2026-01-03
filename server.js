require('dotenv').config();
const express = require('express');
const path = require('path');
const nodemailer = require('nodemailer');
const cors = require('cors');

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Статические файлы
app.use(express.static(path.join(__dirname, '.')));

// Настройка nodemailer
const smtpPort = parseInt(process.env.SMTP_PORT || '465');
const transporter = nodemailer.createTransport({
  host: process.env.SMTP_HOST || 'smtp.mail.ru',
  port: smtpPort,
  secure: smtpPort === 465, // true для 465 (SSL), false для 587 (STARTTLS)
  auth: {
    user: process.env.SMTP_USER,
    pass: process.env.SMTP_PASS,
  },
  tls: {
    // Не проверять самоподписанные сертификаты (для некоторых серверов)
    rejectUnauthorized: false
  }
});

// Проверка подключения к SMTP
if (process.env.SMTP_USER && process.env.SMTP_PASS) {
  transporter.verify(function (error, success) {
    if (error) {
      console.log('❌ Ошибка подключения к SMTP:', error.message);
      console.log('⚠️  Email отправка не настроена. Проверьте .env файл.');
    } else {
      console.log('✅ SMTP сервер готов к отправке писем');
    }
  });
} else {
  console.log('⚠️  SMTP настройки не найдены. Создайте .env файл для работы email.');
}

// API маршрут для отправки email
app.post('/api/contact', async (req, res) => {
  try {
    const { name, email, subject, message } = req.body;

    // Валидация
    if (!name || !email || !subject || !message) {
      return res.status(400).json({
        success: false,
        message: 'Все поля обязательны для заполнения'
      });
    }

    // Проверка email
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(email)) {
      return res.status(400).json({
        success: false,
        message: 'Некорректный email адрес'
      });
    }

    // Если SMTP не настроен, возвращаем успех (для разработки)
    if (!process.env.SMTP_USER || !process.env.SMTP_PASS) {
      console.log('📧 Сообщение получено (SMTP не настроен):');
      console.log(`От: ${name} (${email})`);
      console.log(`Тема: ${subject}`);
      console.log(`Сообщение: ${message}`);
      
      return res.json({
        success: true,
        message: 'Сообщение получено (SMTP не настроен, проверьте консоль)'
      });
    }

    // Настройка письма
    const mailOptions = {
      from: `"${name}" <${process.env.SMTP_USER}>`,
      to: process.env.CONTACT_EMAIL || process.env.SMTP_USER,
      replyTo: email,
      subject: `[Портфолио] ${subject}`,
      html: `
        <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
          <h2 style="color: #667eea;">Новое сообщение с сайта-портфолио</h2>
          <div style="background: #f8f9fa; padding: 20px; border-radius: 10px; margin: 20px 0;">
            <p><strong>Имя:</strong> ${name}</p>
            <p><strong>Email:</strong> ${email}</p>
            <p><strong>Тема:</strong> ${subject}</p>
          </div>
          <div style="background: #ffffff; padding: 20px; border-left: 4px solid #667eea; margin: 20px 0;">
            <h3>Сообщение:</h3>
            <p style="white-space: pre-wrap; line-height: 1.6;">${message}</p>
          </div>
          <p style="color: #666; font-size: 12px; margin-top: 30px;">
            Это сообщение отправлено с формы обратной связи на сайте-портфолио.
          </p>
        </div>
      `,
      text: `
Новое сообщение с сайта-портфолио

Имя: ${name}
Email: ${email}
Тема: ${subject}

Сообщение:
${message}
      `
    };

    // Отправка письма
    const info = await transporter.sendMail(mailOptions);
    
    console.log('✅ Email отправлен:', info.messageId);

    res.json({
      success: true,
      message: 'Сообщение успешно отправлено!'
    });

  } catch (error) {
    console.error('❌ Ошибка отправки email:', error);
    res.status(500).json({
      success: false,
      message: 'Произошла ошибка при отправке сообщения. Попробуйте позже.'
    });
  }
});

// Маршрут для главной страницы
app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, 'index.html'));
});

// Запуск сервера
app.listen(PORT, () => {
  console.log(`🚀 Сервер запущен на http://localhost:${PORT}`);
  console.log(`📁 Рабочая директория: ${__dirname}`);
  console.log(`\nДля остановки нажмите Ctrl+C`);
});

