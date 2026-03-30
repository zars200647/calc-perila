# Дебаггинг — поиск и исправление ошибок

## DevTools браузера

### Открытие
- **Windows/Linux:** `F12` или `Ctrl + Shift + I`
- **Mac:** `Cmd + Option + I`
- **Правый клик** → "Исследовать элемент"

---

## Вкладка Console

### Вывод информации

```javascript
// Обычный вывод
console.log('Значение:', value);

// Предупреждение (жёлтый)
console.warn('Внимание!');

// Ошибка (красный)
console.error('Ошибка!');

// Таблица (для массивов и объектов)
console.table([
    { name: 'Стойка', price: 2000 },
    { name: 'Поручень', price: 3500 }
]);

// Группировка
console.group('Расчёт');
console.log('Длина:', 5);
console.log('Высота:', 1.2);
console.groupEnd();

// Замер времени
console.time('Расчёт');
// ... код
console.timeEnd('Расчёт'); // Расчёт: 2.5ms
```

### Чтение ошибок в консоли

```
Uncaught TypeError: Cannot read property 'value' of null
    at calculate (app.js:25)
    at HTMLButtonElement.onclick (index.html:50)
```

**Что означает:**
1. `TypeError` — тип ошибки (попытка прочитать свойство у null)
2. `app.js:25` — файл и строка, где произошла ошибка
3. Stack trace — цепочка вызовов, приведшая к ошибке

**Как исправить:**
```javascript
// Проверить, что элемент существует
const input = document.getElementById('length');
if (input) {
    const value = input.value;
}
```

---

## Вкладка Elements

### Инспектирование HTML

1. Нажмите на стрелку в левом верхнем углу DevTools
2. Наведите на элемент на странице
3. Кликните для выбора

### Редактирование на лету

- **Дважды клик** на текст — редактирование
- **Правый клик** → "Edit as HTML" — полное редактирование
- Изменения временные (исчезнут при перезагрузке)

### Computed styles

- Показывает итоговые стили элемента
- Видно откуда пришёл каждый стиль
- Можно найти перекрытые стили

---

## Вкладка Network

### Что показывает

- Все загруженные ресурсы (HTML, CSS, JS, изображения)
- Время загрузки каждого
- Размер файлов
- AJAX-запросы

### Дебаггинг AJAX

1. Открыть вкладку Network
2. Фильтр "Fetch/XHR"
3. Выполнить действие на странице
4. Кликнуть на запрос

**Что смотреть:**
- **Headers** — заголовки запроса и ответа
- **Payload** — отправленные данные
- **Response** — ответ сервера
- **Status** — код ответа (200, 404, 500)

### Коды ответов

| Код | Значение |
|-----|----------|
| 200 | OK — успех |
| 301 | Редирект (постоянный) |
| 302 | Редирект (временный) |
| 400 | Bad Request — ошибка в запросе |
| 401 | Unauthorized — нужна авторизация |
| 403 | Forbidden — доступ запрещён |
| 404 | Not Found — не найдено |
| 500 | Internal Server Error — ошибка сервера |

---

## Дебаггинг JavaScript

### Breakpoints

1. Вкладка Sources
2. Откройте нужный JS файл
3. Кликните на номер строки — появится синяя точка
4. Выполните действие — код остановится

### Панель при остановке

- **Resume (▶)** — продолжить выполнение
- **Step over (⤵)** — выполнить строку, перейти к следующей
- **Step into (↓)** — войти внутрь функции
- **Step out (↑)** — выйти из функции

### Watch и Scope

- **Watch** — добавьте переменные для отслеживания
- **Scope** — все переменные в текущей области видимости
- **Call Stack** — стек вызовов

### Условные breakpoints

Правый клик на строке → "Add conditional breakpoint"
```javascript
// Остановится только если price > 10000
price > 10000
```

### debugger

```javascript
function calculate() {
    const length = getLength();
    debugger; // Код остановится здесь
    const price = length * pricePerMeter;
    return price;
}
```

