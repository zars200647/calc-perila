# Лоадеры и спиннеры — готовый код

## Спиннер (круговой)

### CSS спиннер

```css
.spinner {
    width: 40px;
    height: 40px;
    border: 4px solid #e5e7eb;
    border-top-color: #3b82f6;
    border-radius: 50%;
    animation: spin 1s linear infinite;
}

@keyframes spin {
    to {
        transform: rotate(360deg);
    }
}

/* Размеры */
.spinner--sm {
    width: 20px;
    height: 20px;
    border-width: 2px;
}

.spinner--lg {
    width: 60px;
    height: 60px;
    border-width: 6px;
}

/* Цвета */
.spinner--white {
    border-color: rgba(255, 255, 255, 0.3);
    border-top-color: white;
}
```

```html
<div class="spinner"></div>
<div class="spinner spinner--sm"></div>
<div class="spinner spinner--lg"></div>
```

---

## Точки

```css
.dots {
    display: flex;
    gap: 8px;
}

.dots__dot {
    width: 12px;
    height: 12px;
    background: #3b82f6;
    border-radius: 50%;
    animation: dotPulse 1.4s infinite ease-in-out both;
}

.dots__dot:nth-child(1) { animation-delay: -0.32s; }
.dots__dot:nth-child(2) { animation-delay: -0.16s; }
.dots__dot:nth-child(3) { animation-delay: 0; }

@keyframes dotPulse {
    0%, 80%, 100% {
        transform: scale(0);
        opacity: 0.5;
    }
    40% {
        transform: scale(1);
        opacity: 1;
    }
}
```

```html
<div class="dots">
    <div class="dots__dot"></div>
    <div class="dots__dot"></div>
    <div class="dots__dot"></div>
</div>
```

---

## Bars (полоски)

```css
.bars {
    display: flex;
    align-items: flex-end;
    gap: 4px;
    height: 30px;
}

.bars__bar {
    width: 6px;
    background: #3b82f6;
    border-radius: 3px;
    animation: barGrow 1s ease-in-out infinite;
}

.bars__bar:nth-child(1) { animation-delay: 0s; }
.bars__bar:nth-child(2) { animation-delay: 0.1s; }
.bars__bar:nth-child(3) { animation-delay: 0.2s; }
.bars__bar:nth-child(4) { animation-delay: 0.3s; }

@keyframes barGrow {
    0%, 100% { height: 10px; }
    50% { height: 30px; }
}
```

```html
<div class="bars">
    <div class="bars__bar"></div>
    <div class="bars__bar"></div>
    <div class="bars__bar"></div>
    <div class="bars__bar"></div>
</div>
```

---

## Progress bar

```css
.progress {
    width: 100%;
    height: 8px;
    background: #e5e7eb;
    border-radius: 4px;
    overflow: hidden;
}

.progress__bar {
    height: 100%;
    background: #3b82f6;
    border-radius: 4px;
    transition: width 0.3s ease;
}

/* Анимированный (неопределённый) */
.progress--indeterminate .progress__bar {
    width: 30%;
    animation: progressIndeterminate 1.5s infinite ease-in-out;
}

@keyframes progressIndeterminate {
    0% { transform: translateX(-100%); }
    100% { transform: translateX(400%); }
}

/* С полосками */
.progress--striped .progress__bar {
    background-image: linear-gradient(
        45deg,
        rgba(255, 255, 255, 0.15) 25%,
        transparent 25%,
        transparent 50%,
        rgba(255, 255, 255, 0.15) 50%,
        rgba(255, 255, 255, 0.15) 75%,
        transparent 75%
    );
    background-size: 1rem 1rem;
    animation: progressStripes 1s linear infinite;
}

@keyframes progressStripes {
    from { background-position: 1rem 0; }
    to { background-position: 0 0; }
}
```

```html
<!-- Определённый -->
<div class="progress">
    <div class="progress__bar" style="width: 60%"></div>
</div>

<!-- Неопределённый -->
<div class="progress progress--indeterminate">
    <div class="progress__bar"></div>
</div>

<!-- С полосками -->
<div class="progress progress--striped">
    <div class="progress__bar" style="width: 75%"></div>
</div>
```

