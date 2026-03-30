# HTML теги — справочник

## Структура документа

| Тег | Описание | Пример |
|-----|----------|--------|
| `<!DOCTYPE html>` | Тип документа (HTML5) | Первая строка |
| `<html>` | Корневой элемент | `<html lang="ru">` |
| `<head>` | Метаданные страницы | Внутри: title, meta, link |
| `<body>` | Видимое содержимое | Всё что видит пользователь |
| `<title>` | Заголовок вкладки | `<title>Калькулятор</title>` |
| `<meta>` | Метаданные | charset, viewport, description |
| `<link>` | Внешние ресурсы | CSS файлы, favicon |
| `<script>` | JavaScript | В конце body или с defer |
| `<style>` | Встроенные стили | Внутри head |

---

## Семантические теги

| Тег | Описание | Когда использовать |
|-----|----------|-------------------|
| `<header>` | Шапка | Логотип, навигация |
| `<nav>` | Навигация | Меню, ссылки |
| `<main>` | Основной контент | Один на странице |
| `<article>` | Независимый контент | Статья, пост, карточка |
| `<section>` | Раздел | Тематический блок |
| `<aside>` | Боковой контент | Сайдбар, реклама |
| `<footer>` | Подвал | Копирайт, ссылки |
| `<figure>` | Иллюстрация | Картинка с подписью |
| `<figcaption>` | Подпись к figure | Описание изображения |

```html
<header>
    <nav>...</nav>
</header>
<main>
    <article>
        <section>...</section>
    </article>
    <aside>...</aside>
</main>
<footer>...</footer>
```

---

## Заголовки

| Тег | Уровень | Использование |
|-----|---------|---------------|
| `<h1>` | Главный | Один на странице |
| `<h2>` | Разделы | Основные секции |
| `<h3>` | Подразделы | Внутри секций |
| `<h4>` - `<h6>` | Вложенные | Редко используются |

```html
<h1>Калькулятор перил</h1>
<h2>Параметры</h2>
<h3>Размеры</h3>
<h3>Материалы</h3>
<h2>Результат</h2>
```

---

## Текст

| Тег | Описание | Пример |
|-----|----------|--------|
| `<p>` | Параграф | Основной текст |
| `<span>` | Инлайн-контейнер | Для стилизации части текста |
| `<div>` | Блок-контейнер | Группировка элементов |
| `<br>` | Перенос строки | Внутри адреса |
| `<hr>` | Горизонтальная линия | Разделитель |
| `<strong>` | Важный текст | **Жирный** (семантика) |
| `<b>` | Жирный | Жирный (без семантики) |
| `<em>` | Акцент | *Курсив* (семантика) |
| `<i>` | Курсив | Курсив (без семантики) |
| `<mark>` | Выделение | Жёлтый фон |
| `<small>` | Мелкий текст | Копирайт, сноски |
| `<del>` | Удалённый | ~~Зачёркнутый~~ |
| `<ins>` | Добавленный | Подчёркнутый |
| `<sub>` | Подстрочный | H₂O |
| `<sup>` | Надстрочный | x² |
| `<code>` | Код | `monospace` |
| `<pre>` | Преформат | Сохраняет пробелы |
| `<blockquote>` | Цитата | Блочная цитата |
| `<q>` | Короткая цитата | Инлайн с кавычками |
| `<abbr>` | Аббревиатура | `<abbr title="...">` |

---

## Ссылки и медиа

| Тег | Описание | Атрибуты |
|-----|----------|----------|
| `<a>` | Ссылка | href, target, rel |
| `<img>` | Изображение | src, alt, width, height |
| `<video>` | Видео | src, controls, autoplay |
| `<audio>` | Аудио | src, controls |
| `<iframe>` | Встраивание | src (YouTube, карты) |
| `<picture>` | Адаптивные картинки | source + img |
| `<source>` | Источник медиа | Внутри video/audio/picture |

```html
<!-- Ссылка -->
<a href="https://example.com" target="_blank" rel="noopener">Текст</a>

<!-- Изображение -->
<img src="photo.jpg" alt="Описание" width="300" height="200">

<!-- Адаптивная картинка -->
<picture>
    <source media="(max-width: 600px)" srcset="small.jpg">
    <source media="(max-width: 1200px)" srcset="medium.jpg">
    <img src="large.jpg" alt="Описание">
</picture>

<!-- Видео -->
<video src="video.mp4" controls width="640"></video>
```

---

## Списки

| Тег | Описание |
|-----|----------|
| `<ul>` | Маркированный список |
| `<ol>` | Нумерованный список |
| `<li>` | Элемент списка |
| `<dl>` | Список определений |
| `<dt>` | Термин |
| `<dd>` | Определение |

```html
<!-- Маркированный -->
<ul>
    <li>Первый</li>
    <li>Второй</li>
</ul>

<!-- Нумерованный -->
<ol>
    <li>Шаг 1</li>
    <li>Шаг 2</li>
</ol>

<!-- Определения -->
<dl>
    <dt>HTML</dt>
    <dd>Язык разметки</dd>
    <dt>CSS</dt>
    <dd>Язык стилей</dd>
</dl>
```

---

## Таблицы

| Тег | Описание |
|-----|----------|
| `<table>` | Таблица |
| `<thead>` | Шапка таблицы |
| `<tbody>` | Тело таблицы |
| `<tfoot>` | Подвал таблицы |
| `<tr>` | Строка |
| `<th>` | Ячейка заголовка |
| `<td>` | Ячейка данных |
| `<caption>` | Подпись таблицы |

