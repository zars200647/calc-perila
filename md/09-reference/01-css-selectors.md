# CSS селекторы — справочник

## Базовые селекторы

| Селектор | Описание | Пример |
|----------|----------|--------|
| `*` | Все элементы | `* { margin: 0; }` |
| `element` | По тегу | `p { color: red; }` |
| `.class` | По классу | `.btn { padding: 10px; }` |
| `#id` | По ID | `#header { height: 60px; }` |

```css
/* Все элементы */
* {
    box-sizing: border-box;
}

/* По тегу */
h1 {
    font-size: 2rem;
}

/* По классу */
.button {
    background: blue;
}

/* По ID */
#calculator {
    max-width: 600px;
}
```

---

## Комбинаторы

| Селектор | Описание | Пример |
|----------|----------|--------|
| `A B` | Потомок (любой уровень) | `nav a` |
| `A > B` | Прямой потомок | `ul > li` |
| `A + B` | Соседний (сразу после) | `h1 + p` |
| `A ~ B` | Все соседи после | `h1 ~ p` |

```css
/* Все ссылки внутри nav (на любом уровне) */
nav a {
    color: white;
}

/* Только прямые li внутри ul */
ul > li {
    list-style: none;
}

/* Параграф сразу после h1 */
h1 + p {
    font-size: 1.2em;
}

/* Все параграфы после h1 на том же уровне */
h1 ~ p {
    margin-left: 20px;
}
```

---

## Селекторы атрибутов

| Селектор | Описание |
|----------|----------|
| `[attr]` | Есть атрибут |
| `[attr="value"]` | Точное значение |
| `[attr^="value"]` | Начинается с |
| `[attr$="value"]` | Заканчивается на |
| `[attr*="value"]` | Содержит |
| `[attr~="value"]` | Слово в списке |
| `[attr\|="value"]` | Значение или значение- |

```css
/* Все элементы с атрибутом disabled */
[disabled] {
    opacity: 0.5;
}

/* Input с type="text" */
input[type="text"] {
    border: 1px solid #ccc;
}

/* Ссылки начинающиеся с https */
a[href^="https"] {
    color: green;
}

/* Ссылки на PDF */
a[href$=".pdf"] {
    background: url(pdf-icon.png) no-repeat right;
}

/* Ссылки содержащие "example" */
a[href*="example"] {
    color: red;
}
```

---

## Псевдоклассы состояния