---

## Skeleton loader

```css
.skeleton {
    background: linear-gradient(
        90deg,
        #f0f0f0 25%,
        #e0e0e0 50%,
        #f0f0f0 75%
    );
    background-size: 200% 100%;
    animation: shimmer 1.5s infinite;
    border-radius: 4px;
}

@keyframes shimmer {
    0% { background-position: 200% 0; }
    100% { background-position: -200% 0; }
}

.skeleton-text {
    height: 16px;
    margin-bottom: 8px;
}

.skeleton-text:last-child {
    width: 80%;
}

.skeleton-title {
    height: 24px;
    width: 60%;
    margin-bottom: 16px;
}

.skeleton-avatar {
    width: 48px;
    height: 48px;
    border-radius: 50%;
}

.skeleton-image {
    width: 100%;
    height: 200px;
}
```

```html
<!-- Skeleton карточки -->
<div class="card">
    <div class="skeleton skeleton-image"></div>
    <div class="card-body">
        <div class="skeleton skeleton-title"></div>
        <div class="skeleton skeleton-text"></div>
        <div class="skeleton skeleton-text"></div>
        <div class="skeleton skeleton-text"></div>
    </div>
</div>
```

---

## Overlay loader

```css
.loader-overlay {
    position: fixed;
    inset: 0;
    z-index: 9999;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 16px;
    background: rgba(255, 255, 255, 0.9);
    backdrop-filter: blur(4px);
}

.loader-overlay__text {
    font-size: 14px;
    color: #6b7280;
}

/* Для блока */
.loader-container {
    position: relative;
}

.loader-container .loader-overlay {
    position: absolute;
    border-radius: inherit;
}
```

```html
<!-- Полноэкранный -->
<div class="loader-overlay">
    <div class="spinner spinner--lg"></div>
    <p class="loader-overlay__text">Загрузка...</p>
</div>

<!-- Для блока -->
<div class="card loader-container">
    <!-- Содержимое карточки -->
    <div class="loader-overlay">
        <div class="spinner"></div>
    </div>
</div>
```

---

## Кнопка с лоадером

```css
.btn-loading {
    position: relative;
    color: transparent !important;
    pointer-events: none;
}

.btn-loading::after {
    content: "";
    position: absolute;
    top: 50%;
    left: 50%;
    width: 20px;
    height: 20px;
    margin: -10px 0 0 -10px;
    border: 2px solid rgba(255, 255, 255, 0.3);
    border-top-color: white;
    border-radius: 50%;
    animation: spin 0.8s linear infinite;
}
```

```javascript
// Использование
const btn = document.querySelector('.btn');

btn.addEventListener('click', async () => {
    btn.classList.add('btn-loading');
    btn.disabled = true;

    try {
        await submitForm();
    } finally {
        btn.classList.remove('btn-loading');
        btn.disabled = false;
    }
});
```

---

## Пульсация

```css
.pulse {
    width: 40px;
    height: 40px;
    background: #3b82f6;
    border-radius: 50%;
    animation: pulse 2s infinite;
}

@keyframes pulse {
    0% {
        transform: scale(1);
        box-shadow: 0 0 0 0 rgba(59, 130, 246, 0.7);
    }
    70% {
        transform: scale(1);
        box-shadow: 0 0 0 20px rgba(59, 130, 246, 0);
    }
    100% {
        transform: scale(1);
        box-shadow: 0 0 0 0 rgba(59, 130, 246, 0);
    }
}
```

---

## Использование в калькуляторе

```javascript
// Показать лоадер при расчёте
function showLoader() {
    document.getElementById('result').innerHTML = `
        <div class="loader-overlay">
            <div class="spinner"></div>
            <p class="loader-overlay__text">Рассчитываем стоимость...</p>
        </div>
    `;
}

// При отправке формы
async function submitOrder() {
    const btn = document.querySelector('.submit-btn');
    btn.classList.add('btn-loading');
    btn.disabled = true;

    try {
        const response = await fetch('/api/order', {
            method: 'POST',
            body: formData
        });
        // ...
    } catch (error) {
        // ...
    } finally {
        btn.classList.remove('btn-loading');
        btn.disabled = false;
    }
}
```
