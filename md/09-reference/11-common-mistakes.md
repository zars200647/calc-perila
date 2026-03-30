# Типичные ошибки новичков

## HTML

### ❌ Незакрытые теги
```html
<!-- Плохо -->
<div>
    <p>Текст
</div>

<!-- Хорошо -->
<div>
    <p>Текст</p>
</div>
```

### ❌ Неправильная вложенность
```html
<!-- Плохо: inline внутри block нельзя вкладывать block -->
<a href="#">
    <div>Контент</div>
</a>

<!-- Плохо: p не может содержать div -->
<p>
    <div>Текст</div>
</p>

<!-- Хорошо -->
<div>
    <a href="#">Ссылка</a>
</div>
```

### ❌ Несколько h1 на странице
```html
<!-- Плохо -->
<h1>Заголовок 1</h1>
<h1>Заголовок 2</h1>

<!-- Хорошо -->
<h1>Главный заголовок</h1>
<h2>Подзаголовок</h2>
```

### ❌ Пропуск alt у изображений
```html
<!-- Плохо -->
<img src="photo.jpg">

<!-- Хорошо -->
<img src="photo.jpg" alt="Описание изображения">
```

### ❌ Использование br для отступов
```html
<!-- Плохо -->
<p>Текст</p>
<br><br><br>
<p>Ещё текст</p>

<!-- Хорошо: используй CSS -->
<p class="mb-4">Текст</p>
<p>Ещё текст</p>
```

---

## CSS

### ❌ !important везде
```css
/* Плохо */
.button {
    color: red !important;
    padding: 10px !important;
}

/* Хорошо: используй правильную специфичность */
.header .button {
    color: red;
}
```

### ❌ ID для стилизации
```css
/* Плохо: слишком высокая специфичность */
#header { ... }
#main-button { ... }

/* Хорошо: используй классы */
.header { ... }
.main-button { ... }
```

### ❌ Inline-стили
```html
<!-- Плохо -->
<div style="color: red; padding: 10px; margin: 20px;">

<!-- Хорошо -->
<div class="alert">
```

### ❌ Магические числа
```css
/* Плохо */
.header {
    margin-top: 73px;  /* Почему 73? */
}

/* Хорошо */
:root {
    --nav-height: 60px;
    --space-md: 13px;
}
.header {
    margin-top: calc(var(--nav-height) + var(--space-md));
}
```

### ❌ Фиксированные размеры для адаптива
```css
/* Плохо */
.container {
    width: 1200px;
}

/* Хорошо */
.container {
    max-width: 1200px;
    width: 100%;
}
```

### ❌ 100vw на ширину (появится скроллбар)
```css
/* Плохо: горизонтальный скролл из-за scrollbar */
.full-width {
    width: 100vw;
}

/* Хорошо */
.full-width {
    width: 100%;
}
```

---

## JavaScript

### ❌ var вместо let/const
```javascript
// Плохо
var name = "Иван";

// Хорошо
const name = "Иван";  // Не меняется
let age = 30;          // Меняется
```

### ❌ == вместо ===
```javascript
// Плохо: неявное приведение типов
if (value == null) { }
if (0 == '') { }  // true!

// Хорошо
if (value === null) { }
if (value === 0) { }
```

### ❌ Изменение DOM в цикле
```javascript
// Плохо: многократный reflow
for (let i = 0; i < 1000; i++) {
    list.innerHTML += `<li>Item ${i}</li>`;
}

// Хорошо: один раз
const items = [];
for (let i = 0; i < 1000; i++) {
    items.push(`<li>Item ${i}</li>`);
}
list.innerHTML = items.join('');

// Или DocumentFragment
const fragment = document.createDocumentFragment();
for (let i = 0; i < 1000; i++) {
    const li = document.createElement('li');
    li.textContent = `Item ${i}`;
    fragment.appendChild(li);
}
list.appendChild(fragment);
```

### ❌ Callback hell
```javascript
// Плохо
getData(function(a) {
    getMoreData(a, function(b) {
        getEvenMoreData(b, function(c) {
            // ...
        });
    });
});

// Хорошо: Promise/async-await
async function fetchAll() {
    const a = await getData();
    const b = await getMoreData(a);
    const c = await getEvenMoreData(b);
}
```

### ❌ Глобальные переменные
```javascript
// Плохо
name = "Иван";  // Без var/let/const — глобальная!

// Хорошо
const name = "Иван";
```

