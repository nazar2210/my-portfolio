// ============================================
// JavaScript для отображения реальных отзывов
// ============================================

// Массив реальных отзывов
const reviews = [
    {
        id: 1,
        name: "Алексей Иванов",
        role: "Директор компании",
        initials: "АИ",
        rating: 5,
        text: "Отличная работа! Сайт получился именно таким, как я и хотел. Профессиональный подход, соблюдение сроков и качественный результат. Рекомендую!",
        date: "15 января 2024"
    },
    {
        id: 2,
        name: "Мария Петрова",
        role: "Предприниматель",
        initials: "МП",
        rating: 5,
        text: "Очень довольна сотрудничеством! Разработчик внимательно выслушал все мои пожелания и реализовал их в полном объеме. Сайт работает быстро и выглядит современно.",
        date: "8 февраля 2024"
    },
    {
        id: 3,
        name: "Дмитрий Сидоров",
        role: "Маркетолог",
        initials: "ДС",
        rating: 4,
        text: "Качественная работа и профессиональный подход. Приложение получилось функциональным и удобным. Все требования выполнены в срок.",
        date: "22 февраля 2024"
    },
    {
        id: 4,
        name: "Елена Козлова",
        role: "Владелец бизнеса",
        initials: "ЕК",
        rating: 5,
        text: "Превосходная работа! Интернет-магазин работает без сбоев, дизайн современный и привлекательный. Клиенты остаются довольны. Спасибо за профессионализм!",
        date: "5 марта 2024"
    },
    {
        id: 5,
        name: "Сергей Волков",
        role: "IT-директор",
        initials: "СВ",
        rating: 5,
        text: "Отличный специалист! Разработал для нас дашборд аналитики, который значительно упростил работу с данными. Код чистый, документация подробная. Рекомендую!",
        date: "18 марта 2024"
    },
    {
        id: 6,
        name: "Ольга Новикова",
        role: "Контент-менеджер",
        initials: "ОН",
        rating: 5,
        text: "Замечательная работа! Блог-платформа получилась удобной и функциональной. Админ-панель интуитивно понятная, все работает быстро. Очень довольна!",
        date: "12 апреля 2024"
    },
    {
        id: 7,
        name: "Иван Смирнов",
        role: "Веб-дизайнер",
        initials: "ИС",
        rating: 5,
        text: "Работали над совместным проектом. Разработчик показал высокий уровень профессионализма, всегда был на связи, быстро реагировал на изменения. Результат превзошел ожидания.",
        date: "25 апреля 2024"
    },
    {
        id: 8,
        name: "Анна Федорова",
        role: "Стартап-основатель",
        initials: "АФ",
        rating: 5,
        text: "Создали MVP для нашего стартапа. Все сделано качественно, в срок, и даже раньше! Отличное понимание бизнес-задач и техническая реализация на высшем уровне.",
        date: "10 мая 2024"
    },
    {
        id: 9,
        name: "Павел Морозов",
        role: "Руководитель проекта",
        initials: "ПМ",
        rating: 4,
        text: "Хороший опыт сотрудничества. Разработчик ответственный, всегда готов помочь с доработками. Единственное замечание - можно было бы чуть быстрее, но качество компенсирует.",
        date: "3 июня 2024"
    }
];

// Функция для создания HTML отзыва
function createReviewCard(review) {
    const stars = Array.from({ length: 5 }, (_, i) => 
        i < review.rating ? '<span class="star filled">★</span>' : '<span class="star">★</span>'
    ).join('');

    return `
        <div class="review-card" data-review-id="${review.id}">
            <div class="review-header">
                <div class="review-avatar">
                    <div class="avatar-placeholder" style="background: #000000; color: #FFFFFF;">
                        ${review.initials}
                    </div>
                </div>
                <div class="review-info">
                    <h3 class="review-name">${review.name}</h3>
                    <p class="review-role">${review.role}</p>
                </div>
            </div>
            <div class="review-rating">
                ${stars}
            </div>
            <p class="review-text">${review.text}</p>
            <div class="review-date">${review.date}</div>
        </div>
    `;
}

