# Иконки и шрифты

## Иконки

### Font Awesome
**https://fontawesome.com/**

Самая популярная библиотека иконок.

**Подключение (CDN):**
```html
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
```

**Использование:**
```html
<i class="fas fa-home"></i>        <!-- Solid -->
<i class="far fa-heart"></i>       <!-- Regular -->
<i class="fab fa-github"></i>      <!-- Brands -->

<!-- С размером -->
<i class="fas fa-home fa-2x"></i>  <!-- В 2 раза больше -->

<!-- Анимация -->
<i class="fas fa-spinner fa-spin"></i>
```

---

### Heroicons
**https://heroicons.com/**

Минималистичные иконки от создателей Tailwind.

**Использование (SVG):**
```html
<!-- Outline -->
<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="w-6 h-6">
    <path stroke-linecap="round" stroke-linejoin="round" d="M2.25 3h1.386c.51 0 .955.343 1.087.835l.383 1.437M7.5 14.25a3 3 0 00-3 3h15.75m-12.75-3h11.218c1.121-2.3 2.1-4.684 2.924-7.138a60.114 60.114 0 00-16.536-1.84M7.5 14.25L5.106 5.272M6 20.25a.75.75 0 11-1.5 0 .75.75 0 011.5 0zm12.75 0a.75.75 0 11-1.5 0 .75.75 0 011.5 0z" />
</svg>
```

---

### Feather Icons
**https://feathericons.com/**

Простые и красивые иконки.

**Подключение:**
```html
<script src="https://unpkg.com/feather-icons"></script>
<script>feather.replace();</script>
```

**Использование:**
```html
<i data-feather="circle"></i>
<i data-feather="home"></i>
<i data-feather="settings"></i>
```

---

### Lucide
**https://lucide.dev/**

Форк Feather Icons с большим количеством иконок.

---

### Material Icons
**https://fonts.google.com/icons**

Иконки от Google в стиле Material Design.

**Подключение:**
```html
<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
```

**Использование:**
```html
<span class="material-icons">home</span>
<span class="material-icons">shopping_cart</span>
```

---

### Bootstrap Icons
**https://icons.getbootstrap.com/**

Иконки от Bootstrap.

**Подключение:**
```html
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
```

**Использование:**
```html
<i class="bi bi-house"></i>
<i class="bi bi-cart"></i>
```

---

### Где искать иконки

| Сайт | Описание |
|------|----------|
| [Flaticon](https://www.flaticon.com/) | Огромная коллекция |
| [Icons8](https://icons8.com/) | Иконки разных стилей |
| [SVG Repo](https://www.svgrepo.com/) | Бесплатные SVG |
| [Iconmonstr](https://iconmonstr.com/) | Простые иконки |
| [The Noun Project](https://thenounproject.com/) | Концептуальные иконки |

---

## Шрифты

### Google Fonts
**https://fonts.google.com/**

Бесплатные шрифты от Google.

**Подключение:**
```html
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
```

**Использование:**
```css
body {
    font-family: 'Roboto', sans-serif;
}
```

---

### Популярные шрифты

#### Для текста (sans-serif)
- **Roboto** — универсальный, от Google
- **Open Sans** — читаемый, для контента
- **Inter** — современный, для интерфейсов
- **Montserrat** — геометричный, для заголовков
- **Lato** — дружелюбный

#### Для заголовков
- **Playfair Display** — элегантный serif
- **Oswald** — узкий, для заголовков
- **Raleway** — элегантный sans-serif
- **Merriweather** — читаемый serif

#### Для кода (monospace)
- **JetBrains Mono**
- **Fira Code** (с лигатурами)
- **Source Code Pro**

#### Кириллица
Проверяй поддержку кириллицы! На Google Fonts есть фильтр.

---

### Сочетания шрифтов

| Заголовки | Текст |
|-----------|-------|
| Playfair Display | Open Sans |
| Montserrat | Roboto |
| Oswald | Lato |
| Raleway | Merriweather |

**Сервис для подбора:** https://www.fontpair.co/

---

### Локальные шрифты

Для лучшей производительности можно загрузить шрифты локально:

```css
@font-face {
    font-family: 'MyFont';
    src: url('/fonts/myfont.woff2') format('woff2'),
         url('/fonts/myfont.woff') format('woff');
    font-weight: normal;
    font-style: normal;
    font-display: swap;
}
```

**Конвертер:** https://www.fontsquirrel.com/tools/webfont-generator

---

## Использование иконок как SVG (рекомендуется)

### Преимущества SVG
- Масштабируются без потери качества
- Можно менять цвет через CSS
- Меньше HTTP-запросов (inline)

### Инлайн SVG
```html
<svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor">
    <path d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"/>
</svg>
```

### Стилизация SVG
```css
svg {
    width: 24px;
    height: 24px;
    stroke: currentColor;  /* Наследует цвет текста */
}

.icon-red {
    stroke: red;
}

.icon-filled {
    fill: blue;
    stroke: none;
}
```

---

## Пример для калькулятора

```html
<head>
    <!-- Шрифты -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <!-- Иконки -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>

<style>
    body {
        font-family: 'Inter', sans-serif;
    }

    .btn {
        font-family: inherit;
    }

    .btn i {
        margin-right: 8px;
    }
</style>

<button class="btn">
    <i class="fas fa-calculator"></i>
    Рассчитать
</button>

<button class="btn">
    <i class="fas fa-shopping-cart"></i>
    Заказать
</button>
```
