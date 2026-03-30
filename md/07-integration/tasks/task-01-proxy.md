# Задание: Настройка Reverse Proxy

## Цель
Настроить доступ к калькулятору через основной сайт по адресу `/calc/`.

---

## Сценарий

У тебя есть:
- **Основной сайт**: `main-site.ru` (существующий сайт на VPS)
- **Калькулятор**: `calc.main-site.ru` или отдельный сервер

Нужно сделать так, чтобы `main-site.ru/calc/` показывал калькулятор.

---

## Требования

- [ ] Калькулятор доступен по `/calc/`
- [ ] Статика (CSS, JS, изображения) загружается корректно
- [ ] AJAX-запросы работают
- [ ] SSL работает на обоих адресах

---

## Пошаговый план

### Шаг 1: Подготовка калькулятора

Убедись, что калькулятор работает по своему адресу (например, `calc.main-site.ru`).

### Шаг 2: Настройка Nginx на основном сервере

Добавь в конфиг основного сайта:

```nginx
server {
    listen 443 ssl;
    server_name main-site.ru;

    # ... существующие настройки ...

    # Проксирование калькулятора
    location /calc/ {
        proxy_pass http://calc.main-site.ru/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;

        # Для WebSocket (если будет 3D)
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
    }
}
```

### Шаг 3: Настройка путей в калькуляторе

В WordPress добавь в `wp-config.php`:
```php
// Если запрос через /calc/, корректируем пути
if (strpos($_SERVER['REQUEST_URI'], '/calc/') === 0) {
    define('WP_HOME', 'https://main-site.ru/calc');
    define('WP_SITEURL', 'https://main-site.ru/calc');
}
```

Или используй плагин "Relative URLs".

### Шаг 4: Исправление путей к статике

В теме калькулятора используй относительные пути:
```php
// Вместо
wp_enqueue_style('calc-style', get_template_directory_uri() . '/style.css');

// Используй
wp_enqueue_style('calc-style', './wp-content/themes/calc-theme/style.css');
```

### Шаг 5: AJAX через прокси

В JavaScript:
```javascript
// Определяем базовый URL динамически
const BASE_URL = window.location.pathname.startsWith('/calc/')
    ? '/calc/'
    : '/';

const ajaxUrl = BASE_URL + 'wp-admin/admin-ajax.php';
```

### Шаг 6: Проверка и перезагрузка

```bash
# Проверка конфига
sudo nginx -t

# Перезагрузка
sudo systemctl reload nginx
```

---

## Критерии выполнения

| Критерий | Выполнено |
|----------|-----------|
| `main-site.ru/calc/` открывается | ⬜ |
| CSS стили загружаются | ⬜ |
| JavaScript работает | ⬜ |
| Расчёт калькулятора работает | ⬜ |
| Отправка заказа работает | ⬜ |
| Нет ошибок в консоли браузера | ⬜ |
| SSL работает (замочек в браузере) | ⬜ |

---

## Типичные проблемы

### Проблема: 502 Bad Gateway
**Причина**: Калькулятор недоступен
**Решение**: Проверь, что калькулятор работает по своему адресу

### Проблема: CSS/JS не загружаются
**Причина**: Абсолютные пути
**Решение**: Используй относительные пути или настрой rewrite в proxy

### Проблема: AJAX возвращает 404
**Причина**: Неправильный путь к admin-ajax.php
**Решение**: Проверь, что путь включает /calc/

### Проблема: Mixed Content (HTTP/HTTPS)
**Причина**: Часть ресурсов загружается по HTTP
**Решение**: Добавь `X-Forwarded-Proto` в proxy_set_header

---

## Дополнительно: Альтернатива с iframe

Если proxy слишком сложно, можно использовать iframe:

```html
<!-- На основном сайте -->
<iframe
    src="https://calc.main-site.ru/"
    width="100%"
    height="800px"
    frameborder="0">
</iframe>
```

Минусы:
- Отдельный скролл
- Сложнее SEO
- Может выглядеть как "чужой" элемент

---

**После выполнения →** Переходи к [../../08-advanced/00-2d-canvas.md](../../08-advanced/00-2d-canvas.md)
