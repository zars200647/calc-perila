# Доступность (Accessibility) — основы

## Что такое доступность

**Accessibility (a11y)** — это практика создания сайтов, доступных для всех пользователей, включая людей с ограниченными возможностями:
- Слабовидящие (используют скринридеры)
- С нарушениями моторики (используют только клавиатуру)
- Глухие и слабослышащие
- С когнитивными нарушениями

**Бонус:** Доступный сайт = лучшее SEO + лучший UX для всех.

---

## Семантический HTML

### Используйте правильные теги

```html
<!-- Плохо: всё на div'ах -->
<div class="button" onclick="submit()">Отправить</div>
<div class="link" onclick="goTo()">Перейти</div>
<div class="header">Шапка</div>

<!-- Хорошо: семантические теги -->
<button type="submit">Отправить</button>
<a href="/page">Перейти</a>
<header>Шапка</header>
```

### Структура документа

```html
<header>
    <nav aria-label="Главное меню">
        <ul>
            <li><a href="/">Главная</a></li>
            <li><a href="/calculator">Калькулятор</a></li>
        </ul>
    </nav>
</header>

<main>
    <h1>Заголовок страницы</h1>
    <!-- Основной контент -->
</main>

<aside aria-label="Боковая панель">
    <!-- Дополнительная информация -->
</aside>

<footer>
    <!-- Подвал -->
</footer>
```

---

## Формы

### Связывайте label с input

```html
<!-- Способ 1: for + id -->
<label for="length">Длина (м)</label>
<input type="number" id="length" name="length">

<!-- Способ 2: вложенный input -->
<label>
    Длина (м)
    <input type="number" name="length">
</label>
```

### Группировка полей

```html
<fieldset>
    <legend>Выберите материал</legend>

    <label>
        <input type="radio" name="material" value="steel">
        Нержавеющая сталь
    </label>

    <label>
        <input type="radio" name="material" value="black">
        Чёрный металл
    </label>
</fieldset>
```

### Обязательные поля и ошибки

```html
<!-- Обязательное поле -->
<label for="phone">
    Телефон <span aria-hidden="true">*</span>
    <span class="visually-hidden">(обязательно)</span>
</label>
<input
    type="tel"
    id="phone"
    name="phone"
    required
    aria-required="true"
    aria-describedby="phone-hint"
>
<span id="phone-hint" class="hint">Формат: +7 (999) 123-45-67</span>

<!-- Поле с ошибкой -->
<input
    type="email"
    id="email"
    aria-invalid="true"
    aria-describedby="email-error"
>
<span id="email-error" class="error" role="alert">
    Введите корректный email
</span>
```

---

## Кнопки и интерактивные элементы

### Кнопки

```html
<!-- Кнопка отправки формы -->
<button type="submit">Рассчитать стоимость</button>

<!-- Кнопка-действие (не отправка) -->
<button type="button" onclick="clearForm()">Очистить</button>

<!-- Кнопка с иконкой -->
<button type="button" aria-label="Закрыть модальное окно">
    <svg aria-hidden="true"><!-- иконка X --></svg>
</button>

<!-- Кнопка-переключатель -->
<button
    type="button"
    aria-pressed="false"
    onclick="toggleDarkMode()"
>
    Тёмная тема
</button>
```

### Ссылки vs Кнопки

```html
<!-- Ссылка: переход на другую страницу -->
<a href="/contacts">Контакты</a>

<!-- Кнопка: действие на текущей странице -->
<button type="button" onclick="showModal()">Открыть форму</button>

<!-- НЕ делайте так! -->
<a href="#" onclick="doSomething()">Кнопка</a>
<div onclick="doSomething()">Кнопка</div>
```

---

## Изображения

### Alt-тексты

```html
<!-- Информативное изображение -->
<img
    src="perila-lestnitza.jpg"
    alt="Перила из нержавейки на винтовой лестнице в частном доме"
>

<!-- Декоративное изображение -->
<img src="decoration.png" alt="" role="presentation">

<!-- Сложное изображение (график, схема) -->
<figure>
    <img
        src="price-chart.png"
        alt="График зависимости цены от длины перил"
        aria-describedby="chart-desc"
    >
    <figcaption id="chart-desc">
        Цена растёт линейно: 3500 руб/м для нержавейки,
        2000 руб/м для чёрного металла.
    </figcaption>
</figure>

<!-- SVG иконки -->
<button aria-label="Добавить в корзину">
    <svg aria-hidden="true" focusable="false">
        <use href="#icon-cart"></use>
    </svg>
</button>
```

---

## Клавиатурная навигация

### Focus стили

```css
/* Не убирайте outline полностью! */
/* Плохо */
*:focus { outline: none; }

/* Хорошо: кастомный focus */
:focus {
    outline: 2px solid #3b82f6;
    outline-offset: 2px;
}

/* Только для мыши скрыть */
:focus:not(:focus-visible) {
    outline: none;
}

:focus-visible {
    outline: 2px solid #3b82f6;
    outline-offset: 2px;
}
```

### Skip-link (пропуск навигации)

```html
<body>
    <a href="#main-content" class="skip-link">
        Перейти к основному содержимому
    </a>

    <header><!-- длинная навигация --></header>

    <main id="main-content">
        <!-- контент -->
    </main>
</body>
```

```css
.skip-link {
    position: absolute;
    top: -40px;
    left: 0;
    padding: 8px;
    background: #000;
    color: #fff;
    z-index: 100;
}

.skip-link:focus {
    top: 0;
}
```

