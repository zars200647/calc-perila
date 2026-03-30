# CSS: Основы

## Что такое CSS

**CSS** (Cascading Style Sheets) — язык стилей.

HTML говорит ЧТО на странице.
CSS говорит КАК это выглядит.

```
HTML = Скелет
CSS  = Одежда, макияж, причёска
```

---

## Способы подключения CSS

### 1. Внутри тега (inline) — плохо

```html
<p style="color: red; font-size: 18px;">Красный текст</p>
```

❌ Не используй. Сложно поддерживать.

---

### 2. В блоке `<style>` — для тестов

```html
<head>
  <style>
    p {
      color: red;
      font-size: 18px;
    }
  </style>
</head>
```

⚠️ Подходит для небольших тестов.

---

### 3. Внешний файл — правильно

**styles.css:**
```css
p {
  color: red;
  font-size: 18px;
}
```

**index.html:**
```html
<head>
  <link rel="stylesheet" href="styles.css">
</head>
```

✅ Всегда используй отдельный файл.

---

## Синтаксис CSS

```css
селектор {
  свойство: значение;
  свойство: значение;
}
```

Пример:
```css
h1 {
  color: blue;
  font-size: 32px;
  text-align: center;
}
```

---

## Селекторы

### По тегу

```css
p {
  color: black;
}

h1 {
  color: blue;
}
```

Применится ко ВСЕМ `<p>` и `<h1>` на странице.

---

### По классу (.)

HTML:
```html
<p class="intro">Вводный текст</p>
<p>Обычный текст</p>
```

CSS:
```css
.intro {
  font-size: 20px;
  font-weight: bold;
}
```

Применится только к элементам с `class="intro"`.

---

### По ID (#)

HTML:
```html
<div id="header">Шапка</div>
```

CSS:
```css
#header {
  background: #333;
  color: white;
}
```

> ID должен быть уникальным на странице!

---

### Несколько классов

```html
<button class="btn btn-primary">Кнопка</button>
```

```css
.btn {
  padding: 10px 20px;
  border: none;
  cursor: pointer;
}

.btn-primary {
  background: blue;
  color: white;
}
```

---

### Вложенные элементы

```css
/* Все <a> внутри <nav> */
nav a {
  color: white;
}

/* <p> внутри .article */
.article p {
  line-height: 1.6;
}
```

---

## Основные свойства

### Цвета

```css
/* Названия */
color: red;
color: blue;
color: white;

/* HEX (шестнадцатеричные) */
color: #ff0000;  /* красный */
color: #333333;  /* тёмно-серый */
color: #fff;     /* белый (сокращённо) */

/* RGB */
color: rgb(255, 0, 0);       /* красный */
color: rgba(0, 0, 0, 0.5);   /* чёрный 50% прозрачности */
```

---

### Текст

```css
/* Размер */
font-size: 16px;
font-size: 1.2em;    /* относительно родителя */
font-size: 1.2rem;   /* относительно корня */

/* Шрифт */
font-family: Arial, sans-serif;
font-family: 'Open Sans', sans-serif;

/* Толщина */
font-weight: normal;   /* 400 */
font-weight: bold;     /* 700 */
font-weight: 300;      /* light */

/* Выравнивание */
text-align: left;
text-align: center;
text-align: right;

/* Межстрочный интервал */
line-height: 1.5;

/* Декорации */
text-decoration: none;        /* убрать подчёркивание */
text-decoration: underline;   /* подчеркнуть */
```

---

### Фон

```css
/* Цвет */
background-color: #f5f5f5;
background: #f5f5f5;  /* сокращённо */

/* Картинка */
background-image: url('bg.jpg');
background-size: cover;
background-position: center;
background-repeat: no-repeat;

/* Всё вместе */
background: #f5f5f5 url('bg.jpg') center/cover no-repeat;
```

---

### Размеры

```css
/* Ширина */
width: 300px;
width: 50%;
width: 100%;

/* Высота */
height: 200px;
height: auto;

/* Максимумы/минимумы */
max-width: 1200px;
min-height: 100vh;   /* vh = viewport height */
```

---

### Отступы

```css
/* margin — внешний отступ (от соседей) */
margin: 20px;              /* все стороны */
margin: 10px 20px;         /* верх-низ, лево-право */
margin: 10px 20px 30px 40px;  /* верх, право, низ, лево */
margin-top: 10px;
margin-bottom: 20px;

/* padding — внутренний отступ (от контента) */
padding: 20px;
padding: 10px 20px;
padding-left: 15px;
```

Визуально:
```
┌─────────────────────────────┐
│         margin              │
│  ┌─────────────────────┐    │
│  │      padding        │    │
│  │  ┌─────────────┐    │    │
│  │  │   КОНТЕНТ   │    │    │
│  │  └─────────────┘    │    │
│  │                     │    │
│  └─────────────────────┘    │
│                             │
└─────────────────────────────┘
```

---

### Рамки

```css
border: 1px solid #ccc;

/* По отдельности */
border-width: 1px;
border-style: solid;   /* solid, dashed, dotted */
border-color: #ccc;

/* Скругление углов */
border-radius: 5px;
border-radius: 50%;    /* круг */
```

