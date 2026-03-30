# Задание 2: CSS — Стилизация калькулятора

## Цель

Оформить страницу калькулятора с помощью CSS.

---

## Исходные данные

У тебя есть `index.html` из предыдущего задания.

---

## Что нужно сделать

1. Создай файл `styles.css` рядом с `index.html`
2. Подключи его к HTML
3. Напиши стили по требованиям ниже

---

## Требования

### Общие стили

- [ ] Сброс margin/padding (`* { margin: 0; padding: 0; }`)
- [ ] `box-sizing: border-box` для всех элементов
- [ ] Шрифт без засечек (Arial, sans-serif)
- [ ] Цвет текста: тёмно-серый (#333)
- [ ] Фон страницы: светло-серый (#f5f5f5)

### Header

- [ ] Фиксированная высота (60-80px)
- [ ] Тёмный фон (#2c3e50 или похожий)
- [ ] Белый текст
- [ ] Flexbox для выравнивания логотипа и меню
- [ ] Меню: ссылки в ряд с отступами

### Навигация

- [ ] Ссылки белого цвета без подчёркивания
- [ ] При наведении — подчёркивание или смена цвета

### Main

- [ ] Максимальная ширина контента: 800px
- [ ] Центрирование по горизонтали (margin: 0 auto)
- [ ] Отступы от краёв (padding: 20-40px)

### Форма калькулятора

- [ ] Белый фон
- [ ] Скруглённые углы (border-radius: 8-10px)
- [ ] Тень (box-shadow)
- [ ] Отступы внутри (padding: 20-30px)

### Поля ввода

- [ ] Ширина 100% (или фиксированная)
- [ ] Высота удобная для ввода (40-50px)
- [ ] Рамка 1px
- [ ] Скруглённые углы
- [ ] При фокусе — цветная рамка (убрать outline, добавить border-color)

### Кнопка

- [ ] Яркий цвет фона (синий, зелёный)
- [ ] Белый текст
- [ ] Без рамки
- [ ] Скруглённые углы
- [ ] Курсор pointer
- [ ] При наведении — темнее
- [ ] Плавный переход (transition)

### Footer

- [ ] Тёмный фон
- [ ] Светлый текст
- [ ] Фиксированная высота
- [ ] Текст по центру или flex

---

## Подсказки

### Базовый CSS

```css
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: Arial, sans-serif;
  font-size: 16px;
  line-height: 1.5;
  color: #333;
  background: #f5f5f5;
}
```

### Header с Flexbox

```css
.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0 20px;
  height: 70px;
  background: #2c3e50;
  color: white;
}

.nav {
  display: flex;
  gap: 20px;
}

.nav a {
  color: white;
  text-decoration: none;
}

.nav a:hover {
  text-decoration: underline;
}
```

### Карточка формы

```css
.calculator {
  background: white;
  border-radius: 10px;
  padding: 30px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  max-width: 500px;
  margin: 40px auto;
}
```

### Стили формы

```css
.form-group {
  margin-bottom: 20px;
}

.form-group label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

.form-group input,
.form-group select {
  width: 100%;
  padding: 12px;
  border: 1px solid #ddd;
  border-radius: 5px;
  font-size: 16px;
}

.form-group input:focus,
.form-group select:focus {
  outline: none;
  border-color: #3498db;
}
```

### Кнопка

```css
.btn {
  display: block;
  width: 100%;
  padding: 15px;
  background: #3498db;
  color: white;
  border: none;
  border-radius: 5px;
  font-size: 18px;
  cursor: pointer;
  transition: background 0.3s;
}

.btn:hover {
  background: #2980b9;
}
```

---

## Чеклист проверки

- [ ] CSS-файл подключён и работает
- [ ] Страница выглядит аккуратно
- [ ] Header фиксированной высоты с логотипом и меню
- [ ] Форма в карточке с тенью
- [ ] Поля ввода стилизованы
- [ ] Кнопка яркая, с hover-эффектом
- [ ] Footer тёмный, снизу страницы

---

## Как проверить

1. Открой страницу в браузере
2. DevTools → Elements → смотри applied styles
3. Наведи на кнопку — должен быть hover
4. Кликни в поле — должен быть focus

---

## Дополнительно

### Адаптив (Mobile First)

Добавь медиа-запрос для маленьких экранов:

```css
@media (max-width: 600px) {
  .header {
    flex-direction: column;
    height: auto;
    padding: 15px;
  }

  .nav {
    margin-top: 10px;
  }

  .calculator {
    margin: 20px;
    padding: 20px;
  }
}
```

Проверь в DevTools → Device Mode (мобильный вид).

---

**После выполнения →** [task-03-js.md](task-03-js.md)
