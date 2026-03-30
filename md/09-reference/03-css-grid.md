# CSS Grid — шпаргалка

## Что такое Grid

**CSS Grid** — модуль для создания двумерных сеток (строки И колонки одновременно).

```css
.container {
    display: grid;
}
```

---

## Grid vs Flexbox

| Grid | Flexbox |
|------|---------|
| 2D (строки и колонки) | 1D (строка ИЛИ колонка) |
| Для макетов страницы | Для компонентов |
| Контейнер управляет | Элементы управляют |

**Используй Grid для:** макет страницы, галерея, таблицы.
**Используй Flexbox для:** навигация, карточки, выравнивание.

---

## Термины

```
┌─────────┬─────────┬─────────┐
│  cell   │  cell   │  cell   │ ← row (track)
├─────────┼─────────┼─────────┤
│  cell   │  cell   │  cell   │
├─────────┼─────────┼─────────┤
│  cell   │  cell   │  cell   │
└─────────┴─────────┴─────────┘
    ↑         ↑         ↑
  column   column   column
  (track)  (track)  (track)

Grid lines: 1    2    3    4 (вертикальные)
            1
            2
            3
            4 (горизонтальные)
```

- **Grid-контейнер** — родитель с `display: grid`
- **Grid-элементы** — прямые дети
- **Track** — строка или колонка
- **Cell** — одна ячейка
- **Area** — группа ячеек
- **Line** — линия между ячейками (нумерация с 1)
- **Gap** — отступ между ячейками

---

## Свойства контейнера

### grid-template-columns / grid-template-rows

Определяет колонки и строки.

```css
.container {
    display: grid;
    grid-template-columns: 200px 200px 200px;      /* 3 колонки по 200px */
    grid-template-columns: 1fr 1fr 1fr;            /* 3 равные колонки */
    grid-template-columns: 1fr 2fr 1fr;            /* Средняя в 2 раза шире */
    grid-template-columns: 200px 1fr 200px;        /* Боковые фикс, центр flex */
    grid-template-columns: repeat(3, 1fr);         /* 3 колонки по 1fr */
    grid-template-columns: repeat(3, 200px);       /* 3 колонки по 200px */

    grid-template-rows: 100px 200px;               /* 2 строки */
    grid-template-rows: auto 1fr auto;             /* Шапка, контент, футер */
}
```

### Единица fr (fraction)

`fr` — доля свободного пространства.

```css
.container {
    grid-template-columns: 1fr 2fr 1fr;
    /* 1fr = 25%, 2fr = 50%, 1fr = 25% */
}
```

### repeat()

```css
grid-template-columns: repeat(4, 1fr);         /* 4 равных колонки */
grid-template-columns: repeat(3, 1fr 2fr);     /* 1fr 2fr 1fr 2fr 1fr 2fr */
grid-template-columns: repeat(auto-fill, 200px); /* Сколько влезет по 200px */
grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); /* Адаптивно */
```

### minmax()

Минимальный и максимальный размер.

```css
grid-template-columns: minmax(200px, 1fr) 2fr minmax(200px, 1fr);
grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
```

### gap

```css
.container {
    gap: 20px;              /* Одинаковый */
    gap: 20px 10px;         /* row-gap column-gap */
    row-gap: 20px;
    column-gap: 10px;
}
```

### grid-template-areas

Именованные области (очень наглядно!).

```css
.container {
    display: grid;
    grid-template-columns: 200px 1fr 200px;
    grid-template-rows: auto 1fr auto;
    grid-template-areas:
        "header header header"
        "sidebar content aside"
        "footer footer footer";
    gap: 20px;
}

.header  { grid-area: header; }
.sidebar { grid-area: sidebar; }
.content { grid-area: content; }
.aside   { grid-area: aside; }
.footer  { grid-area: footer; }
```

```
┌────────────────────────────────┐
│           header               │
├────────┬──────────────┬────────┤
│sidebar │   content    │ aside  │
├────────┴──────────────┴────────┤
│           footer               │
└────────────────────────────────┘
```

### justify-items / align-items

Выравнивание элементов внутри ячеек.

```css
.container {
    justify-items: start | end | center | stretch;  /* По горизонтали */
    align-items: start | end | center | stretch;    /* По вертикали */
    place-items: center center;  /* Сокращение: align justify */
}
```

### justify-content / align-content