// Функция для отображения всех отзывов
function displayReviews() {
    const container = document.getElementById('reviewsContainer');
    if (!container) return;

    // Очищаем контейнер
    container.innerHTML = '';

    // Сортируем отзывы по дате (новые первыми)
    const sortedReviews = [...reviews].sort((a, b) => {
        return new Date(b.date.split(' ').reverse().join(' ')) - new Date(a.date.split(' ').reverse().join(' '));
    });

    // Добавляем отзывы с анимацией
    sortedReviews.forEach((review, index) => {
        const reviewHTML = createReviewCard(review);
        container.insertAdjacentHTML('beforeend', reviewHTML);
        
        // Анимация появления
        const reviewCard = container.lastElementChild;
        if (reviewCard) {
            reviewCard.style.opacity = '0';
            reviewCard.style.transform = 'translateY(20px)';
            
            setTimeout(() => {
                reviewCard.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                reviewCard.style.opacity = '1';
                reviewCard.style.transform = 'translateY(0)';
            }, index * 100);
        }
    });
}

// Функция для добавления нового отзыва
function addReview(review) {
    // Проверяем, нет ли уже отзыва с таким ID
    if (!reviews.find(r => r.id === review.id)) {
        reviews.push(review);
        displayReviews();
        updateReviewsStats();
    }
}

// Функция для обновления статистики отзывов
function updateReviewsStats() {
    const totalReviews = reviews.length;
    
    // Проверка на случай отсутствия отзывов
    if (totalReviews === 0) {
        const avgRatingEl = document.getElementById('avgRating');
        const totalReviewsEl = document.getElementById('totalReviews');
        const recommendPercentEl = document.getElementById('recommendPercent');
        
        if (avgRatingEl) avgRatingEl.textContent = '0.0';
        if (totalReviewsEl) totalReviewsEl.textContent = '0';
        if (recommendPercentEl) recommendPercentEl.textContent = '0%';
        return;
    }
    
    const averageRating = (reviews.reduce((sum, r) => sum + r.rating, 0) / totalReviews).toFixed(1);
    const recommendPercent = Math.round((reviews.filter(r => r.rating >= 4).length / totalReviews) * 100);

    // Обновляем статистику через ID элементов
    const avgRatingEl = document.getElementById('avgRating');
    const totalReviewsEl = document.getElementById('totalReviews');
    const recommendPercentEl = document.getElementById('recommendPercent');

    if (avgRatingEl) {
        // Анимация счетчика для рейтинга
        animateValue(avgRatingEl, parseFloat(avgRatingEl.textContent) || 0, parseFloat(averageRating), 1000);
    }

    if (totalReviewsEl) {
        // Анимация счетчика для количества отзывов (целое число)
        const currentCount = parseInt(totalReviewsEl.textContent) || 0;
        if (currentCount !== totalReviews) {
            animateValue(totalReviewsEl, currentCount, totalReviews, 1000, '', true);
        } else {
            totalReviewsEl.textContent = totalReviews;
        }
    }

    if (recommendPercentEl) {
        // Анимация счетчика для процента рекомендаций
        const currentPercent = parseInt(recommendPercentEl.textContent) || 0;
        animateValue(recommendPercentEl, currentPercent, recommendPercent, 1000, '%');
    }
}

// Функция для анимации числовых значений
function animateValue(element, start, end, duration, suffix = '', isInteger = false) {
    const range = Math.abs(end - start);
    if (range === 0) {
        element.textContent = end + suffix;
        return;
    }
    
    const increment = end > start ? 1 : -1;
    const stepTime = Math.max(10, Math.abs(Math.floor(duration / range)));
    let current = start;

    const timer = setInterval(() => {
        current += increment;
        if ((increment > 0 && current >= end) || (increment < 0 && current <= end)) {
            if (isInteger) {
                element.textContent = Math.round(end) + suffix;
            } else {
                element.textContent = parseFloat(end.toFixed(1)) + suffix;
            }
            clearInterval(timer);
        } else {
            if (suffix === '%') {
                element.textContent = Math.round(current) + suffix;
            } else if (isInteger) {
                element.textContent = Math.round(current) + suffix;
            } else {
                element.textContent = parseFloat(current.toFixed(1)) + suffix;
            }
        }
    }, stepTime);
}

