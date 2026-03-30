# Модальные окна — готовый код

## Простое модальное окно

### HTML

```html
<!-- Кнопка открытия -->
<button class="btn btn-primary" data-modal="order-modal">
    Оформить заказ
</button>

<!-- Модальное окно -->
<div class="modal" id="order-modal">
    <div class="modal__backdrop"></div>
    <div class="modal__container">
        <div class="modal__content">
            <button class="modal__close" data-modal-close>&times;</button>
            <h2 class="modal__title">Заголовок</h2>
            <div class="modal__body">
                <p>Содержимое модального окна</p>
            </div>
            <div class="modal__footer">
                <button class="btn btn-secondary" data-modal-close>Отмена</button>
                <button class="btn btn-primary">Подтвердить</button>
            </div>
        </div>
    </div>
</div>
```

### CSS

```css
.modal {
    position: fixed;
    inset: 0;
    z-index: 1000;
    display: none;
    align-items: center;
    justify-content: center;
    padding: 20px;
}

.modal.is-active {
    display: flex;
}

.modal__backdrop {
    position: absolute;
    inset: 0;
    background: rgba(0, 0, 0, 0.5);
    backdrop-filter: blur(4px);
}

.modal__container {
    position: relative;
    width: 100%;
    max-width: 500px;
    max-height: 90vh;
    overflow: auto;
    animation: modalSlideIn 0.3s ease;
}

@keyframes modalSlideIn {
    from {
        opacity: 0;
        transform: translateY(-20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.modal__content {
    background: white;
    border-radius: 16px;
    box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
}

.modal__close {
    position: absolute;
    top: 16px;
    right: 16px;
    width: 32px;
    height: 32px;
    padding: 0;
    font-size: 24px;
    line-height: 1;
    color: #6b7280;
    background: none;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: background 0.2s;
}

.modal__close:hover {
    background: #f3f4f6;
}

.modal__title {
    margin: 0;
    padding: 24px 24px 0;
    font-size: 20px;
    font-weight: 600;
}

.modal__body {
    padding: 16px 24px 24px;
}

.modal__footer {
    display: flex;
    justify-content: flex-end;
    gap: 12px;
    padding: 16px 24px;
    background: #f9fafb;
    border-top: 1px solid #e5e7eb;
    border-radius: 0 0 16px 16px;
}
```

### JavaScript

```javascript
// Открытие модалки
document.querySelectorAll('[data-modal]').forEach(trigger => {
    trigger.addEventListener('click', () => {
        const modalId = trigger.dataset.modal;
        const modal = document.getElementById(modalId);
        if (modal) {
            modal.classList.add('is-active');
            document.body.style.overflow = 'hidden';
        }
    });
});

// Закрытие по кнопке
document.querySelectorAll('[data-modal-close]').forEach(btn => {
    btn.addEventListener('click', () => {
        const modal = btn.closest('.modal');
        closeModal(modal);
    });
});

// Закрытие по клику на backdrop
document.querySelectorAll('.modal__backdrop').forEach(backdrop => {
    backdrop.addEventListener('click', () => {
        const modal = backdrop.closest('.modal');
        closeModal(modal);
    });
});

// Закрытие по Escape
document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') {
        const activeModal = document.querySelector('.modal.is-active');
        if (activeModal) {
            closeModal(activeModal);
        }
    }
});

function closeModal(modal) {
    modal.classList.remove('is-active');
    document.body.style.overflow = '';
}

// Программное открытие/закрытие
function openModal(id) {
    const modal = document.getElementById(id);
    if (modal) {
        modal.classList.add('is-active');
        document.body.style.overflow = 'hidden';
    }
}
```

---

## Модалка подтверждения

```html
<div class="modal" id="confirm-modal">
    <div class="modal__backdrop"></div>
    <div class="modal__container">
        <div class="modal__content" style="text-align: center;">
            <div style="padding: 32px;">
                <div class="modal__icon modal__icon--warning">
                    <i class="fas fa-exclamation-triangle"></i>
                </div>
                <h2 class="modal__title" style="padding: 0; margin-bottom: 12px;">
                    Удалить заказ?
                </h2>
                <p style="color: #6b7280; margin: 0 0 24px;">
                    Это действие нельзя отменить
                </p>
                <div style="display: flex; gap: 12px; justify-content: center;">
                    <button class="btn btn-secondary" data-modal-close>Отмена</button>
                    <button class="btn btn-danger" id="confirm-delete">Удалить</button>
                </div>
            </div>
        </div>
    </div>
</div>
```

