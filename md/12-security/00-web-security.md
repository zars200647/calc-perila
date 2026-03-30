# Веб-безопасность — основы для новичков

## Почему это важно

Даже простой калькулятор на сайте может стать уязвимым местом:
- Злоумышленники могут украсть данные клиентов
- Сайт могут взломать и использовать для рассылки спама
- Могут подменить цены или данные заказов

---

## Топ-5 уязвимостей (OWASP)

### 1. XSS (Cross-Site Scripting)

**Что это:** Внедрение вредоносного JavaScript на страницу.

**Пример атаки:**
```html
<!-- Пользователь вводит в форму -->
<script>alert('Взломано!')</script>

<!-- Если просто вывести без обработки -->
<?php echo $_GET['name']; ?>
<!-- Скрипт выполнится! -->
```

**Как защититься:**
```php
// PHP: экранирование при выводе
echo htmlspecialchars($userInput, ENT_QUOTES, 'UTF-8');

// WordPress
echo esc_html($text);      // Для текста
echo esc_attr($value);     // Для атрибутов
echo esc_url($url);        // Для URL
```

```javascript
// JavaScript: не использовать innerHTML с пользовательскими данными
// Плохо
element.innerHTML = userInput;

// Хорошо
element.textContent = userInput;
```

---

### 2. SQL Injection

**Что это:** Внедрение SQL-кода через пользовательский ввод.

**Пример атаки:**
```php
// Опасный код
$id = $_GET['id'];
$query = "SELECT * FROM orders WHERE id = $id";
// Если передать id = "1 OR 1=1" — получит все заказы!
```

**Как защититься:**

```php
// PHP PDO: подготовленные запросы
$stmt = $pdo->prepare("SELECT * FROM orders WHERE id = ?");
$stmt->execute([$id]);

// С именованными параметрами
$stmt = $pdo->prepare("SELECT * FROM orders WHERE id = :id");
$stmt->execute(['id' => $id]);

// WordPress: $wpdb
$results = $wpdb->get_results(
    $wpdb->prepare(
        "SELECT * FROM {$wpdb->prefix}orders WHERE id = %d",
        $id
    )
);
```

---

### 3. CSRF (Cross-Site Request Forgery)

**Что это:** Выполнение действий от имени авторизованного пользователя.

**Пример атаки:**
```html
<!-- На вредоносном сайте -->
<img src="https://bank.com/transfer?to=hacker&amount=1000">
<!-- Если пользователь авторизован в банке — деньги уйдут! -->
```

**Как защититься:**

```php
// Генерация токена (при показе формы)
session_start();
$token = bin2hex(random_bytes(32));
$_SESSION['csrf_token'] = $token;
```

```html
<!-- В форме -->
<form method="POST">
    <input type="hidden" name="csrf_token" value="<?= $token ?>">
    <!-- остальные поля -->
</form>
```

```php
// Проверка токена (при обработке формы)
if (!hash_equals($_SESSION['csrf_token'], $_POST['csrf_token'])) {
    die('Недействительный токен');
}
```

**WordPress уже защищает:**
```php
// В форме
wp_nonce_field('my_action', 'my_nonce');

// При обработке
if (!wp_verify_nonce($_POST['my_nonce'], 'my_action')) {
    die('Ошибка безопасности');
}
```

---

### 4. Небезопасная загрузка файлов

**Риски:**
- Загрузка PHP-файла вместо картинки
- Перезапись важных файлов
- Исполнение вредоносного кода

**Как защититься:**

```php
$allowed_types = ['image/jpeg', 'image/png', 'image/webp'];
$allowed_ext = ['jpg', 'jpeg', 'png', 'webp'];
$max_size = 5 * 1024 * 1024; // 5MB

// Проверка файла
$file = $_FILES['upload'];

// 1. Проверка ошибок
if ($file['error'] !== UPLOAD_ERR_OK) {
    die('Ошибка загрузки');
}

// 2. Проверка размера
if ($file['size'] > $max_size) {
    die('Файл слишком большой');
}

// 3. Проверка MIME-типа (не доверяйте расширению!)
$finfo = new finfo(FILEINFO_MIME_TYPE);
$mime = $finfo->file($file['tmp_name']);
if (!in_array($mime, $allowed_types)) {
    die('Недопустимый тип файла');
}

// 4. Генерация безопасного имени
$ext = pathinfo($file['name'], PATHINFO_EXTENSION);
$ext = strtolower($ext);
if (!in_array($ext, $allowed_ext)) {
    die('Недопустимое расширение');
}
$new_name = bin2hex(random_bytes(16)) . '.' . $ext;

// 5. Сохранение вне веб-директории или с защитой
$upload_dir = '/var/www/uploads/'; // Вне public_html!
move_uploaded_file($file['tmp_name'], $upload_dir . $new_name);
```

---

### 5. Утечка чувствительных данных

