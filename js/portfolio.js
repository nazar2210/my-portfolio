// ============================================
// JavaScript для страницы портфолио
// ============================================

document.addEventListener('DOMContentLoaded', function() {
    initPortfolioAnimations();
});

// ============================================
// Анимации портфолио
// ============================================
function initPortfolioAnimations() {
    const portfolioItems = document.querySelectorAll('.portfolio-item');

    portfolioItems.forEach((item, index) => {
        // Начальная анимация появления
        item.style.opacity = '0';
        item.style.transform = 'translateY(30px)';
        
        setTimeout(() => {
            item.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
            item.style.opacity = '1';
            item.style.transform = 'translateY(0)';
        }, index * 100);

        // Эффект при наведении на изображение
        const portfolioImage = item.querySelector('.portfolio-image');
        if (portfolioImage) {
            portfolioImage.addEventListener('mouseenter', function() {
                this.style.transform = 'scale(1.05)';
            });

            portfolioImage.addEventListener('mouseleave', function() {
                this.style.transform = 'scale(1)';
            });
        }
    });

    // Анимация для ссылок в overlay
    const portfolioLinks = document.querySelectorAll('.portfolio-link');
    portfolioLinks.forEach((link, index) => {
        link.addEventListener('click', function(e) {
            // Добавляем эффект пульсации
            this.style.animation = 'pulse 0.3s ease';
            setTimeout(() => {
                this.style.animation = '';
            }, 300);
        });
    });
}

// ============================================
// Модальное окно для просмотра проекта (опционально)
// ============================================
function openProjectModal(projectId) {
    // Здесь можно добавить функционал модального окна
    // для просмотра деталей проекта
    console.log('Открыть проект:', projectId);
}

// Добавляем обработчики для ссылок портфолио
document.querySelectorAll('.portfolio-link').forEach(link => {
    link.addEventListener('click', function(e) {
        // Можно добавить логику для открытия проекта
        // или предотвратить переход по умолчанию
    });
});