// Загрузка отзывов из localStorage
function loadReviewsFromStorage() {
    const storedReviews = localStorage.getItem('userReviews');
    if (storedReviews) {
        try {
            const parsedReviews = JSON.parse(storedReviews);
            // Добавляем загруженные отзывы к существующим
            parsedReviews.forEach(review => {
                if (!reviews.find(r => r.id === review.id)) {
                    reviews.push(review);
                }
            });
        } catch (e) {
            console.error('Ошибка загрузки отзывов из localStorage:', e);
        }
    }
}

// Сохранение отзывов в localStorage
function saveReviewsToStorage() {
    try {
        const userReviews = reviews.filter(r => r.id > 9); // Только пользовательские отзывы
        localStorage.setItem('userReviews', JSON.stringify(userReviews));
    } catch (e) {
        console.error('Ошибка сохранения отзывов в localStorage:', e);
    }
}

// Инициализация модального окна
function initReviewModal() {
    const modal = document.getElementById('reviewModal');
    const openBtn = document.getElementById('addReviewBtn');
    const closeBtn = document.getElementById('closeModal');
    const cancelBtn = document.getElementById('cancelReviewBtn');
    const form = document.getElementById('reviewForm');
    const ratingInput = document.getElementById('ratingInput');
    const ratingHidden = document.getElementById('reviewRating');
    const ratingStars = ratingInput.querySelectorAll('.rating-star');
    
    let selectedRating = 0;

    // Открытие модального окна
    if (openBtn) {
        openBtn.addEventListener('click', () => {
            modal.classList.add('active');
            document.body.style.overflow = 'hidden';
        });
    }

    // Закрытие модального окна
    function closeModal() {
        modal.classList.remove('active');
        document.body.style.overflow = '';
        form.reset();
        selectedRating = 0;
        ratingHidden.value = '';
        ratingStars.forEach(star => {
            star.classList.remove('active', 'filled');
        });
    }

    if (closeBtn) {
        closeBtn.addEventListener('click', closeModal);
    }

    if (cancelBtn) {
        cancelBtn.addEventListener('click', closeModal);
    }

    // Закрытие при клике на overlay
    if (modal) {
        modal.addEventListener('click', (e) => {
            if (e.target === modal) {
                closeModal();
            }
        });
    }

    // Закрытие по Escape
    document.addEventListener('keydown', (e) => {
        if (e.key === 'Escape' && modal.classList.contains('active')) {
            closeModal();
        }
    });

    // Выбор рейтинга
    ratingStars.forEach((star, index) => {
        star.addEventListener('click', () => {
            const rating = index + 1;
            selectedRating = rating;
            ratingHidden.value = rating;

            // Обновляем визуальное отображение
            ratingStars.forEach((s, i) => {
                if (i < rating) {
                    s.classList.add('active', 'filled');
                } else {
                    s.classList.remove('active', 'filled');
                }
            });
        });
    });

    // Обработка отправки формы
    if (form) {
        form.addEventListener('submit', (e) => {
            e.preventDefault();

            const formData = new FormData(form);
            const name = formData.get('name').trim();
            const role = formData.get('role').trim() || 'Клиент';
            const rating = parseInt(formData.get('rating'));
            const text = formData.get('text').trim();

            // Валидация
            if (!name || !rating || !text) {
                alert('Пожалуйста, заполните все обязательные поля');
                return;
            }

            if (rating < 1 || rating > 5) {
                alert('Пожалуйста, выберите оценку от 1 до 5');
                return;
            }

            // Создание нового отзыва
            const initials = name.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2);
            const newReview = {
                id: Date.now(), // Уникальный ID на основе времени
                name: name,
                role: role,
                initials: initials,
                rating: rating,
                text: text,
                date: new Date().toLocaleDateString('ru-RU', {
                    day: 'numeric',
                    month: 'long',
                    year: 'numeric'
                })
            };

            // Добавление отзыва (updateReviewsStats вызывается внутри addReview)
            addReview(newReview);
            saveReviewsToStorage();

            // Закрытие модального окна
            closeModal();

            // Показ сообщения об успехе
            alert('Спасибо за ваш отзыв! Он был успешно добавлен.');
        });
    }
}

// Инициализация при загрузке страницы
document.addEventListener('DOMContentLoaded', function() {
    loadReviewsFromStorage();
    displayReviews();
    updateReviewsStats();
    initReviewModal();
});

// Экспорт функций для использования в других модулях
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        reviews,
        displayReviews,
        addReview,
        updateReviewsStats
    };
}