### Порядок табуляции

```html
<!-- tabindex="0": добавить в естественный порядок -->
<div tabindex="0" role="button">Кастомная кнопка</div>

<!-- tabindex="-1": можно фокусировать программно, но не табом -->
<div id="modal" tabindex="-1">Модальное окно</div>

<!-- tabindex="1+": НЕ используйте! Ломает естественный порядок -->
```

---

## ARIA атрибуты

### Роли (role)

```html
<!-- Кастомные элементы с ролями -->
<div role="button" tabindex="0">Кнопка</div>
<div role="alert">Ошибка!</div>
<div role="dialog" aria-modal="true">Модальное окно</div>
<div role="progressbar" aria-valuenow="75" aria-valuemin="0" aria-valuemax="100">
    75%
</div>
```

### Состояния

```html
<!-- Развёрнутый/свёрнутый -->
<button aria-expanded="false" aria-controls="menu">Меню</button>
<ul id="menu" hidden>...</ul>

<!-- Активная вкладка -->
<button role="tab" aria-selected="true">Вкладка 1</button>
<button role="tab" aria-selected="false">Вкладка 2</button>

<!-- Загрузка -->
<div aria-busy="true" aria-live="polite">Загрузка...</div>

<!-- Скрыто от скринридера -->
<span aria-hidden="true">★★★☆☆</span>
<span class="visually-hidden">Рейтинг: 3 из 5</span>
```

### Live regions

```html
<!-- Объявления для скринридеров -->
<div aria-live="polite" id="calc-result">
    <!-- Результат расчёта появится здесь -->
</div>

<!-- Срочные сообщения -->
<div aria-live="assertive" role="alert">
    Ошибка! Заполните обязательные поля.
</div>
```

```javascript
// JavaScript: объявить результат
document.getElementById('calc-result').textContent =
    'Стоимость перил: 58 250 рублей';
// Скринридер автоматически озвучит изменение
```

---

## Цвета и контраст

### Минимальный контраст

- **Обычный текст:** 4.5:1
- **Крупный текст (18px+ или 14px+ bold):** 3:1
- **UI элементы:** 3:1

```css
/* Проверьте контраст! */
/* Плохо: светло-серый на белом */
.text { color: #999; background: #fff; } /* 2.8:1 — не проходит */

/* Хорошо */
.text { color: #666; background: #fff; } /* 5.7:1 — OK */
```

### Не полагайтесь только на цвет

```html
<!-- Плохо: только цвет указывает на ошибку -->
<input style="border-color: red;">

<!-- Хорошо: цвет + иконка + текст -->
<input aria-invalid="true" style="border-color: red;">
<span class="error">
    <svg aria-hidden="true"><!-- иконка ошибки --></svg>
    Поле обязательно для заполнения
</span>
```

---

## CSS для доступности

### Скрытие визуально (но не от скринридеров)

```css
.visually-hidden {
    position: absolute;
    width: 1px;
    height: 1px;
    padding: 0;
    margin: -1px;
    overflow: hidden;
    clip: rect(0, 0, 0, 0);
    white-space: nowrap;
    border: 0;
}
```

```html
<button>
    <svg aria-hidden="true"><!-- иконка --></svg>
    <span class="visually-hidden">Удалить товар</span>
</button>
```

### Reduced motion

```css
/* Для пользователей, которые отключили анимации */
@media (prefers-reduced-motion: reduce) {
    *,
    *::before,
    *::after {
        animation-duration: 0.01ms !important;
        animation-iteration-count: 1 !important;
        transition-duration: 0.01ms !important;
    }
}
```

---

## Модальные окна

```html
<div
    id="modal"
    role="dialog"
    aria-modal="true"
    aria-labelledby="modal-title"
    aria-describedby="modal-desc"
>
    <h2 id="modal-title">Оформить заказ</h2>
    <p id="modal-desc">Заполните форму для оформления заказа</p>

    <form>
        <!-- Поля формы -->
    </form>

    <button type="button" aria-label="Закрыть окно">×</button>
</div>
```

```javascript
// При открытии:
// 1. Установить фокус на модалку
modal.focus();
// 2. Запретить скролл body
document.body.style.overflow = 'hidden';
// 3. Ловушка фокуса (focus trap)

// При закрытии:
// 1. Вернуть фокус на кнопку, которая открыла модалку
triggerButton.focus();
```

---

## Чек-лист доступности

### HTML
- [ ] Язык страницы указан `<html lang="ru">`
- [ ] Есть один `<h1>` и правильная иерархия заголовков
- [ ] Все интерактивные элементы доступны с клавиатуры
- [ ] Все `<img>` имеют alt
- [ ] Все `<input>` связаны с `<label>`

### Клавиатура
- [ ] Все функции доступны с клавиатуры
- [ ] Есть видимый focus-индикатор
- [ ] Tab-порядок логичный
- [ ] Есть skip-link

### ARIA
- [ ] ARIA используется только когда нужно
- [ ] Кастомные элементы имеют правильные роли
- [ ] Динамический контент объявляется через aria-live

### Цвета
- [ ] Контраст текста минимум 4.5:1
- [ ] Информация передаётся не только цветом

---

## Инструменты проверки

- **axe DevTools** — расширение для браузера
- **WAVE** — wave.webaim.org
- **Lighthouse** — встроен в Chrome DevTools
- **NVDA** — бесплатный скринридер (Windows)
- **VoiceOver** — встроен в macOS/iOS
