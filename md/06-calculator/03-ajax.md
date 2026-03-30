# AJAX запросы

## Как работает AJAX в WordPress

```
JavaScript          WordPress              PHP-обработчик
    │                  │                        │
    │  POST запрос     │                        │
    │ ─────────────────►                        │
    │  action=my_action│                        │
    │                  │  wp_ajax_my_action     │
    │                  │ ───────────────────────►
    │                  │                        │
    │                  │        JSON ответ      │
    │                  │ ◄───────────────────────
    │     response     │                        │
    │ ◄─────────────────                        │
```

---

## Регистрация обработчика

```php
// Для авторизованных пользователей
add_action('wp_ajax_calculate_price', 'handle_calculate');

// Для неавторизованных
add_action('wp_ajax_nopriv_calculate_price', 'handle_calculate');

function handle_calculate() {
    check_ajax_referer('calculator_nonce', 'nonce');

    $length = floatval($_POST['length']);
    // ... расчёты ...

    wp_send_json_success(['total' => $total]);
}
```

---

## JavaScript запрос

### С jQuery

```javascript
$.ajax({
    url: calcData.ajaxUrl,
    type: 'POST',
    data: {
        action: 'calculate_price',
        nonce: calcData.nonce,
        length: 5,
        material: 'steel'
    },
    success: function(response) {
        if (response.success) {
            console.log(response.data.total);
        }
    }
});
```

### С Fetch API

```javascript
const response = await fetch(calcData.ajaxUrl, {
    method: 'POST',
    headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
    },
    body: new URLSearchParams({
        action: 'calculate_price',
        nonce: calcData.nonce,
        length: 5
    })
});

const data = await response.json();
```

---

## Безопасность

```php
// Проверка nonce
check_ajax_referer('calculator_nonce', 'nonce');

// Или вручную
if (!wp_verify_nonce($_POST['nonce'], 'calculator_nonce')) {
    wp_send_json_error(['message' => 'Ошибка безопасности']);
}

// Санитизация данных
$name = sanitize_text_field($_POST['name']);
$email = sanitize_email($_POST['email']);
$number = intval($_POST['number']);
```

---

**Следующий урок →** [04-database.md](04-database.md)
