# CSS кнопки — готовые стили

## Базовая кнопка

```css
.btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 12px 24px;
    font-size: 16px;
    font-weight: 500;
    line-height: 1;
    text-decoration: none;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: all 0.2s ease;
}

.btn:focus {
    outline: none;
    box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.3);
}

.btn:disabled {
    opacity: 0.5;
    cursor: not-allowed;
}
```

---

## Варианты цветов

```css
/* Primary */
.btn-primary {
    background: #3b82f6;
    color: white;
}
.btn-primary:hover {
    background: #2563eb;
}

/* Secondary */
.btn-secondary {
    background: #6b7280;
    color: white;
}
.btn-secondary:hover {
    background: #4b5563;
}

/* Success */
.btn-success {
    background: #22c55e;
    color: white;
}
.btn-success:hover {
    background: #16a34a;
}

/* Danger */
.btn-danger {
    background: #ef4444;
    color: white;
}
.btn-danger:hover {
    background: #dc2626;
}

/* Warning */
.btn-warning {
    background: #f59e0b;
    color: white;
}
.btn-warning:hover {
    background: #d97706;
}
```

---

## Outline кнопки

```css
.btn-outline {
    background: transparent;
    border: 2px solid currentColor;
}

.btn-outline-primary {
    color: #3b82f6;
    border-color: #3b82f6;
}
.btn-outline-primary:hover {
    background: #3b82f6;
    color: white;
}

.btn-outline-dark {
    color: #1f2937;
    border-color: #1f2937;
}
.btn-outline-dark:hover {
    background: #1f2937;
    color: white;
}
```

---

## Ghost кнопка

```css
.btn-ghost {
    background: transparent;
    color: #3b82f6;
    border: none;
}
.btn-ghost:hover {
    background: rgba(59, 130, 246, 0.1);
}
```

---

## Размеры

```css
.btn-sm {
    padding: 8px 16px;
    font-size: 14px;
}

.btn-lg {
    padding: 16px 32px;
    font-size: 18px;
}

.btn-block {
    display: flex;
    width: 100%;
}
```

---

## С иконкой

```css
.btn i,
.btn svg {
    margin-right: 8px;
}

.btn-icon-right i,
.btn-icon-right svg {
    margin-right: 0;
    margin-left: 8px;
}

/* Только иконка */
.btn-icon {
    padding: 12px;
    border-radius: 50%;
}
```

```html
<button class="btn btn-primary">
    <i class="fas fa-shopping-cart"></i>
    Купить
</button>

<button class="btn btn-primary btn-icon-right">
    Далее
    <i class="fas fa-arrow-right"></i>
</button>

<button class="btn btn-primary btn-icon">
    <i class="fas fa-plus"></i>
</button>
```

---

## С лоадером

```css
.btn-loading {
    position: relative;
    pointer-events: none;
}

.btn-loading .btn-text {
    visibility: hidden;
}

.btn-loading::after {
    content: "";
    position: absolute;
    width: 16px;
    height: 16px;
    border: 2px solid transparent;
    border-top-color: currentColor;
    border-radius: 50%;
    animation: spin 0.8s linear infinite;
}

@keyframes spin {
    to { transform: rotate(360deg); }
}
```

```html
<button class="btn btn-primary btn-loading">
    <span class="btn-text">Отправить</span>
</button>
```

---

## Группа кнопок

```css
.btn-group {
    display: inline-flex;
}

.btn-group .btn {
    border-radius: 0;
}

.btn-group .btn:first-child {
    border-radius: 8px 0 0 8px;
}

.btn-group .btn:last-child {
    border-radius: 0 8px 8px 0;
}

.btn-group .btn + .btn {
    border-left: 1px solid rgba(255, 255, 255, 0.2);
}
```

```html
<div class="btn-group">
    <button class="btn btn-primary">Левая</button>
    <button class="btn btn-primary">Центр</button>
    <button class="btn btn-primary">Правая</button>
</div>
```

---

## Анимированные кнопки

### Подъём при hover

```css
.btn-lift:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}
```

### Нажатие

```css
.btn-press:active {
    transform: scale(0.98);
}
```

### Pulse эффект

```css
.btn-pulse {
    animation: pulse 2s infinite;
}

@keyframes pulse {
    0%, 100% {
        box-shadow: 0 0 0 0 rgba(59, 130, 246, 0.4);
    }
    50% {
        box-shadow: 0 0 0 10px rgba(59, 130, 246, 0);
    }
}
```

### Shine эффект

```css
.btn-shine {
    position: relative;
    overflow: hidden;
}

.btn-shine::before {
    content: "";
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(
        90deg,
        transparent,
        rgba(255, 255, 255, 0.3),
        transparent
    );
    transition: left 0.5s;
}

.btn-shine:hover::before {
    left: 100%;
}
```

---

## Градиентная кнопка

```css
.btn-gradient {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
}

.btn-gradient:hover {
    background: linear-gradient(135deg, #5a67d8 0%, #6b46c1 100%);
}
```

---

## 3D кнопка

```css
.btn-3d {
    background: #3b82f6;
    color: white;
    border: none;
    border-bottom: 4px solid #1d4ed8;
    border-radius: 8px;
}

.btn-3d:hover {
    border-bottom-width: 2px;
    transform: translateY(2px);
}

.btn-3d:active {
    border-bottom-width: 0;
    transform: translateY(4px);
}
```

---

## Полный пример для калькулятора

```css
/* Основная кнопка расчёта */
.calc-btn {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    width: 100%;
    padding: 16px 24px;
    font-size: 18px;
    font-weight: 600;
    color: white;
    background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
    border: none;
    border-radius: 12px;
    cursor: pointer;
    transition: all 0.2s ease;
}

.calc-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 20px rgba(59, 130, 246, 0.3);
}

.calc-btn:active {
    transform: translateY(0);
}

.calc-btn:disabled {
    background: #9ca3af;
    cursor: not-allowed;
    transform: none;
    box-shadow: none;
}

/* Кнопка заказа */
.order-btn {
    background: linear-gradient(135deg, #22c55e 0%, #16a34a 100%);
}

.order-btn:hover {
    box-shadow: 0 8px 20px rgba(34, 197, 94, 0.3);
}
```

```html
<button class="calc-btn">
    <i class="fas fa-calculator"></i>
    Рассчитать стоимость
</button>

<button class="calc-btn order-btn">
    <i class="fas fa-paper-plane"></i>
    Отправить заявку
</button>
```
