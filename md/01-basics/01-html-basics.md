# HTML: Основы

## Что такое HTML

**HTML** (HyperText Markup Language) — язык разметки веб-страниц.

Он описывает **структуру** страницы: что есть заголовок, что параграф, где картинка, где ссылка.

> HTML — это скелет страницы. CSS — одежда. JavaScript — движения.

---

## Первая страница

Создай файл `index.html` и напиши:

```html
<!DOCTYPE html>
<html>
  <head>
    <title>Моя первая страница</title>
  </head>
  <body>
    <h1>Привет, мир!</h1>
    <p>Это моя первая веб-страница.</p>
  </body>
</html>
```

**Как открыть:**
1. Сохрани файл
2. Открой его в браузере (двойной клик или `Ctrl+O` в Chrome)

---

## Структура HTML-документа

```html
<!DOCTYPE html>           <!-- Указывает что это HTML5 -->
<html>                    <!-- Корневой элемент -->
  <head>                  <!-- Голова: мета-информация -->
    <title>Заголовок</title>
  </head>
  <body>                  <!-- Тело: видимый контент -->
    <!-- Здесь содержимое страницы -->
  </body>
</html>
```

---

## Теги

**Тег** — это инструкция в угловых скобках.

Большинство тегов парные:
```html
<тег>содержимое</тег>
│    │          │
│    │          └─ Закрывающий тег (с /)
│    └─ Контент внутри
└─ Открывающий тег
```

Примеры:
```html
<h1>Заголовок</h1>
<p>Параграф текста</p>
<div>Блок-контейнер</div>
```

Одиночные теги (без закрывающего):
```html
<br>      <!-- Перенос строки -->
<hr>      <!-- Горизонтальная линия -->
<img>     <!-- Картинка -->
<input>   <!-- Поле ввода -->
```

---

## Основные теги

### Заголовки

```html
<h1>Заголовок 1 уровня (самый большой)</h1>
<h2>Заголовок 2 уровня</h2>
<h3>Заголовок 3 уровня</h3>
<h4>Заголовок 4 уровня</h4>
<h5>Заголовок 5 уровня</h5>
<h6>Заголовок 6 уровня (самый маленький)</h6>
```

> Используй `<h1>` один раз на страницу — это главный заголовок.

---

### Текст

```html
<p>Это параграф. Текст внутри.</p>

<p>Первый параграф.</p>
<p>Второй параграф. Между ними отступ.</p>

<p>Текст с <br> переносом строки.</p>

<p>
  <strong>Жирный текст</strong> и
  <em>курсивный текст</em>.
</p>
```

---

### Ссылки

```html
<a href="https://google.com">Ссылка на Google</a>

<a href="page2.html">Ссылка на другую страницу</a>

<a href="https://example.com" target="_blank">Открыть в новой вкладке</a>
```

Атрибуты:
- `href` — куда ведёт ссылка
- `target="_blank"` — открыть в новой вкладке

---

### Изображения

```html
<img src="photo.jpg" alt="Описание фото">

<img src="images/logo.png" alt="Логотип компании">

<img src="https://example.com/image.jpg" alt="Картинка из интернета">
```

Атрибуты:
- `src` — путь к картинке
- `alt` — текст если картинка не загрузится

---

### Списки

**Маркированный список:**
```html
<ul>
  <li>Первый пункт</li>
  <li>Второй пункт</li>
  <li>Третий пункт</li>
</ul>
```

**Нумерованный список:**
```html
<ol>
  <li>Шаг первый</li>
  <li>Шаг второй</li>
  <li>Шаг третий</li>
</ol>
```

---

### Контейнеры

```html
<div>
  Это блочный контейнер.
  Занимает всю ширину.
</div>

<span>Это строчный контейнер</span>
<span>Идёт в одну строку с другими</span>
```

`<div>` — универсальный блок для группировки.
`<span>` — для выделения части текста.

---

## Атрибуты

Атрибуты добавляют информацию к тегам:

```html
<тег атрибут="значение">содержимое</тег>
```

Важные атрибуты:
```html
<!-- id — уникальный идентификатор -->
<div id="header">Шапка сайта</div>

<!-- class — класс для стилей -->
<p class="intro">Вводный текст</p>

<!-- style — инлайн стили -->
<p style="color: red;">Красный текст</p>
```

---

## Комментарии

