# Оптимизация

## Оптимизация фронтенда

### Минификация

```bash
# CSS
npx clean-css-cli -o style.min.css style.css

# JavaScript
npx terser script.js -o script.min.js
```

### Сжатие изображений

- TinyPNG для PNG/JPEG
- WebP формат (на 25-35% меньше)

### Lazy Loading

```html
<img src="image.jpg" loading="lazy" alt="...">
```

---

## Оптимизация WordPress

### Кеширование

Плагины: WP Super Cache, W3 Total Cache

### Ленивая загрузка изображений

```php
add_filter('wp_lazy_loading_enabled', '__return_true');
```

### Отложенная загрузка скриптов

```php
function defer_scripts($tag, $handle) {
    if ($handle === 'calculator-script') {
        return str_replace(' src', ' defer src', $tag);
    }
    return $tag;
}
add_filter('script_loader_tag', 'defer_scripts', 10, 2);
```

---

## Оптимизация сервера

### Gzip сжатие

```nginx
gzip on;
gzip_types text/plain text/css application/json application/javascript;
gzip_min_length 1000;
```

### Кеширование статики

```nginx
location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg|woff|woff2)$ {
    expires 30d;
    add_header Cache-Control "public, immutable";
}
```

---

## Проверка скорости

- Google PageSpeed Insights
- GTmetrix
- WebPageTest

---

## Курс завершён!

Поздравляю! Ты прошёл весь курс и создал:
- Полноценный калькулятор перил
- Тему и плагин WordPress
- 2D и 3D визуализацию

**Что дальше:**
- Добавь новые материалы и опции
- Улучши визуализацию
- Подключи реальные цены
- Добавь интеграцию с CRM
