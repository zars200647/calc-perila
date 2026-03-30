# CSS единицы измерения

## Абсолютные единицы

| Единица | Описание | Использование |
|---------|----------|---------------|
| `px` | Пиксели | Точные размеры, границы |
| `cm`, `mm` | Сантиметры, миллиметры | Только для печати |
| `in` | Дюймы | Только для печати |
| `pt` | Пункты (1/72 дюйма) | Для печати |

```css
border: 1px solid black;
width: 300px;
```

**Когда px:** границы, тени, мелкие детали, фиксированные размеры.

---

## Относительные единицы

### em и rem

| Единица | От чего зависит |
|---------|-----------------|
| `em` | От font-size родителя |
| `rem` | От font-size корневого элемента (html) |

```css
html {
    font-size: 16px;  /* Базовый размер */
}

h1 {
    font-size: 2rem;    /* 32px (16 × 2) */
    margin-bottom: 1em; /* 32px (от своего font-size) */
}

.card {
    font-size: 1.125rem; /* 18px */
    padding: 1em;        /* 18px */
}
```

**Когда rem:** размеры шрифтов, отступы, ширины — всё масштабируется.
**Когда em:** отступы относительно текущего шрифта.

### Расчёт rem

```
желаемый px / базовый px = rem
32px / 16px = 2rem
18px / 16px = 1.125rem
14px / 16px = 0.875rem
```

### Проценты (%)

| Контекст | От чего % |
|----------|-----------|
| width | От ширины родителя |
| height | От высоты родителя |
| padding | От **ширины** родителя (даже vertical!) |
| margin | От **ширины** родителя |
| font-size | От font-size родителя |

```css
.container {
    width: 80%;           /* 80% от родителя */
    max-width: 1200px;    /* Но не больше 1200px */
    margin: 0 auto;       /* Центрирование */
}

.half {
    width: 50%;
}
```

### Viewport единицы

| Единица | Описание |
|---------|----------|
| `vw` | 1% ширины viewport |
| `vh` | 1% высоты viewport |
| `vmin` | Меньшее из vw/vh |
| `vmax` | Большее из vw/vh |
| `dvh` | Динамическая высота (с учётом адресной строки) |
| `svh` | Маленькая высота viewport |
| `lvh` | Большая высота viewport |

```css
/* Полноэкранная секция */
.hero {
    height: 100vh;
    width: 100vw;
}

/* Адаптивный текст */
h1 {
    font-size: clamp(2rem, 5vw, 4rem);
}

/* Мобильные с учётом адресной строки */
.mobile-full {
    height: 100dvh;
}
```

---

## Функции

### calc()

Вычисления с разными единицами.

```css
.sidebar {
    width: 300px;
}

.content {
    width: calc(100% - 300px - 20px);  /* Минус сайдбар и gap */
}

.centered {
    width: calc(100vw - 2rem);  /* Вся ширина минус отступы */
    margin: 0 auto;
}

/* Комбинации */
font-size: calc(1rem + 0.5vw);
padding: calc(1em * 2);
```

### min(), max(), clamp()

```css
/* min() — меньшее значение */
width: min(100%, 600px);  /* Не больше 600px */

/* max() — большее значение */
width: max(50%, 300px);   /* Не меньше 300px */

/* clamp(min, preferred, max) */
font-size: clamp(1rem, 2.5vw, 2rem);  /* От 1rem до 2rem */
width: clamp(300px, 50%, 600px);
```

---

## Типичные паттерны

### Адаптивная типографика

```css
html {
    font-size: 16px;
}

h1 {
    font-size: clamp(1.75rem, 4vw, 3rem);
}

h2 {
    font-size: clamp(1.5rem, 3vw, 2.25rem);
}

p {
    font-size: clamp(1rem, 1.5vw, 1.125rem);
}
```

### Контейнер с максимальной шириной

```css
.container {
    width: min(90%, 1200px);
    margin: 0 auto;
    padding: 0 1rem;
}
```

### Адаптивные отступы

```css
section {
    padding: clamp(2rem, 5vw, 5rem) clamp(1rem, 3vw, 3rem);
}
```

### Сетка карточек

```css
.cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(min(100%, 300px), 1fr));
    gap: clamp(1rem, 3vw, 2rem);
}
```

---

## Когда что использовать

| Свойство | Рекомендация |
|----------|--------------|
| font-size | `rem` или `clamp()` |
| line-height | Без единиц (1.5) или `em` |
| padding, margin | `rem` или `em` |
| width | `%`, `vw`, или `clamp()` |
| max-width | `px` или `rem` |
| border | `px` |
| border-radius | `px` или `%` |
| box-shadow | `px` или `em` |
| media queries | `em` (надёжнее при zoom) |

---

## Сравнительная таблица

```css
/* Базовый размер: html { font-size: 16px; } */
/* Viewport: 1920×1080 */

1rem    = 16px
1em     = зависит от родителя
1vw     = 19.2px (1920 / 100)
1vh     = 10.8px (1080 / 100)
100%    = зависит от контекста

/* Примеры */
2rem    = 32px
1.5em   = 24px (если родитель 16px)
50vw    = 960px
100vh   = 1080px
50%     = половина родителя
```

---

## Система отступов (пример)

```css
:root {
    --space-xs: 0.25rem;   /* 4px */
    --space-sm: 0.5rem;    /* 8px */
    --space-md: 1rem;      /* 16px */
    --space-lg: 1.5rem;    /* 24px */
    --space-xl: 2rem;      /* 32px */
    --space-2xl: 3rem;     /* 48px */
    --space-3xl: 4rem;     /* 64px */
}

.card {
    padding: var(--space-lg);
    margin-bottom: var(--space-xl);
}
```

---

## Типичные ошибки

### ❌ Высота в %
```css
/* Не работает без высоты родителя */
.child {
    height: 50%;
}
```

### ✅ Решение
```css
.parent {
    height: 100vh; /* или конкретное значение */
}
.child {
    height: 50%;
}

/* Или используй vh */
.child {
    height: 50vh;
}
```

### ❌ vw для ширины контента
```css
/* Появится горизонтальный скролл из-за скроллбара */
.full-width {
    width: 100vw;
}
```

### ✅ Решение
```css
.full-width {
    width: 100%;
}
```

---

## Полезные ссылки

- [px to rem converter](https://nekocalc.com/px-to-rem-converter)
- [Type Scale](https://type-scale.com/) — калькулятор типографики
- [Fluid Typography](https://www.fluid-type-scale.com/)