| Селектор | Описание |
|----------|----------|
| `:hover` | При наведении |
| `:active` | При клике |
| `:focus` | В фокусе |
| `:focus-visible` | Фокус от клавиатуры |
| `:visited` | Посещённая ссылка |
| `:disabled` | Неактивный элемент |
| `:enabled` | Активный элемент |
| `:checked` | Выбранный checkbox/radio |
| `:required` | Обязательное поле |
| `:optional` | Необязательное поле |
| `:valid` | Валидное поле |
| `:invalid` | Невалидное поле |
| `:placeholder-shown` | Показан placeholder |
| `:read-only` | Только для чтения |
| `:target` | Целевой элемент (#anchor) |

```css
/* Ховер на кнопке */
.btn:hover {
    background: darkblue;
}

/* Активное состояние */
.btn:active {
    transform: scale(0.98);
}

/* Фокус на input */
input:focus {
    outline: 2px solid blue;
    border-color: blue;
}

/* Валидное/невалидное поле */
input:valid {
    border-color: green;
}

input:invalid {
    border-color: red;
}

/* Выбранный checkbox */
input[type="checkbox"]:checked + label {
    font-weight: bold;
}

/* Disabled элемент */
button:disabled {
    background: #ccc;
    cursor: not-allowed;
}
```

---

## Структурные псевдоклассы

| Селектор | Описание |
|----------|----------|
| `:first-child` | Первый ребёнок |
| `:last-child` | Последний ребёнок |
| `:nth-child(n)` | N-ый ребёнок |
| `:nth-last-child(n)` | N-ый с конца |
| `:only-child` | Единственный ребёнок |
| `:first-of-type` | Первый данного типа |
| `:last-of-type` | Последний данного типа |
| `:nth-of-type(n)` | N-ый данного типа |
| `:only-of-type` | Единственный данного типа |
| `:empty` | Пустой элемент |
| `:root` | Корневой элемент (html) |

### Формулы nth-child

| Значение | Описание |
|----------|----------|
| `odd` | Нечётные (1, 3, 5...) |
| `even` | Чётные (2, 4, 6...) |
| `3` | Только третий |
| `3n` | Каждый третий (3, 6, 9...) |
| `3n+1` | 1, 4, 7, 10... |
| `n+5` | Начиная с 5-го |
| `-n+3` | Первые 3 |

```css
/* Первый и последний элемент */
li:first-child {
    border-top: none;
}

li:last-child {
    border-bottom: none;
}

/* Чётные строки таблицы */
tr:nth-child(even) {
    background: #f5f5f5;
}

/* Каждый третий элемент */
.item:nth-child(3n) {
    margin-right: 0;
}

/* Первые 3 элемента */
li:nth-child(-n+3) {
    font-weight: bold;
}

/* Пустые элементы */
.message:empty {
    display: none;
}

/* CSS переменные в :root */
:root {
    --primary-color: #3498db;
}
```

---

## Псевдоэлементы

| Селектор | Описание |
|----------|----------|
| `::before` | Перед содержимым |
| `::after` | После содержимого |
| `::first-letter` | Первая буква |
| `::first-line` | Первая строка |
| `::selection` | Выделенный текст |
| `::placeholder` | Placeholder в input |
| `::marker` | Маркер списка |

```css
/* Иконка перед ссылкой */
a.external::after {
    content: " ↗";
}

/* Обязательное поле */
.required::after {
    content: " *";
    color: red;
}

/* Буквица */
p::first-letter {
    font-size: 2em;
    float: left;
    margin-right: 5px;
}

/* Стиль выделения */
::selection {
    background: yellow;
    color: black;
}

/* Placeholder */
input::placeholder {
    color: #999;
    font-style: italic;
}

/* Очистка float */
.clearfix::after {
    content: "";
    display: table;
    clear: both;
}
```

---

## Логические псевдоклассы

| Селектор | Описание |
|----------|----------|
| `:not(selector)` | Отрицание |
| `:is(selector)` | Любой из списка |
| `:where(selector)` | Как :is, но специфичность 0 |
| `:has(selector)` | Содержит (родительский селектор!) |

```css
/* Все input кроме submit */
input:not([type="submit"]) {
    border: 1px solid #ccc;
}

/* Любой заголовок */
:is(h1, h2, h3, h4) {
    font-family: Georgia, serif;
}

/* Карточка содержащая изображение */
.card:has(img) {
    padding-top: 0;
}

/* Форма с невалидным полем */
form:has(:invalid) button[type="submit"] {
    opacity: 0.5;
    pointer-events: none;
}
```

---

## Специфичность (приоритет)

От низкого к высокому:

| Уровень | Селектор | Вес |
|---------|----------|-----|
| 0 | `*`, комбинаторы | 0-0-0 |
| 1 | Тег, псевдоэлемент | 0-0-1 |
| 2 | Класс, атрибут, псевдокласс | 0-1-0 |
| 3 | ID | 1-0-0 |
| ∞ | inline style | — |
| ∞+ | !important | — |

```css
/* 0-0-1 */
p { color: black; }

/* 0-1-0 */
.text { color: blue; }

/* 0-1-1 */
p.text { color: green; }

/* 0-2-0 */
.card .text { color: red; }

/* 1-0-0 */
#main { color: purple; }

/* 1-1-0 */
#main .text { color: orange; }
```

### Правила

1. Более специфичный селектор побеждает
2. При равной специфичности — последний в коде
3. `!important` перебивает всё (избегай!)
4. inline-стили перебивают CSS-файл

---

## Примеры для калькулятора

```css
/* Форма калькулятора */
.calc-form {
    max-width: 500px;
}

/* Все input и select в форме */
.calc-form input,
.calc-form select {
    width: 100%;
    padding: 10px;
}

/* Input в фокусе */
.calc-form input:focus {
    border-color: var(--primary-color);
    box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
}

/* Невалидный input при потере фокуса */
.calc-form input:invalid:not(:focus):not(:placeholder-shown) {
    border-color: red;
}

/* Результат */
.calc-result {
    background: #f8f9fa;
    padding: 20px;
}

/* Строки результата */
.calc-result .row:nth-child(odd) {
    background: white;
}

/* Итоговая сумма */
.calc-result .total {
    font-weight: bold;
    font-size: 1.5em;
}

/* Скрытые элементы */
.hidden,
[hidden] {
    display: none !important;
}
```
