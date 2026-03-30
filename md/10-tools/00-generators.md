# Онлайн-генераторы CSS

## Градиенты

### CSS Gradient
**https://cssgradient.io/**

Визуальный редактор градиентов с поддержкой:
- Линейных градиентов
- Радиальных градиентов
- Conic градиентов

```css
/* Пример вывода */
background: linear-gradient(90deg, rgba(52,152,219,1) 0%, rgba(142,68,173,1) 100%);
```

### UI Gradients
**https://uigradients.com/**

Готовые красивые градиенты с названиями. Копируй CSS одним кликом.

### Gradient Hunt
**https://gradienthunt.com/**

Коллекция градиентов от сообщества.

---

## Тени (Box Shadow)

### Box Shadow Generator
**https://getcssscan.com/css-box-shadow-examples**

93 готовых примера теней. Клик — скопировать CSS.

```css
/* Примеры */
/* Мягкая */
box-shadow: rgba(100, 100, 111, 0.2) 0px 7px 29px 0px;

/* Материальная */
box-shadow: rgba(0, 0, 0, 0.15) 0px 5px 15px 0px;

/* Глубокая */
box-shadow: rgba(0, 0, 0, 0.35) 0px 5px 15px;
```

### Smooth Shadow
**https://shadows.brumm.af/**

Генератор реалистичных многослойных теней.

---

## Скругления (Border Radius)

### Fancy Border Radius
**https://9elements.github.io/fancy-border-radius/**

Сложные органические формы через border-radius.

```css
/* Blob-форма */
border-radius: 30% 70% 70% 30% / 30% 30% 70% 70%;
```

### Border Radius Generator
**https://border-radius.com/**

Простой генератор с превью.

---

## Формы и обрезка (Clip Path)

### Clippy
**https://bennettfeely.com/clippy/**

Визуальный редактор clip-path для создания нестандартных форм.

```css
/* Треугольник */
clip-path: polygon(50% 0%, 0% 100%, 100% 100%);

/* Стрелка */
clip-path: polygon(0% 20%, 60% 20%, 60% 0%, 100% 50%, 60% 100%, 60% 80%, 0% 80%);
```

---

## Волны и разделители

### Get Waves
**https://getwaves.io/**

SVG волны для разделителей секций.

```html
<svg viewBox="0 0 1440 320">
    <path fill="#0099ff" d="M0,96L48,112C96,128,192,160..."></path>
</svg>
```

### Shape Divider
**https://www.shapedivider.app/**

Разделители секций разных форм.

---

## Blob-формы

### Blobmaker
**https://www.blobmaker.app/**

Генератор органических форм (blob).

### Blobs
**https://blobs.app/**

Альтернативный генератор с анимацией.

---

## Анимации

### Animista
**https://animista.net/**

Библиотека CSS-анимаций с настройками.

```css
/* Bounce */
.bounce-in {
    animation: bounce-in 1s both;
}

@keyframes bounce-in {
    0% { transform: scale(0); }
    50% { transform: scale(1.25); }
    100% { transform: scale(1); }
}
```

### Cubic Bezier
**https://cubic-bezier.com/**

Визуальный редактор функций анимации.

```css
transition: all 0.3s cubic-bezier(0.68, -0.55, 0.265, 1.55);
```

### Keyframes
**https://keyframes.app/**

Визуальный редактор @keyframes анимаций.

---

## Glass и Neumorphism

### Glassmorphism
**https://hype4.academy/tools/glassmorphism-generator**

Эффект "стекла" (glassmorphism).

```css
background: rgba(255, 255, 255, 0.25);
backdrop-filter: blur(10px);
border: 1px solid rgba(255, 255, 255, 0.18);
```

### Neumorphism
**https://neumorphism.io/**

Мягкие тени в стиле neumorphism.

```css
background: #e0e0e0;
box-shadow: 20px 20px 60px #bebebe, -20px -20px 60px #ffffff;
```

---

## SVG паттерны и фоны

### SVG Backgrounds
**https://svgbackgrounds.com/**

Готовые SVG-паттерны для фонов.

### Hero Patterns
**https://heropatterns.com/**

Коллекция SVG-паттернов.

### Pattern Monster
**https://pattern.monster/**

Настраиваемые SVG-паттерны.

---

## Flexbox и Grid

### Flexbox Generator
**https://flexbox.help/**

Визуальный конструктор Flexbox.

### Grid Generator
**https://cssgrid-generator.netlify.app/**

Визуальный конструктор CSS Grid.

### Layout It
**https://grid.layoutit.com/**

Продвинутый Grid-конструктор.

---

## Другие полезные генераторы

### CSS Filter Generator
**https://codepen.io/sosuke/pen/Pjoqqp**

Генератор CSS filter для изменения цвета SVG/картинок.

```css
/* Сделать чёрную иконку синей */
filter: invert(42%) sepia(93%) saturate(1352%) hue-rotate(190deg);
```

### CSS Triangle Generator
**http://apps.eky.hk/css-triangle-generator/**

Треугольники на CSS.

```css
border-left: 50px solid transparent;
border-right: 50px solid transparent;
border-bottom: 100px solid red;
```

### Scrollbar Generator
**https://scrollbar.app/**

Стилизация скроллбара.

```css
::-webkit-scrollbar {
    width: 10px;
}
::-webkit-scrollbar-thumb {
    background: #888;
    border-radius: 5px;
}
```

### Text Shadow Generator
**https://html-css-js.com/css/generator/text-shadow/**

Тени для текста.

---

## Как использовать

1. Открой генератор
2. Настрой параметры визуально
3. Скопируй CSS-код
4. Вставь в свой проект

```css
/* Пример готового стиля карточки */
.card {
    /* Скругление */
    border-radius: 16px;

    /* Тень */
    box-shadow: rgba(149, 157, 165, 0.2) 0px 8px 24px;

    /* Градиент (опционально) */
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}
```
