# Цвета и палитры

## Генераторы палитр

### Coolors
**https://coolors.co/**

Лучший генератор палитр. Нажимай пробел для генерации.

- Экспорт в CSS, SCSS, PDF
- Сохранение палитр
- Проверка контраста
- Коллекция готовых палитр

---

### Adobe Color
**https://color.adobe.com/**

Профессиональный инструмент с цветовыми правилами:
- Complementary (дополнительные)
- Analogous (аналогичные)
- Triadic (триада)
- Split-Complementary

---

### Paletton
**https://paletton.com/**

Цветовой круг с настройками.

---

### ColorHunt
**https://colorhunt.co/**

Готовые палитры от сообщества.

---

## Форматы цветов

```css
/* HEX */
color: #3498db;
color: #3498db80;  /* С прозрачностью (80 = 50%) */

/* RGB */
color: rgb(52, 152, 219);
color: rgba(52, 152, 219, 0.5);  /* С прозрачностью */

/* HSL (удобнее для вариаций) */
color: hsl(204, 70%, 53%);
color: hsla(204, 70%, 53%, 0.5);

/* Современный синтаксис */
color: rgb(52 152 219);
color: rgb(52 152 219 / 50%);
color: hsl(204 70% 53% / 50%);
```

### Когда какой формат

- **HEX** — компактный, для простых цветов
- **RGB** — когда нужна прозрачность
- **HSL** — для создания оттенков и вариаций

```css
/* HSL удобен для вариаций */
:root {
    --primary-h: 204;
    --primary-s: 70%;
    --primary-l: 53%;

    --primary: hsl(var(--primary-h), var(--primary-s), var(--primary-l));
    --primary-light: hsl(var(--primary-h), var(--primary-s), 70%);
    --primary-dark: hsl(var(--primary-h), var(--primary-s), 40%);
}
```

---

## Проверка контраста

### WebAIM Contrast Checker
**https://webaim.org/resources/contrastchecker/**

Проверка соответствия WCAG:
- **AA** — минимум 4.5:1 для текста
- **AAA** — минимум 7:1 для текста

### Coolors Contrast Checker
**https://coolors.co/contrast-checker**

---

## Популярные цвета

### Синие
```css
--blue-50: #eff6ff;
--blue-100: #dbeafe;
--blue-200: #bfdbfe;
--blue-300: #93c5fd;
--blue-400: #60a5fa;
--blue-500: #3b82f6;
--blue-600: #2563eb;
--blue-700: #1d4ed8;
--blue-800: #1e40af;
--blue-900: #1e3a8a;
```

### Зелёные
```css
--green-500: #22c55e;
--emerald-500: #10b981;
--teal-500: #14b8a6;
```

### Красные
```css
--red-500: #ef4444;
--rose-500: #f43f5e;
--orange-500: #f97316;
```

### Нейтральные (серые)
```css
--gray-50: #f9fafb;
--gray-100: #f3f4f6;
--gray-200: #e5e7eb;
--gray-300: #d1d5db;
--gray-400: #9ca3af;
--gray-500: #6b7280;
--gray-600: #4b5563;
--gray-700: #374151;
--gray-800: #1f2937;
--gray-900: #111827;
```

---

## CSS переменные для цветов

```css
:root {
    /* Основные */
    --color-primary: #3498db;
    --color-secondary: #2ecc71;
    --color-accent: #e74c3c;

    /* Текст */
    --color-text: #333333;
    --color-text-muted: #666666;
    --color-text-light: #999999;

    /* Фон */
    --color-bg: #ffffff;
    --color-bg-alt: #f5f5f5;
    --color-bg-dark: #1a1a1a;

    /* Состояния */
    --color-success: #27ae60;
    --color-warning: #f39c12;
    --color-error: #e74c3c;
    --color-info: #3498db;

    /* Границы */
    --color-border: #e0e0e0;
    --color-border-dark: #cccccc;
}

/* Использование */
.button {
    background: var(--color-primary);
    color: white;
}

.alert-error {
    background: var(--color-error);
}
```

---

## Готовые палитры для проекта

### Минималистичная
```css
:root {
    --primary: #2563eb;    /* Синий */
    --gray-50: #f9fafb;
    --gray-100: #f3f4f6;
    --gray-500: #6b7280;
    --gray-900: #111827;
}
```

### Тёплая
```css
:root {
    --primary: #ea580c;    /* Оранжевый */
    --secondary: #65a30d;  /* Зелёный */
    --bg: #fffbeb;         /* Кремовый */
}
```

### Профессиональная
```css
:root {
    --primary: #1e40af;    /* Тёмно-синий */
    --accent: #dc2626;     /* Красный акцент */
    --bg: #f8fafc;         /* Светло-серый */
}
```

---

## Тёмная тема

```css
/* Светлая тема (по умолчанию) */
:root {
    --bg: #ffffff;
    --text: #1a1a1a;
    --border: #e5e7eb;
}

/* Тёмная тема */
@media (prefers-color-scheme: dark) {
    :root {
        --bg: #1a1a1a;
        --text: #ffffff;
        --border: #374151;
    }
}

/* Или через класс */
.dark {
    --bg: #1a1a1a;
    --text: #ffffff;
}

/* Использование */
body {
    background: var(--bg);
    color: var(--text);
}
```

---

## Цвета для калькулятора перил

```css
:root {
    /* Основной — синий (доверие, профессионализм) */
    --primary: #2563eb;
    --primary-hover: #1d4ed8;
    --primary-light: #dbeafe;

    /* Акцент — оранжевый (действие, CTA) */
    --accent: #f97316;
    --accent-hover: #ea580c;

    /* Успех — зелёный */
    --success: #22c55e;
    --success-light: #dcfce7;

    /* Ошибка — красный */
    --error: #ef4444;
    --error-light: #fee2e2;

    /* Нейтральные */
    --white: #ffffff;
    --gray-50: #f9fafb;
    --gray-100: #f3f4f6;
    --gray-200: #e5e7eb;
    --gray-400: #9ca3af;
    --gray-600: #4b5563;
    --gray-900: #111827;

    /* Материалы перил */
    --stainless: #a8a9ad;   /* Нержавейка */
    --aluminum: #d1d5db;     /* Алюминий */
    --black-metal: #374151;  /* Чёрный металл */
}
```