```css
.modal__icon {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 64px;
    height: 64px;
    margin-bottom: 16px;
    border-radius: 50%;
    font-size: 28px;
}

.modal__icon--warning {
    background: #fef3c7;
    color: #f59e0b;
}

.modal__icon--success {
    background: #dcfce7;
    color: #22c55e;
}

.modal__icon--error {
    background: #fee2e2;
    color: #ef4444;
}
```

---

## Модалка с формой

```html
<div class="modal" id="order-form-modal">
    <div class="modal__backdrop"></div>
    <div class="modal__container">
        <div class="modal__content">
            <button class="modal__close" data-modal-close>&times;</button>

            <div class="modal__header">
                <h2 class="modal__title">Оформить заказ</h2>
                <p class="modal__subtitle">Заполните форму и мы свяжемся с вами</p>
            </div>

            <form class="modal__form">
                <div class="modal__body">
                    <div class="form-group">
                        <label class="form-label form-label--required">Имя</label>
                        <input type="text" class="form-input" name="name" required>
                    </div>
                    <div class="form-group">
                        <label class="form-label form-label--required">Телефон</label>
                        <input type="tel" class="form-input" name="phone" required>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Комментарий</label>
                        <textarea class="form-textarea" name="comment" rows="3"></textarea>
                    </div>

                    <!-- Скрытые данные расчёта -->
                    <input type="hidden" name="calc_data" id="modal-calc-data">
                </div>

                <div class="modal__footer">
                    <button type="button" class="btn btn-secondary" data-modal-close>
                        Отмена
                    </button>
                    <button type="submit" class="btn btn-primary">
                        Отправить заявку
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>
```

```css
.modal__header {
    padding: 24px 24px 0;
}

.modal__subtitle {
    margin: 8px 0 0;
    color: #6b7280;
    font-size: 14px;
}

.modal__form .modal__body {
    padding-top: 24px;
}
```

---

## Полноэкранная модалка (галерея)

```css
.modal--fullscreen .modal__container {
    width: 100%;
    max-width: 100%;
    height: 100%;
    max-height: 100%;
}

.modal--fullscreen .modal__content {
    height: 100%;
    border-radius: 0;
    display: flex;
    flex-direction: column;
}

.modal--fullscreen .modal__body {
    flex: 1;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 0;
    background: #000;
}

.modal--fullscreen .modal__body img {
    max-width: 100%;
    max-height: 100%;
    object-fit: contain;
}
```

---

## Drawer (боковая панель)

```css
.drawer {
    position: fixed;
    inset: 0;
    z-index: 1000;
    display: none;
}

.drawer.is-active {
    display: block;
}

.drawer__backdrop {
    position: absolute;
    inset: 0;
    background: rgba(0, 0, 0, 0.5);
}

.drawer__panel {
    position: absolute;
    top: 0;
    right: 0;
    width: 100%;
    max-width: 400px;
    height: 100%;
    background: white;
    box-shadow: -4px 0 20px rgba(0, 0, 0, 0.15);
    transform: translateX(100%);
    transition: transform 0.3s ease;
}

.drawer.is-active .drawer__panel {
    transform: translateX(0);
}

.drawer__header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 20px;
    border-bottom: 1px solid #e5e7eb;
}

.drawer__body {
    padding: 20px;
    overflow-y: auto;
    height: calc(100% - 70px);
}
```

```html
<div class="drawer" id="cart-drawer">
    <div class="drawer__backdrop"></div>
    <div class="drawer__panel">
        <div class="drawer__header">
            <h3>Корзина</h3>
            <button class="modal__close" data-drawer-close>&times;</button>
        </div>
        <div class="drawer__body">
            <!-- Содержимое -->
        </div>
    </div>
</div>
```
