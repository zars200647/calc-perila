# SEO-основы для новичков

## Что такое SEO

**SEO (Search Engine Optimization)** — оптимизация сайта для поисковых систем, чтобы сайт находили по нужным запросам.

---

## Базовая оптимизация HTML

### Title и Description

```html
<head>
    <!-- Title: 50-60 символов, ключевые слова в начале -->
    <title>Калькулятор перил из нержавейки — расчёт стоимости онлайн</title>

    <!-- Description: 150-160 символов, призыв к действию -->
    <meta name="description" content="Рассчитайте стоимость перил из нержавеющей стали за 2 минуты. Бесплатный онлайн-калькулятор с точными ценами. Доставка по Москве.">
</head>
```

### Заголовки H1-H6

```html
<!-- H1: один на странице, главный заголовок -->
<h1>Калькулятор стоимости перил</h1>

<!-- H2: основные разделы -->
<h2>Выберите материал</h2>
<h2>Укажите размеры</h2>
<h2>Результат расчёта</h2>

<!-- H3: подразделы -->
<h3>Нержавеющая сталь AISI 304</h3>
<h3>Чёрный металл</h3>
```

**Важно:** Соблюдайте иерархию! После H1 идёт H2, не H3.

---

### Изображения

```html
<!-- Всегда заполняйте alt -->
<img
    src="перила-нержавейка.jpg"
    alt="Перила из нержавеющей стали со стеклянным заполнением"
    width="800"
    height="600"
    loading="lazy"
>

<!-- alt должен описывать что на картинке -->
<!-- Плохо: alt="img1" или alt="" -->
<!-- Хорошо: alt="Пример установленных перил на лестнице в загородном доме" -->
```

### Ссылки

```html
<!-- Внутренние ссылки — описательный текст -->
<a href="/uslugi/montazh/">Услуги монтажа перил</a>
<!-- Плохо: <a href="...">нажмите сюда</a> -->

<!-- Внешние ссылки — rel="noopener" для безопасности -->
<a href="https://external.com" target="_blank" rel="noopener">
    Внешний ресурс
</a>
```

---

## Семантическая разметка

### Структура страницы

```html
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Заголовок страницы</title>
    <meta name="description" content="Описание">
</head>
<body>
    <header>
        <nav><!-- Навигация --></nav>
    </header>

    <main>
        <article>
            <h1>Главный заголовок</h1>
            <!-- Основной контент -->
        </article>

        <aside>
            <!-- Боковая панель -->
        </aside>
    </main>

    <footer>
        <!-- Подвал -->
    </footer>
</body>
</html>
```

### Schema.org разметка

```html
<!-- Для организации -->
<script type="application/ld+json">
{
    "@context": "https://schema.org",
    "@type": "LocalBusiness",
    "name": "ПерилаМастер",
    "image": "https://example.com/logo.png",
    "telephone": "+7-495-123-45-67",
    "address": {
        "@type": "PostalAddress",
        "streetAddress": "ул. Примерная, 123",
        "addressLocality": "Москва",
        "postalCode": "123456",
        "addressCountry": "RU"
    },
    "priceRange": "$$"
}
</script>

<!-- Для продукта -->
<script type="application/ld+json">
{
    "@context": "https://schema.org",
    "@type": "Product",
    "name": "Перила из нержавеющей стали",
    "description": "Перила из AISI 304 со стеклянным заполнением",
    "offers": {
        "@type": "Offer",
        "price": "3500",
        "priceCurrency": "RUB",
        "priceValidUntil": "2025-12-31"
    }
}
</script>
```

---

## Технический SEO

### Robots.txt

```txt
# /robots.txt
User-agent: *
Allow: /

# Закрыть служебные разделы
Disallow: /wp-admin/
Disallow: /wp-includes/
Disallow: /cart/
Disallow: /checkout/

# Карта сайта
Sitemap: https://example.com/sitemap.xml
```

### Sitemap.xml