Комментарии не отображаются на странице:

```html
<!-- Это комментарий -->

<!--
  Многострочный
  комментарий
-->

<p>Текст</p> <!-- Комментарий в конце строки -->
```

---

## Вложенность

Теги можно вкладывать друг в друга:

```html
<div>
  <h1>Заголовок</h1>
  <p>Текст с <strong>жирным</strong> словом.</p>
  <ul>
    <li>Пункт 1</li>
    <li>Пункт 2</li>
  </ul>
</div>
```

Правило: что открыл первым — закрой последним.

```html
<!-- Правильно -->
<p><strong>текст</strong></p>

<!-- Неправильно -->
<p><strong>текст</p></strong>
```

---

## Семантические теги HTML5

Вместо `<div>` везде, используй осмысленные теги:

```html
<header>Шапка сайта</header>

<nav>Навигация (меню)</nav>

<main>Основной контент</main>

<article>Статья</article>

<section>Секция</section>

<aside>Боковая панель</aside>

<footer>Подвал сайта</footer>
```

Пример структуры:
```html
<body>
  <header>
    <h1>Калькулятор перил</h1>
    <nav>
      <a href="/">Главная</a>
      <a href="/catalog">Каталог</a>
      <a href="/contacts">Контакты</a>
    </nav>
  </header>

  <main>
    <section>
      <h2>Рассчитать стоимость</h2>
      <!-- Здесь калькулятор -->
    </section>
  </main>

  <footer>
    <p>© 2025 Компания</p>
  </footer>
</body>
```

---

## Формы

Формы нужны для ввода данных пользователем:

```html
<form action="/submit" method="POST">
  <label for="name">Имя:</label>
  <input type="text" id="name" name="name">

  <label for="email">Email:</label>
  <input type="email" id="email" name="email">

  <label for="message">Сообщение:</label>
  <textarea id="message" name="message"></textarea>

  <button type="submit">Отправить</button>
</form>
```

Типы input:
```html
<input type="text">      <!-- Текст -->
<input type="email">     <!-- Email -->
<input type="password">  <!-- Пароль -->
<input type="number">    <!-- Число -->
<input type="tel">       <!-- Телефон -->
<input type="checkbox">  <!-- Чекбокс -->
<input type="radio">     <!-- Радиокнопка -->
<input type="file">      <!-- Загрузка файла -->
```

---

## Таблицы

```html
<table>
  <thead>
    <tr>
      <th>Название</th>
      <th>Цена</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>Перила нержавейка</td>
      <td>5000 ₽/м</td>
    </tr>
    <tr>
      <td>Перила стекло</td>
      <td>8000 ₽/м</td>
    </tr>
  </tbody>
</table>
```

- `<table>` — таблица
- `<tr>` — строка (table row)
- `<th>` — ячейка заголовка (table header)
- `<td>` — ячейка данных (table data)

---

## Полный пример страницы

```html
<!DOCTYPE html>
<html lang="ru">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Калькулятор перил</title>
</head>
<body>

  <header>
    <h1>Калькулятор перил</h1>
    <nav>
      <a href="/">Главная</a>
      <a href="/catalog">Каталог</a>
    </nav>
  </header>

  <main>
    <section>
      <h2>Рассчитать стоимость</h2>

      <form>
        <label for="length">Длина (м):</label>
        <input type="number" id="length" name="length" min="1" max="100">

        <label for="material">Материал:</label>
        <select id="material" name="material">
          <option value="steel">Нержавеющая сталь</option>
          <option value="glass">Стекло</option>
          <option value="wood">Дерево</option>
        </select>

        <button type="submit">Рассчитать</button>
      </form>
    </section>
  </main>

  <footer>
    <p>© 2025 Перила-Эксперт</p>
  </footer>

</body>
</html>
```

---

## Чеклист: Что должен знать

- [ ] Что такое HTML и для чего он нужен
- [ ] Структура HTML-документа (DOCTYPE, html, head, body)
- [ ] Основные теги (h1-h6, p, a, img, div, span)
- [ ] Списки (ul, ol, li)
- [ ] Атрибуты (href, src, alt, id, class)
- [ ] Вложенность тегов
- [ ] Семантические теги (header, nav, main, footer)
- [ ] Формы (form, input, select, button)

---

**Следующий урок →** [02-css-basics.md](02-css-basics.md)
