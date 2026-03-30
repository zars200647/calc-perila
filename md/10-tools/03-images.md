# Работа с изображениями

## Оптимизация

### TinyPNG / TinyJPG
**https://tinypng.com/**

Сжатие PNG и JPEG с минимальной потерей качества. До 70% уменьшения размера.

### Squoosh
**https://squoosh.app/**

Продвинутая оптимизация от Google:
- Конвертация форматов (WebP, AVIF)
- Изменение размера
- Сравнение до/после

### ImageOptim (Mac)
**https://imageoptim.com/**

Локальное приложение для пакетной оптимизации.

### ShortPixel
**https://shortpixel.com/**

Онлайн + плагин WordPress.

---

## Форматы изображений

| Формат | Когда использовать |
|--------|-------------------|
| **JPEG** | Фотографии |
| **PNG** | Графика с прозрачностью, скриншоты |
| **WebP** | Современная замена JPEG/PNG (-25-35% размера) |
| **AVIF** | Ещё лучше WebP, но меньше поддержка |
| **SVG** | Иконки, логотипы, графика |
| **GIF** | Простые анимации (лучше видео/CSS) |

### Использование WebP с fallback

```html
<picture>
    <source srcset="image.webp" type="image/webp">
    <source srcset="image.jpg" type="image/jpeg">
    <img src="image.jpg" alt="Описание">
</picture>
```

---

## Placeholder изображения

### Lorem Picsum
**https://picsum.photos/**

```html
<!-- Случайное фото 300×200 -->
<img src="https://picsum.photos/300/200" alt="Placeholder">

<!-- Конкретное фото по ID -->
<img src="https://picsum.photos/id/237/300/200" alt="Собака">

<!-- Размытое -->
<img src="https://picsum.photos/300/200?blur=2" alt="Размытое">

<!-- Градации серого -->
<img src="https://picsum.photos/300/200?grayscale" alt="Ч/б">
```

### Placeholder.com
**https://placeholder.com/**

```html
<!-- Серый placeholder с размером -->
<img src="https://via.placeholder.com/300x200" alt="300x200">

<!-- С текстом -->
<img src="https://via.placeholder.com/300x200?text=Фото" alt="Фото">
```

### Lorem Faces
**https://pravatar.cc/**

Placeholder для аватаров.

```html
<img src="https://i.pravatar.cc/150" alt="Аватар">
```

---

## Удаление фона

### Remove.bg
**https://www.remove.bg/**

Автоматическое удаление фона с фото.

### Photopea
**https://www.photopea.com/**

Бесплатный Photoshop в браузере.

---

## Favicon

### Favicon Generator
**https://favicon.io/**

Создание favicon из:
- Текста
- Изображения
- Emoji

Генерирует все нужные размеры.

### Real Favicon Generator
**https://realfavicongenerator.net/**

Более продвинутый, с превью на разных устройствах.

### Подключение favicon

```html
<head>
    <link rel="icon" href="/favicon.ico" sizes="any">
    <link rel="icon" href="/favicon.svg" type="image/svg+xml">
    <link rel="apple-touch-icon" href="/apple-touch-icon.png">
    <link rel="manifest" href="/site.webmanifest">
</head>
```

---

## Адаптивные изображения

### srcset и sizes

```html
<!-- Разные размеры для разных экранов -->
<img
    src="image-800.jpg"
    srcset="
        image-400.jpg 400w,
        image-800.jpg 800w,
        image-1200.jpg 1200w
    "
    sizes="(max-width: 600px) 100vw, 50vw"
    alt="Описание"
>
```

### picture для разных форматов

```html
<picture>
    <!-- AVIF для современных браузеров -->
    <source srcset="image.avif" type="image/avif">
    <!-- WebP для большинства -->
    <source srcset="image.webp" type="image/webp">
    <!-- Fallback -->
    <img src="image.jpg" alt="Описание">
</picture>
```

### picture для арт-дирекшн

```html
<picture>
    <!-- Мобильная версия (вертикальная) -->
    <source media="(max-width: 768px)" srcset="hero-mobile.jpg">
    <!-- Десктоп -->
    <img src="hero-desktop.jpg" alt="Описание">
</picture>
```

---

## Lazy Loading

### Нативный (рекомендуется)

```html
<img src="image.jpg" loading="lazy" alt="Описание">
```

### Intersection Observer (для сложных случаев)

```javascript
const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            const img = entry.target;
            img.src = img.dataset.src;
            observer.unobserve(img);
        }
    });
});

document.querySelectorAll('img[data-src]').forEach(img => {
    observer.observe(img);
});
```

```html
<img data-src="image.jpg" alt="Описание">
```

---

## CSS для изображений

### Object-fit

```css
.cover {
    width: 300px;
    height: 200px;
    object-fit: cover;      /* Заполнить, обрезая */
}

.contain {
    object-fit: contain;    /* Вписать полностью */
}

.fill {
    object-fit: fill;       /* Растянуть (искажает) */
}
```

### Object-position

```css
.image {
    object-fit: cover;
    object-position: top;       /* Показать верх */
    object-position: center;    /* Центр (по умолчанию) */
    object-position: 25% 75%;   /* Точная позиция */
}
```

### Aspect Ratio

```css
.image-container {
    aspect-ratio: 16 / 9;    /* Соотношение сторон */
}

.square {
    aspect-ratio: 1;         /* Квадрат */
}
```

### Фильтры

```css
.grayscale {
    filter: grayscale(100%);
}

.blur {
    filter: blur(5px);
}

.bright {
    filter: brightness(1.2);
}

.hover-effect:hover {
    filter: brightness(1.1) saturate(1.2);
}
```

---

## Оптимизация для WordPress

### Плагины

- **ShortPixel** — автоматическое сжатие
- **Smush** — оптимизация
- **Imagify** — сжатие + WebP
- **EWWW Image Optimizer** — локальная оптимизация

### Добавление WebP в WordPress

```php
// functions.php
add_filter('upload_mimes', function($mimes) {
    $mimes['webp'] = 'image/webp';
    return $mimes;
});
```

---

## Чеклист оптимизации изображений

- [ ] Правильный формат (JPEG для фото, PNG/SVG для графики)
- [ ] Сжатие (TinyPNG, Squoosh)
- [ ] WebP версии для современных браузеров
- [ ] Правильные размеры (не 4000px для превью)
- [ ] srcset для адаптивности
- [ ] loading="lazy" для отложенной загрузки
- [ ] alt-тексты для доступности
- [ ] Сжатие на сервере (gzip)
