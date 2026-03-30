# Адаптивная вёрстка

## Mobile First подход

Сначала пишем стили для мобильных, потом расширяем для больших экранов.

```css
/* Базовые стили (mobile) */
.calculator__row {
    display: flex;
    flex-direction: column;
}

/* Tablet и выше */
@media (min-width: 768px) {
    .calculator__row {
        flex-direction: row;
        gap: 15px;
    }
}
```

---

## Breakpoints

```css
/* Mobile: до 480px */
/* Tablet: 481px - 768px */
/* Desktop: от 769px */

@media (max-width: 480px) { /* Mobile */ }
@media (min-width: 481px) and (max-width: 768px) { /* Tablet */ }
@media (min-width: 769px) { /* Desktop */ }
```

---

## Viewport Meta

В `<head>` обязательно:

```html
<meta name="viewport" content="width=device-width, initial-scale=1.0">
```

---

## Гибкие размеры

```css
/* Вместо фиксированных px */
.calculator {
    width: 100%;
    max-width: 500px;
    padding: 5%;
}

/* Относительные единицы */
font-size: 1rem;      /* от корневого размера */
padding: 1em;         /* от текущего font-size */
width: 100vw;         /* от ширины экрана */
height: 100vh;        /* от высоты экрана */
```

---

## Тестирование

1. DevTools → Toggle Device Toolbar (Ctrl+Shift+M)
2. Выбери устройство или задай размер
3. Проверь все точки перелома

---

**Следующий урок →** [04-forms.md](04-forms.md)