**Что проверить:**

```php
// 1. Не выводите ошибки в продакшене
ini_set('display_errors', 0);
error_log('/var/log/php_errors.log');

// 2. Не храните пароли в открытом виде
$hash = password_hash($password, PASSWORD_DEFAULT);
// Проверка
if (password_verify($input, $hash)) {
    // Пароль верный
}

// 3. Не коммитьте конфиги с паролями
// .gitignore
// config.php
// .env
```

---

## Безопасность в калькуляторе

### Валидация входных данных

```javascript
// Клиентская валидация (для UX, не для безопасности!)
function validateInput(value, min, max) {
    const num = parseFloat(value);
    if (isNaN(num)) return false;
    if (num < min || num > max) return false;
    return true;
}

// Пример
if (!validateInput(length, 0.5, 50)) {
    showError('Длина должна быть от 0.5 до 50 метров');
    return;
}
```

```php
// Серверная валидация (ОБЯЗАТЕЛЬНО!)
$length = filter_input(INPUT_POST, 'length', FILTER_VALIDATE_FLOAT);
$height = filter_input(INPUT_POST, 'height', FILTER_VALIDATE_FLOAT);

if ($length === false || $length < 0.5 || $length > 50) {
    wp_send_json_error('Некорректная длина');
}

if ($height === false || $height < 0.5 || $height > 3) {
    wp_send_json_error('Некорректная высота');
}
```

### Защита AJAX-запросов

```php
// WordPress AJAX с nonce
add_action('wp_ajax_calculate_price', 'handle_calculate');
add_action('wp_ajax_nopriv_calculate_price', 'handle_calculate');

function handle_calculate() {
    // Проверка nonce
    if (!wp_verify_nonce($_POST['nonce'], 'calc_nonce')) {
        wp_send_json_error('Ошибка безопасности');
    }

    // Валидация данных
    $length = floatval($_POST['length']);
    // ... расчёт

    wp_send_json_success(['price' => $price]);
}
```

```javascript
// JavaScript: отправка с nonce
fetch(ajaxurl, {
    method: 'POST',
    body: new URLSearchParams({
        action: 'calculate_price',
        nonce: calcNonce, // Передан из PHP
        length: length,
        height: height
    })
});
```

---

## Безопасность WordPress

### Основные правила

```php
// 1. Всегда экранируйте вывод
<?php echo esc_html($variable); ?>

// 2. Используйте nonce для форм и AJAX
wp_nonce_field('action_name', 'nonce_name');

// 3. Проверяйте права пользователя
if (!current_user_can('edit_posts')) {
    wp_die('Недостаточно прав');
}

// 4. Используйте $wpdb->prepare для SQL
$wpdb->prepare("SELECT * FROM table WHERE id = %d", $id);

// 5. Валидируйте и очищайте данные
$email = sanitize_email($_POST['email']);
$text = sanitize_text_field($_POST['text']);
$html = wp_kses_post($_POST['content']);
```

### Функции очистки WordPress

```php
// Текст (удаляет теги, переносы строк)
sanitize_text_field($string);

// Многострочный текст
sanitize_textarea_field($string);

// Email
sanitize_email($email);

// URL
esc_url_raw($url);

// Имя файла
sanitize_file_name($filename);

// HTML (разрешённые теги как в постах)
wp_kses_post($html);

// Произвольный HTML
wp_kses($html, [
    'a' => ['href' => [], 'title' => []],
    'br' => [],
    'strong' => [],
]);
```

---

## Чек-лист безопасности

### Перед запуском сайта

- [ ] Все пользовательские данные валидируются на сервере
- [ ] Вывод экранируется (htmlspecialchars / esc_html)
- [ ] SQL-запросы используют подготовленные выражения
- [ ] Формы защищены CSRF-токенами
- [ ] Загрузка файлов проверяет MIME-тип
- [ ] Пароли хешируются (password_hash)
- [ ] Ошибки не показываются пользователям
- [ ] Конфиги с паролями в .gitignore
- [ ] HTTPS настроен и работает
- [ ] Резервные копии настроены

### WordPress специфично

- [ ] Ключи безопасности в wp-config.php уникальны
- [ ] Префикс таблиц изменён (не wp_)
- [ ] Пользователь admin переименован
- [ ] Редактор файлов отключён
- [ ] Версия WordPress скрыта
- [ ] Плагины и темы обновлены
- [ ] Неиспользуемые плагины удалены

```php
// wp-config.php
define('DISALLOW_FILE_EDIT', true);  // Отключить редактор
define('WP_DEBUG', false);           // Отключить debug в продакшене
```

---

## Полезные ресурсы

- **OWASP Top 10** — главные уязвимости: owasp.org
- **WordPress Security** — документация: developer.wordpress.org/plugins/security/
- **PHP Security** — руководство: php.net/manual/en/security.php
