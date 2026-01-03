// ============================================
// JavaScript для страницы контактов
// ============================================

document.addEventListener('DOMContentLoaded', function() {
    initContactForm();
    initContactAnimations();
});

// ============================================
// Форма обратной связи
// ============================================
function initContactForm() {
    const contactForm = document.getElementById('contactForm');
    const formMessage = document.getElementById('formMessage');

    if (contactForm) {
        contactForm.addEventListener('submit', function(e) {
            e.preventDefault();

            // Получаем данные формы
            const formData = {
                name: document.getElementById('name').value.trim(),
                email: document.getElementById('email').value.trim(),
                subject: document.getElementById('subject').value.trim(),
                message: document.getElementById('message').value.trim()
            };

            // Валидация
            if (!validateForm(formData)) {
                return;
            }

            // Показываем состояние загрузки
            const submitButton = contactForm.querySelector('button[type="submit"]');
            const originalText = submitButton.textContent;
            submitButton.textContent = 'Отправка...';
            submitButton.disabled = true;

            // Для безопасности: санитизация данных перед отправкой
            const sanitizedData = {
                name: sanitizeInput(formData.name),
                email: sanitizeInput(formData.email),
                subject: sanitizeInput(formData.subject),
                message: sanitizeInput(formData.message)
            };

            // Отправка данных на сервер
            fetch('/api/contact', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(sanitizedData)
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    showFormMessage('success', 'Спасибо! Ваше сообщение отправлено. Я свяжусь с вами в ближайшее время.');
                    contactForm.reset();
                } else {
                    showFormMessage('error', data.message || 'Произошла ошибка. Попробуйте еще раз.');
                }
            })
            .catch(error => {
                console.error('Ошибка отправки:', error);
                showFormMessage('error', 'Произошла ошибка при отправке. Проверьте подключение к интернету и попробуйте еще раз.');
            })
            .finally(() => {
                submitButton.textContent = originalText;
                submitButton.disabled = false;
            });
        });
    }
}

// ============================================
// Валидация формы
// ============================================
function validateForm(formData) {
    const formMessage = document.getElementById('formMessage');

    // Проверка имени
    if (formData.name.length < 2) {
        showFormMessage('error', 'Имя должно содержать минимум 2 символа.');
        return false;
    }

    // Проверка email
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(formData.email)) {
        showFormMessage('error', 'Пожалуйста, введите корректный email адрес.');
        return false;
    }

    // Проверка темы
    if (formData.subject.length < 3) {
        showFormMessage('error', 'Тема должна содержать минимум 3 символа.');
        return false;
    }

    // Проверка сообщения
    if (formData.message.length < 10) {
        showFormMessage('error', 'Сообщение должно содержать минимум 10 символов.');
        return false;
    }

    return true;
}

// ============================================
// Показать сообщение формы
// ============================================
function showFormMessage(type, message) {
    const formMessage = document.getElementById('formMessage');
    if (formMessage) {
        formMessage.textContent = message;
        formMessage.className = `form-message ${type}`;
        formMessage.style.display = 'block';

        // Плавное появление
        setTimeout(() => {
            formMessage.style.opacity = '1';
            formMessage.style.transform = 'translateY(0)';
        }, 10);
    }
}

// ============================================
// Скрыть сообщение формы
// ============================================
function hideFormMessage() {
    const formMessage = document.getElementById('formMessage');
    if (formMessage) {
        formMessage.style.opacity = '0';
        formMessage.style.transform = 'translateY(-10px)';
        setTimeout(() => {
            formMessage.style.display = 'none';
        }, 300);
    }
}

// ============================================
// Анимации для страницы контактов
// ============================================
function initContactAnimations() {
    // Анимация для контактных элементов
    const contactItems = document.querySelectorAll('.contact-item');
    contactItems.forEach((item, index) => {
        item.style.opacity = '0';
        item.style.transform = 'translateX(-20px)';

        setTimeout(() => {
            item.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
            item.style.opacity = '1';
            item.style.transform = 'translateX(0)';
        }, index * 100);
    });

    // Анимация для формы
    const contactForm = document.querySelector('.contact-form');
    if (contactForm) {
        contactForm.style.opacity = '0';
        contactForm.style.transform = 'translateY(20px)';

        setTimeout(() => {
            contactForm.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
            contactForm.style.opacity = '1';
            contactForm.style.transform = 'translateY(0)';
        }, 300);
    }

    // Эффект фокуса для полей формы
    const formInputs = document.querySelectorAll('.form-group input, .form-group textarea');
    formInputs.forEach(input => {
        input.addEventListener('focus', function() {
            this.parentElement.style.transform = 'scale(1.02)';
            this.parentElement.style.transition = 'transform 0.2s ease';
        });

        input.addEventListener('blur', function() {
            this.parentElement.style.transform = 'scale(1)';
        });
    });
}

// ============================================
// Копирование контактной информации
// ============================================
function copyToClipboard(text) {
    navigator.clipboard.writeText(text).then(() => {
        // Показываем уведомление об успешном копировании
        showNotification('Скопировано в буфер обмена!');
    }).catch(err => {
        console.error('Ошибка копирования:', err);
    });
}

// ============================================
// Санитизация ввода (защита от XSS)
// ============================================
function sanitizeInput(input) {
    const div = document.createElement('div');
    div.textContent = input;
    return div.innerHTML;
}

// ============================================
// Показать уведомление
// ============================================
function showNotification(message) {
    const notification = document.createElement('div');
    notification.className = 'notification';
    notification.textContent = message;
    notification.style.cssText = `
        position: fixed;
        top: 100px;
        right: 20px;
        background: #667eea;
        color: white;
        padding: 1rem 1.5rem;
        border-radius: 10px;
        box-shadow: 0 4px 16px rgba(0, 0, 0, 0.2);
        z-index: 10000;
        animation: slideIn 0.3s ease;
    `;

    document.body.appendChild(notification);

    setTimeout(() => {
        notification.style.animation = 'slideOut 0.3s ease';
        setTimeout(() => {
            document.body.removeChild(notification);
        }, 300);
    }, 3000);
}