### ❌ Забыть await
```javascript
// Плохо: data будет Promise, не данные
const data = fetch('/api/data');

// Хорошо
const response = await fetch('/api/data');
const data = await response.json();
```

### ❌ Неправильная проверка на существование
```javascript
// Плохо: 0 и '' считаются falsy
if (value) { }

// Хорошо: явная проверка
if (value !== undefined && value !== null) { }
// Или
if (value != null) { }  // Только здесь == уместно
```

---

## PHP

### ❌ SQL-инъекции
```php
// ОЧЕНЬ ПЛОХО!
$id = $_GET['id'];
$sql = "SELECT * FROM users WHERE id = $id";

// Хорошо: подготовленные запросы
$stmt = $pdo->prepare("SELECT * FROM users WHERE id = ?");
$stmt->execute([$id]);

// WordPress
$wpdb->prepare("SELECT * FROM table WHERE id = %d", $id);
```

### ❌ XSS уязвимости
```php
// ОЧЕНЬ ПЛОХО!
echo $_GET['name'];
echo $user_input;

// Хорошо
echo htmlspecialchars($user_input, ENT_QUOTES, 'UTF-8');

// WordPress
echo esc_html($user_input);
echo esc_attr($value);
```

### ❌ Пароли в открытом виде
```php
// ОЧЕНЬ ПЛОХО!
$password = $_POST['password'];
$sql = "INSERT INTO users (password) VALUES ('$password')";

// Хорошо
$hash = password_hash($_POST['password'], PASSWORD_DEFAULT);
// Проверка
if (password_verify($input, $hash)) { }
```

### ❌ Вывод ошибок на продакшене
```php
// Плохо: показывает структуру БД и пути
ini_set('display_errors', 1);

// Хорошо: логирование
ini_set('display_errors', 0);
ini_set('log_errors', 1);
```

### ❌ Доверие $_GET/$_POST
```php
// Плохо
$email = $_POST['email'];

// Хорошо: валидация и санитизация
$email = filter_input(INPUT_POST, 'email', FILTER_VALIDATE_EMAIL);
if (!$email) {
    die('Неверный email');
}

// WordPress
$email = sanitize_email($_POST['email']);
```

---

## Git

### ❌ Коммиты с сообщением "fix"
```bash
# Плохо
git commit -m "fix"
git commit -m "update"
git commit -m "..."

# Хорошо
git commit -m "Исправлен расчёт цены для материала 'алюминий'"
git commit -m "Добавлена валидация телефона в форме заказа"
```

### ❌ Коммит node_modules и .env
```gitignore
# .gitignore
node_modules/
vendor/
.env
*.log
```

### ❌ Работа напрямую в main
```bash
# Плохо
git checkout main
# ... правки ...
git commit
git push

# Хорошо
git checkout -b feature/calculator
# ... правки ...
git commit
git push
# Создать Pull Request
```

---

## Общие ошибки

### ❌ Копирование кода без понимания
Не копируй код со Stack Overflow не разобравшись как он работает.

### ❌ Нет бэкапов
- Перед большими изменениями делай бэкап
- Используй Git
- На сервере — регулярные бэкапы БД

### ❌ Редактирование на продакшене
```bash
# Плохо: править файлы на боевом сервере

# Хорошо: локальная разработка → тестирование → деплой
```

### ❌ Игнорирование консоли браузера
Всегда проверяй Console в DevTools на наличие ошибок!

### ❌ Не тестировать на мобильных
Всегда проверяй адаптивность в DevTools и на реальных устройствах.

### ❌ Хардкод данных
```javascript
// Плохо
const API_URL = 'https://mysite.com/api';

// Хорошо
const API_URL = process.env.API_URL || '/api';
```

```php
// Плохо
$db_password = 'secret123';

// Хорошо: из переменных окружения или конфига
$db_password = getenv('DB_PASSWORD');
```

### ❌ Не читать ошибки
```
Uncaught TypeError: Cannot read property 'value' of null
    at script.js:15
```

Это значит:
- Строка 15 в script.js
- Пытаешься прочитать `.value` у `null`
- Элемент не найден — проверь селектор!

---

## Чеклист перед публикацией

- [ ] Нет ошибок в консоли браузера
- [ ] Работает на мобильных устройствах
- [ ] Формы валидируются
- [ ] Нет захардкоженных данных
- [ ] Пароли и ключи не в коде
- [ ] HTTPS работает
- [ ] Страницы загружаются быстро
- [ ] Есть обработка ошибок