---

## Box Model (Блочная модель)

Каждый элемент — это коробка:

```
┌───────────────────────────────────────┐
│                margin                 │
│  ┌─────────────────────────────────┐  │
│  │            border               │  │
│  │  ┌───────────────────────────┐  │  │
│  │  │         padding           │  │  │
│  │  │  ┌─────────────────────┐  │  │  │
│  │  │  │      content        │  │  │  │
│  │  │  │   (width × height)  │  │  │  │
│  │  │  └─────────────────────┘  │  │  │
│  │  │                           │  │  │
│  │  └───────────────────────────┘  │  │
│  │                                 │  │
│  └─────────────────────────────────┘  │
│                                       │
└───────────────────────────────────────┘
```

По умолчанию width = только контент.

Чтобы width включал padding и border:
```css
* {
  box-sizing: border-box;
}
```

**Всегда добавляй это в начало CSS!**

---

## Flexbox — современная раскладка

### Включение

```css
.container {
  display: flex;
}
```

### Направление

```css
flex-direction: row;           /* в строку (по умолчанию) */
flex-direction: column;        /* в столбец */
flex-direction: row-reverse;   /* в строку справа налево */
```

### Выравнивание по главной оси

```css
justify-content: flex-start;   /* в начало */
justify-content: flex-end;     /* в конец */
justify-content: center;       /* по центру */
justify-content: space-between; /* равные промежутки */
justify-content: space-around;  /* промежутки вокруг */
```

### Выравнивание по поперечной оси

```css
align-items: flex-start;  /* к верху */
align-items: flex-end;    /* к низу */
align-items: center;      /* по центру */
align-items: stretch;     /* растянуть */
```

### Перенос

```css
flex-wrap: nowrap;   /* всё в одну строку */
flex-wrap: wrap;     /* переносить на новую строку */
```

### Пример: Центрирование

```css
.center-box {
  display: flex;
  justify-content: center;   /* по горизонтали */
  align-items: center;       /* по вертикали */
  height: 100vh;
}
```

### Пример: Меню

```html
<nav class="menu">
  <a href="/">Главная</a>
  <a href="/about">О нас</a>
  <a href="/contact">Контакты</a>
</nav>
```

```css
.menu {
  display: flex;
  gap: 20px;   /* расстояние между элементами */
}
```

---

## Позиционирование

```css
position: static;    /* по умолчанию */
position: relative;  /* относительно себя */
position: absolute;  /* относительно родителя */
position: fixed;     /* относительно экрана */
position: sticky;    /* прилипает при скролле */
```

### Fixed — фиксированная шапка

```css
.header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  background: white;
  z-index: 100;
}
```

---

## Псевдоклассы

```css
/* При наведении мыши */
a:hover {
  color: red;
}

/* При клике */
button:active {
  transform: scale(0.95);
}

/* В фокусе (для форм) */
input:focus {
  border-color: blue;
  outline: none;
}

/* Первый/последний элемент */
li:first-child { ... }
li:last-child { ... }
```

---

## Переходы (transitions)

```css
.button {
  background: blue;
  transition: background 0.3s ease;
}

.button:hover {
  background: darkblue;
}
```

Параметры:
```css
transition: свойство время функция;
transition: all 0.3s ease;
transition: background 0.2s, transform 0.3s;
```

---

## Полный пример

```css
/* Сброс и базовые настройки */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: Arial, sans-serif;
  font-size: 16px;
  line-height: 1.5;
  color: #333;
  background: #f5f5f5;
}

/* Шапка */
.header {
  background: #2c3e50;
  color: white;
  padding: 20px;
}

.header h1 {
  font-size: 24px;
}

/* Навигация */
.nav {
  display: flex;
  gap: 20px;
  margin-top: 10px;
}

.nav a {
  color: white;
  text-decoration: none;
}

.nav a:hover {
  text-decoration: underline;
}

/* Основной контент */
.main {
  max-width: 1200px;
  margin: 0 auto;
  padding: 40px 20px;
}

/* Кнопка */
.btn {
  display: inline-block;
  padding: 12px 24px;
  background: #3498db;
  color: white;
  border: none;
  border-radius: 5px;
  cursor: pointer;
  transition: background 0.3s;
}

.btn:hover {
  background: #2980b9;
}

/* Форма */
.form-group {
  margin-bottom: 20px;
}

.form-group label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

.form-group input {
  width: 100%;
  padding: 10px;
  border: 1px solid #ddd;
  border-radius: 5px;
}

.form-group input:focus {
  border-color: #3498db;
  outline: none;
}
```

---

## Чеклист: Что должен знать

- [ ] Способы подключения CSS (внешний файл!)
- [ ] Селекторы (тег, класс, id)
- [ ] Цвета (названия, HEX, RGB)
- [ ] Текстовые свойства
- [ ] Box Model (margin, padding, border)
- [ ] `box-sizing: border-box`
- [ ] Flexbox (display: flex, justify-content, align-items)
- [ ] Псевдоклассы (:hover, :focus)
- [ ] Переходы (transition)

---

**Следующий урок →** [03-js-basics.md](03-js-basics.md)
