# CSS Flexbox — шпаргалка

## Что такое Flexbox

**Flexbox** — модуль CSS для создания гибких одномерных макетов (в строку или колонку).

```css
.container {
    display: flex;
}
```

---

## Термины

```
┌─────────────────────────────────────────┐
│ flex-container                          │
│  ┌──────┐  ┌──────┐  ┌──────┐          │
│  │ item │  │ item │  │ item │          │
│  └──────┘  └──────┘  └──────┘          │
│  ←─────── main axis ───────→           │
│                                         │
│  ↑                                      │
│  │ cross axis                           │
│  ↓                                      │
└─────────────────────────────────────────┘
```

- **Flex-контейнер** — родитель с `display: flex`
- **Flex-элементы** — прямые дети контейнера
- **Main axis** — основная ось (по умолчанию горизонталь)
- **Cross axis** — поперечная ось (перпендикулярна main)

---

## Свойства контейнера

### flex-direction

Направление основной оси.

| Значение | Описание |
|----------|----------|
| `row` | Слева направо (по умолчанию) |
| `row-reverse` | Справа налево |
| `column` | Сверху вниз |
| `column-reverse` | Снизу вверх |

```css
.container {
    display: flex;
    flex-direction: row;
}
```

```
row:            row-reverse:    column:         column-reverse:
┌─┬─┬─┐         ┌─┬─┬─┐         ┌─┐             ┌─┐
│1│2│3│         │3│2│1│         │1│             │3│
└─┴─┴─┘         └─┴─┴─┘         ├─┤             ├─┤
                                │2│             │2│
                                ├─┤             ├─┤
                                │3│             │1│
                                └─┘             └─┘
```

### flex-wrap

Перенос элементов.

| Значение | Описание |
|----------|----------|
| `nowrap` | Без переноса (по умолчанию) |
| `wrap` | Перенос на новую строку |
| `wrap-reverse` | Перенос вверх |

```css
.container {
    display: flex;
    flex-wrap: wrap;
}
```

### flex-flow

Сокращение для `flex-direction` + `flex-wrap`.

```css
.container {
    flex-flow: row wrap;
}
```

### justify-content

Выравнивание по **основной оси** (горизонтально при row).

| Значение | Описание |
|----------|----------|
| `flex-start` | В начале |
| `flex-end` | В конце |
| `center` | По центру |
| `space-between` | Крайние по краям, остальные равномерно |
| `space-around` | Равные отступы вокруг каждого |
| `space-evenly` | Абсолютно равные промежутки |

```css
.container {
    display: flex;
    justify-content: space-between;
}
```

```
flex-start:      flex-end:        center:
┌──────────────┐ ┌──────────────┐ ┌──────────────┐
│■ ■ ■         │ │         ■ ■ ■│ │    ■ ■ ■    │
└──────────────┘ └──────────────┘ └──────────────┘

space-between:   space-around:    space-evenly:
┌──────────────┐ ┌──────────────┐ ┌──────────────┐
│■      ■      ■│ │  ■    ■    ■ │ │   ■   ■   ■  │
└──────────────┘ └──────────────┘ └──────────────┘
```

### align-items

Выравнивание по **поперечной оси** (вертикально при row).

| Значение | Описание |
|----------|----------|
| `stretch` | Растянуть (по умолчанию) |
| `flex-start` | В начале |
| `flex-end` | В конце |
| `center` | По центру |
| `baseline` | По базовой линии текста |

```css
.container {
    display: flex;
    align-items: center;
    height: 200px;
}
```

```
stretch:         flex-start:      flex-end:        center:
┌──────────────┐ ┌──────────────┐ ┌──────────────┐ ┌──────────────┐
│■■■■■■■■■■■■■■│ │■  ■  ■       │ │              │ │              │
│■■■■■■■■■■■■■■│ │              │ │              │ │■  ■  ■       │
│■■■■■■■■■■■■■■│ │              │ │■  ■  ■       │ │              │
└──────────────┘ └──────────────┘ └──────────────┘ └──────────────┘
```

### align-content

Выравнивание **строк** при `flex-wrap: wrap`.

| Значение | Описание |
|----------|----------|
| `stretch` | Растянуть строки |
| `flex-start` | Строки в начале |
| `flex-end` | Строки в конце |
| `center` | Строки по центру |
| `space-between` | Строки по краям |
| `space-around` | Равные отступы |

```css
.container {
    display: flex;
    flex-wrap: wrap;
    align-content: space-between;
    height: 300px;
}
```

### gap

Отступы между элементами.