Выравнивание всей сетки внутри контейнера.

```css
.container {
    justify-content: start | end | center | space-between | space-around;
    align-content: start | end | center | space-between | space-around;
    place-content: center center;
}
```

---

## Свойства элементов

### grid-column / grid-row

Позиционирование по линиям.

```css
.item {
    grid-column: 1 / 3;      /* От линии 1 до линии 3 (2 колонки) */
    grid-column: 1 / -1;     /* От начала до конца */
    grid-column: span 2;     /* Занять 2 колонки */
    grid-column: 2;          /* Начать с линии 2 */

    grid-row: 1 / 3;         /* От строки 1 до строки 3 */
    grid-row: span 2;        /* Занять 2 строки */
}
```

### grid-area

Сокращение или имя области.

```css
.item {
    grid-area: row-start / col-start / row-end / col-end;
    grid-area: 1 / 1 / 3 / 3;  /* 2×2 в левом верхнем углу */
    grid-area: header;         /* Если используешь grid-template-areas */
}
```

### justify-self / align-self

Выравнивание конкретного элемента.

```css
.item {
    justify-self: start | end | center | stretch;
    align-self: start | end | center | stretch;
    place-self: center center;
}
```

---

## Типичные паттерны

### Макет страницы

```css
body {
    display: grid;
    grid-template-columns: 250px 1fr;
    grid-template-rows: 60px 1fr 50px;
    grid-template-areas:
        "header header"
        "sidebar main"
        "footer footer";
    min-height: 100vh;
}

header  { grid-area: header; }
aside   { grid-area: sidebar; }
main    { grid-area: main; }
footer  { grid-area: footer; }
```

### Адаптивные карточки

```css
.cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 20px;
}
```

Карточки автоматически занимают доступное место, минимум 280px.

### Галерея изображений

```css
.gallery {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 10px;
}

/* Большое изображение занимает 2×2 */
.gallery .featured {
    grid-column: span 2;
    grid-row: span 2;
}
```

### Форма в две колонки

```css
.form {
    display: grid;
    grid-template-columns: 150px 1fr;
    gap: 15px 10px;
    align-items: center;
}

.form label {
    text-align: right;
}

/* Кнопка на всю ширину */
.form button {
    grid-column: 1 / -1;
}
```

### Центрирование

```css
.container {
    display: grid;
    place-items: center;
    height: 100vh;
}
```

### Holy Grail Layout (классика)

```css
.page {
    display: grid;
    grid-template:
        "header header header" auto
        "nav content aside" 1fr
        "footer footer footer" auto
        / 200px 1fr 200px;
    min-height: 100vh;
}
```

---

## Адаптивность

```css
.layout {
    display: grid;
    grid-template-columns: 250px 1fr 250px;
    grid-template-areas:
        "header header header"
        "sidebar content aside"
        "footer footer footer";
}

@media (max-width: 1024px) {
    .layout {
        grid-template-columns: 200px 1fr;
        grid-template-areas:
            "header header"
            "sidebar content"
            "footer footer";
    }

    .aside {
        display: none;
    }
}

@media (max-width: 768px) {
    .layout {
        grid-template-columns: 1fr;
        grid-template-areas:
            "header"
            "content"
            "sidebar"
            "footer";
    }
}
```

---

## Полезные трюки

### Перекрытие элементов

```css
.container {
    display: grid;
}

.background {
    grid-area: 1 / 1;
}

.content {
    grid-area: 1 / 1;
    z-index: 1;
}
```

### Автоматические строки

```css
.container {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    grid-auto-rows: minmax(100px, auto);  /* Новые строки минимум 100px */
}
```

### Плотная упаковка

```css
.container {
    display: grid;
    grid-auto-flow: dense;  /* Заполнять пустоты */
}
```

---

## Отладка Grid

В Chrome DevTools:
1. Выбери grid-контейнер в Elements
2. Нажми на бейдж "grid"
3. Увидишь линии, номера, области

---

## Полезные ссылки

- [Grid Garden](https://cssgridgarden.com/) — игра для изучения
- [CSS-Tricks Grid Guide](https://css-tricks.com/snippets/css/complete-guide-grid/)
- [Grid by Example](https://gridbyexample.com/)
- [MDN CSS Grid](https://developer.mozilla.org/ru/docs/Web/CSS/CSS_Grid_Layout)
