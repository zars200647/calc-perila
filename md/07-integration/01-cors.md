# CORS настройка

## Что такое CORS

**CORS** (Cross-Origin Resource Sharing) — механизм, позволяющий делать запросы между разными доменами.

---

## Проблема

```
site-a.com → AJAX запрос → site-b.com
             ↓
        Ошибка CORS!
```

---

## Решение в Nginx

```nginx
location /api/ {
    add_header 'Access-Control-Allow-Origin' 'https://main-site.ru';
    add_header 'Access-Control-Allow-Methods' 'GET, POST, OPTIONS';
    add_header 'Access-Control-Allow-Headers' 'Content-Type';

    if ($request_method = 'OPTIONS') {
        return 204;
    }
}
```

---

## Решение в PHP

```php
header('Access-Control-Allow-Origin: https://main-site.ru');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    exit(0);
}
```

---

## В WordPress

```php
add_action('init', function() {
    header('Access-Control-Allow-Origin: *');
    header('Access-Control-Allow-Methods: GET, POST');

    if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
        exit;
    }
});
```

---

**Следующий урок →** [02-subdomain.md](02-subdomain.md)