```css
.container {
    display: flex;
    gap: 20px;           /* Одинаковый */
    gap: 20px 10px;      /* row-gap column-gap */
    row-gap: 20px;       /* Между строками */
    column-gap: 10px;    /* Между колонками */
}
```

---

## Свойства элементов

### flex-grow

Как элемент растягивается относительно других.

```css
.item {
    flex-grow: 1;  /* Занять доступное пространство */
}

.item-double {
    flex-grow: 2;  /* В 2 раза больше пространства */
}
```

```
flex-grow: 0      flex-grow: 1      flex-grow разный
┌──────────────┐  ┌──────────────┐  ┌──────────────┐
│■ ■ ■         │  │■■■■ ■■■■ ■■■■│  │■■  ■■■■  ■■ │
└──────────────┘  └──────────────┘  └──────────────┘
                                    (1)  (2)   (1)
```

### flex-shrink

Как элемент сжимается при нехватке места.

```css
.item {
    flex-shrink: 1;  /* Сжимается (по умолчанию) */
}

.item-fixed {
    flex-shrink: 0;  /* Не сжимается */
}
```

### flex-basis

Базовый размер элемента до растяжения/сжатия.

```css
.item {
    flex-basis: 200px;  /* Базовая ширина */
    flex-basis: 30%;    /* Процент от контейнера */
    flex-basis: auto;   /* По содержимому */
}
```

### flex (сокращение)

```css
.item {
    flex: grow shrink basis;
    flex: 1;           /* flex: 1 1 0% */
    flex: auto;        /* flex: 1 1 auto */
    flex: none;        /* flex: 0 0 auto */
    flex: 1 0 200px;   /* grow=1, shrink=0, basis=200px */
}
```

### align-self

Выравнивание конкретного элемента по поперечной оси.

```css
.item {
    align-self: center;     /* По центру */
    align-self: flex-start; /* В начале */
    align-self: flex-end;   /* В конце */
    align-self: stretch;    /* Растянуть */
}
```

### order

Порядок отображения (не меняет HTML).

```css
.item-first {
    order: -1;  /* В начало */
}

.item-last {
    order: 99;  /* В конец */
}
```

---

## Центрирование

### Центр по горизонтали и вертикали

```css
.container {
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}
```

### Один элемент по центру, другой справа

```css
.container {
    display: flex;
    justify-content: center;
}

.right-item {
    margin-left: auto;  /* Прижать к правому краю */
}
```

---

## Типичные паттерны

### Навигация

```css
.nav {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.nav-links {
    display: flex;
    gap: 20px;
}
```

```html
<nav class="nav">
    <a href="/" class="logo">Logo</a>
    <div class="nav-links">
        <a href="#">Главная</a>
        <a href="#">О нас</a>
        <a href="#">Контакты</a>
    </div>
</nav>
```

### Карточки в ряд

```css
.cards {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
}

.card {
    flex: 1 1 300px;  /* Минимум 300px, растягиваются равномерно */
    max-width: 400px;
}
```

### Футер внизу страницы

```css
body {
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

main {
    flex: 1;  /* Занимает всё свободное место */
}

footer {
    /* Всегда внизу */
}
```

### Форма калькулятора

```css
.calc-form {
    display: flex;
    flex-direction: column;
    gap: 15px;
}

.form-row {
    display: flex;
    gap: 10px;
}

.form-row label {
    flex: 0 0 120px;  /* Фиксированная ширина */
}

.form-row input {
    flex: 1;  /* Занимает остаток */
}
```

### Две колонки

```css
.layout {
    display: flex;
    gap: 30px;
}

.sidebar {
    flex: 0 0 250px;  /* Фиксированная ширина */
}

.content {
    flex: 1;  /* Остальное пространство */
}
```

---

## Адаптивность

```css
.container {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
}

.item {
    flex: 1 1 300px;
}

/* Мобильные */
@media (max-width: 768px) {
    .container {
        flex-direction: column;
    }

    .item {
        flex: 1 1 100%;
    }
}
```

---

## Отладка Flexbox

В Chrome DevTools:
1. Выбери flex-контейнер в Elements
2. Появится бейдж "flex"
3. Клик на бейдж → визуализация осей и выравнивания

---

## Полезные ссылки

- [Flexbox Froggy](https://flexboxfroggy.com/) — игра для изучения
- [CSS-Tricks Flexbox Guide](https://css-tricks.com/snippets/css/a-guide-to-flexbox/)
- [MDN Flexbox](https://developer.mozilla.org/ru/docs/Web/CSS/CSS_Flexible_Box_Layout)