---

## Дебаггинг CSS

### Проблема: стили не применяются

1. Выберите элемент в Elements
2. Посмотрите Styles справа
3. Перечёркнутые стили — перекрыты другими
4. Серые стили — невалидные

### Проблема: специфичность

```css
/* Эти стили конкурируют */
.btn { color: blue; }           /* 0-1-0 */
div.btn { color: red; }         /* 0-1-1 — победит */
#submit { color: green; }       /* 1-0-0 — ещё сильнее */
```

**Решение:** Используйте DevTools → Computed → наведите на свойство, чтобы увидеть источник.

### Проблема: Flexbox/Grid не работает

1. Выберите контейнер
2. В Elements появится значок flex/grid
3. Кликните — откроется визуальный редактор

---

## Дебаггинг PHP

### Вывод переменных

```php
// Простой вывод
echo $variable;

// Структура массива/объекта
print_r($array);

// Подробная информация
var_dump($variable);

// Красивый вывод
echo '<pre>';
print_r($array);
echo '</pre>';

// Остановить выполнение после вывода
var_dump($data);
die(); // или exit;
```

### Логирование

```php
// В файл
error_log('Debug: ' . print_r($data, true));
// Смотреть в /var/log/nginx/error.log или /var/log/php_errors.log

// WordPress
if (WP_DEBUG_LOG) {
    error_log('Значение: ' . $value);
}
// Смотреть в wp-content/debug.log
```

### WordPress Debug Mode

```php
// wp-config.php
define('WP_DEBUG', true);
define('WP_DEBUG_LOG', true);      // Писать в debug.log
define('WP_DEBUG_DISPLAY', false); // Не показывать на странице
define('SCRIPT_DEBUG', true);      // Использовать несжатые JS/CSS
```

---

## Частые ошибки и решения

### JavaScript

| Ошибка | Причина | Решение |
|--------|---------|---------|
| `undefined is not a function` | Функция не существует | Проверьте имя, порядок загрузки скриптов |
| `Cannot read property of null` | Элемент не найден | getElementById вернул null |
| `Unexpected token` | Синтаксическая ошибка | Проверьте скобки, запятые, кавычки |
| `CORS error` | Кросс-доменный запрос | Настройте сервер или прокси |

### CSS

| Проблема | Причина | Решение |
|----------|---------|---------|
| Стили не применяются | Специфичность | Увеличьте специфичность селектора |
| Элемент не виден | display: none / visibility / opacity | Проверьте computed styles |
| Flexbox не работает | Не flex-контейнер | Добавьте display: flex родителю |
| z-index не работает | position: static | Добавьте position: relative |

### PHP

| Ошибка | Причина | Решение |
|--------|---------|---------|
| 500 Internal Server Error | Синтаксическая ошибка | Смотрите error.log |
| Headers already sent | echo до header() | Не выводите ничего до header() |
| Undefined variable | Переменная не определена | Проверьте isset() |
| Class not found | Автозагрузка не работает | Проверьте namespace и require |

---

## Полезные трюки

### Копирование из консоли

```javascript
// Скопировать объект как JSON
copy(JSON.stringify(data, null, 2));
```

### Снимок экрана элемента

Правый клик на элементе в Elements → "Capture node screenshot"

### Throttling сети

Network → Throttling → Slow 3G
(Проверить как сайт работает на медленном интернете)

### Эмуляция устройств

Ctrl+Shift+M (или кнопка устройства в DevTools)
Выберите устройство или задайте размер

### Preserve log

Network → ☑ Preserve log
(Сохранять логи при переходах между страницами)

---

## Инструменты

### Онлайн-валидаторы
- **HTML:** validator.w3.org
- **CSS:** jigsaw.w3.org/css-validator
- **JavaScript:** jshint.com

### Расширения браузера
- **React DevTools** — для React приложений
- **Vue DevTools** — для Vue приложений
- **Redux DevTools** — для Redux
- **axe DevTools** — проверка доступности