```xml
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
    <url>
        <loc>https://example.com/</loc>
        <lastmod>2024-01-15</lastmod>
        <changefreq>weekly</changefreq>
        <priority>1.0</priority>
    </url>
    <url>
        <loc>https://example.com/calculator/</loc>
        <lastmod>2024-01-15</lastmod>
        <changefreq>monthly</changefreq>
        <priority>0.8</priority>
    </url>
</urlset>
```

**WordPress:** Используйте плагины Yoast SEO или Rank Math — они генерируют sitemap автоматически.

### Канонические URL

```html
<!-- Указывает основную версию страницы -->
<link rel="canonical" href="https://example.com/calculator/">

<!-- Нужно когда контент доступен по разным URL:
     /calculator/
     /calculator/?utm_source=google
     /calculator/index.html
-->
```

---

## Скорость загрузки

### Оптимизация изображений

```html
<!-- Современные форматы -->
<picture>
    <source srcset="image.webp" type="image/webp">
    <source srcset="image.jpg" type="image/jpeg">
    <img src="image.jpg" alt="Описание">
</picture>

<!-- Отложенная загрузка -->
<img src="image.jpg" loading="lazy" alt="Описание">
```

### Критический CSS

```html
<head>
    <!-- Критический CSS inline -->
    <style>
        /* Стили для первого экрана */
        body { margin: 0; font-family: sans-serif; }
        .header { /* ... */ }
        .hero { /* ... */ }
    </style>

    <!-- Остальной CSS асинхронно -->
    <link rel="preload" href="styles.css" as="style" onload="this.onload=null;this.rel='stylesheet'">
</head>
```

### Отложенная загрузка скриптов

```html
<!-- defer: выполнится после парсинга HTML -->
<script src="app.js" defer></script>

<!-- async: выполнится как только загрузится -->
<script src="analytics.js" async></script>
```

---

## SEO для калькулятора

### Уникальный контент

```html
<!-- Добавьте полезный текст вокруг калькулятора -->
<article>
    <h1>Онлайн калькулятор стоимости перил</h1>

    <p>Рассчитайте точную стоимость перил для вашей лестницы
       за 2 минуты. Калькулятор учитывает материал, высоту,
       длину и тип заполнения.</p>

    <div class="calculator">
        <!-- Сам калькулятор -->
    </div>

    <h2>Как пользоваться калькулятором</h2>
    <ol>
        <li>Выберите материал перил</li>
        <li>Укажите длину ограждения</li>
        <li>Выберите тип заполнения</li>
        <li>Получите расчёт</li>
    </ol>

    <h2>Из чего складывается цена</h2>
    <p>Стоимость перил зависит от...</p>
</article>
```

### ЧПУ (человекопонятные URL)

```
Плохо:  /page?id=123
Хорошо: /kalkulyator-peril/

Плохо:  /product.php?cat=1&id=5
Хорошо: /perila/nerzhaveyka-aisi-304/
```

---

## WordPress SEO

### Плагин Yoast SEO

Основные настройки:
1. **Заголовок сайта** — название + слоган
2. **Типы контента** — включить для записей и страниц
3. **Таксономии** — настроить для категорий
4. **Хлебные крошки** — включить
5. **XML Sitemap** — включить

### Настройка постоянных ссылок

```
Настройки → Постоянные ссылки → Название записи
```

Получится: `example.com/название-записи/`

---

## Инструменты проверки

- **Google Search Console** — бесплатный, показывает как Google видит сайт
- **PageSpeed Insights** — проверка скорости
- **Mobile-Friendly Test** — проверка мобильной версии
- **Schema Markup Validator** — проверка разметки schema.org

---

## Чек-лист SEO

### Каждая страница должна иметь

- [ ] Уникальный title (50-60 символов)
- [ ] Уникальный description (150-160 символов)
- [ ] Один H1 с ключевым словом
- [ ] Иерархия заголовков H2-H6
- [ ] Alt-тексты у всех изображений
- [ ] Внутренние ссылки на другие страницы
- [ ] Канонический URL

### Технические требования

- [ ] HTTPS настроен
- [ ] Сайт адаптивен (мобильная версия)
- [ ] robots.txt настроен
- [ ] sitemap.xml создан и отправлен в Google
- [ ] Страница 404 настроена
- [ ] Скорость загрузки < 3 секунд