```html
<table>
    <caption>Цены на материалы</caption>
    <thead>
        <tr>
            <th>Материал</th>
            <th>Цена</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td>Нержавейка</td>
            <td>3500 руб/м</td>
        </tr>
        <tr>
            <td>Алюминий</td>
            <td>4000 руб/м</td>
        </tr>
    </tbody>
</table>
```

---

## Формы

| Тег | Описание |
|-----|----------|
| `<form>` | Форма |
| `<input>` | Поле ввода |
| `<textarea>` | Многострочное поле |
| `<select>` | Выпадающий список |
| `<option>` | Пункт списка |
| `<optgroup>` | Группа пунктов |
| `<button>` | Кнопка |
| `<label>` | Подпись поля |
| `<fieldset>` | Группа полей |
| `<legend>` | Заголовок группы |
| `<datalist>` | Автодополнение |
| `<output>` | Результат вычисления |

### Типы input

| type | Описание | Вид |
|------|----------|-----|
| `text` | Текст | Обычное поле |
| `password` | Пароль | Скрытые символы |
| `email` | Email | Валидация @ |
| `tel` | Телефон | Цифровая клавиатура |
| `number` | Число | Стрелки +/- |
| `range` | Ползунок | Слайдер |
| `date` | Дата | Календарь |
| `time` | Время | Часы:минуты |
| `datetime-local` | Дата и время | Полный выбор |
| `color` | Цвет | Палитра |
| `file` | Файл | Загрузка |
| `checkbox` | Чекбокс | Галочка |
| `radio` | Радио | Один из группы |
| `submit` | Отправка | Кнопка |
| `reset` | Сброс | Очистка формы |
| `hidden` | Скрытое | Невидимое поле |
| `search` | Поиск | С крестиком |
| `url` | URL | Валидация ссылки |

### Атрибуты input

| Атрибут | Описание |
|---------|----------|
| `name` | Имя для отправки |
| `value` | Значение |
| `placeholder` | Подсказка |
| `required` | Обязательное |
| `disabled` | Неактивное |
| `readonly` | Только чтение |
| `min`, `max` | Диапазон |
| `minlength`, `maxlength` | Длина текста |
| `pattern` | Регулярное выражение |
| `step` | Шаг (для number) |
| `autocomplete` | Автозаполнение |
| `autofocus` | Фокус при загрузке |
| `multiple` | Множественный выбор |

```html
<form action="/submit" method="POST">
    <fieldset>
        <legend>Контакты</legend>

        <label for="name">Имя:</label>
        <input type="text" id="name" name="name" required>

        <label for="email">Email:</label>
        <input type="email" id="email" name="email" required>

        <label for="phone">Телефон:</label>
        <input type="tel" id="phone" name="phone"
               pattern="[0-9]{10,11}" placeholder="+7 999 123-45-67">
    </fieldset>

    <fieldset>
        <legend>Параметры</legend>

        <label for="length">Длина (м):</label>
        <input type="number" id="length" name="length"
               min="0.5" max="50" step="0.1" value="5">

        <label for="material">Материал:</label>
        <select id="material" name="material">
            <option value="">Выберите...</option>
            <option value="stainless">Нержавейка</option>
            <option value="aluminum">Алюминий</option>
        </select>

        <label>
            <input type="checkbox" name="mounting" value="1">
            Включить монтаж
        </label>
    </fieldset>

    <button type="submit">Рассчитать</button>
</form>
```

---

## Интерактивные элементы

| Тег | Описание |
|-----|----------|
| `<details>` | Раскрывающийся блок |
| `<summary>` | Заголовок details |
| `<dialog>` | Модальное окно |
| `<progress>` | Прогресс-бар |
| `<meter>` | Измеритель |

```html
<!-- Аккордеон -->
<details>
    <summary>Как рассчитывается стоимость?</summary>
    <p>Стоимость = длина × цена материала + стойки...</p>
</details>

<!-- Прогресс -->
<progress value="70" max="100">70%</progress>

<!-- Измеритель -->
<meter value="0.7" min="0" max="1">70%</meter>
```

---

## Meta теги (важные)

```html
<head>
    <!-- Кодировка -->
    <meta charset="UTF-8">

    <!-- Адаптивность -->
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Описание для поисковиков -->
    <meta name="description" content="Калькулятор перил и ограждений">

    <!-- Open Graph (соцсети) -->
    <meta property="og:title" content="Калькулятор перил">
    <meta property="og:description" content="Рассчитайте стоимость перил онлайн">
    <meta property="og:image" content="https://site.ru/preview.jpg">

    <!-- Favicon -->
    <link rel="icon" href="/favicon.ico">
    <link rel="apple-touch-icon" href="/apple-touch-icon.png">

    <!-- CSS -->
    <link rel="stylesheet" href="style.css">
</head>
```

---

## Шаблон HTML5

```html
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Описание страницы">
    <title>Заголовок</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <nav>
            <a href="/">Главная</a>
            <a href="/calc">Калькулятор</a>
        </nav>
    </header>

    <main>
        <h1>Заголовок страницы</h1>
        <!-- Контент -->
    </main>

    <footer>
        <p>&copy; 2024 Название</p>
    </footer>

    <script src="script.js"></script>
</body>
</html>
```
