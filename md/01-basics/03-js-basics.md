# JavaScript: Основы

## Что такое JavaScript

**JavaScript** (JS) — язык программирования для веба.

```
HTML = Структура (что)
CSS  = Внешний вид (как выглядит)
JS   = Поведение (что делает)
```

JavaScript делает страницы интерактивными:
- Реакция на клики
- Валидация форм
- Анимации
- Загрузка данных без перезагрузки
- Расчёты (наш калькулятор!)

---

## Подключение JavaScript

### В конце body (рекомендуется)

```html
<body>
  <!-- Контент страницы -->

  <script src="script.js"></script>
</body>
```

### Внутри тега script (для тестов)

```html
<script>
  alert('Привет!');
</script>
```

---

## Консоль браузера

Открой DevTools (`F12`) → вкладка Console.

Там можно писать и выполнять JS-код.

```javascript
console.log('Привет, мир!');
```

Это твоя песочница для экспериментов.

---

## Переменные

Переменные хранят данные.

### let — можно менять

```javascript
let name = 'Иван';
console.log(name);  // Иван

name = 'Пётр';
console.log(name);  // Пётр
```

### const — нельзя менять

```javascript
const PI = 3.14159;
PI = 3;  // Ошибка!
```

> Используй `const` по умолчанию. `let` — когда нужно менять.

### var — устаревший способ

```javascript
var oldWay = 'не используй';
```

❌ Не используй `var`.

---

## Типы данных

### Числа (Number)

```javascript
let age = 25;
let price = 99.99;
let negative = -10;

// Математика
let sum = 10 + 5;      // 15
let diff = 10 - 5;     // 5
let mult = 10 * 5;     // 50
let div = 10 / 5;      // 2
let remainder = 10 % 3; // 1 (остаток от деления)
```

### Строки (String)

```javascript
let name = 'Иван';
let greeting = "Привет";

// Конкатенация (склеивание)
let message = 'Привет, ' + name;  // Привет, Иван

// Шаблонные строки (лучше!)
let message2 = `Привет, ${name}!`;  // Привет, Иван!

// Длина строки
console.log(name.length);  // 4
```

### Булевы (Boolean)

```javascript
let isActive = true;
let isLoggedIn = false;

// Результат сравнения
let isBigger = 10 > 5;   // true
let isEqual = 10 === 5;  // false
```

### Null и Undefined

```javascript
let empty = null;        // Явно пустое значение
let notDefined;          // undefined — не задано
```

---

## Операторы сравнения

```javascript
// Равенство
5 === 5    // true (строгое, используй его!)
5 == '5'   // true (нестрогое, избегай)
5 !== 3    // true (не равно)

// Сравнение
10 > 5     // true
10 < 5     // false
10 >= 10   // true
10 <= 5    // false
```

> Всегда используй `===` вместо `==`!

---

## Условия (if)

```javascript
let age = 18;

if (age >= 18) {
  console.log('Доступ разрешён');
} else {
  console.log('Доступ запрещён');
}
```

### if-else if-else

```javascript
let score = 75;

if (score >= 90) {
  console.log('Отлично');
} else if (score >= 70) {
  console.log('Хорошо');
} else if (score >= 50) {
  console.log('Удовлетворительно');
} else {
  console.log('Неудовлетворительно');
}
```

### Логические операторы

```javascript
// И (&&) — оба условия должны быть true
if (age >= 18 && hasLicense) {
  console.log('Можно водить');
}

// ИЛИ (||) — хотя бы одно true
if (isAdmin || isModerator) {
  console.log('Есть доступ');
}

// НЕ (!) — инвертирует
if (!isBlocked) {
  console.log('Не заблокирован');
}
```

---

## Функции

Функция — блок кода, который можно вызывать многократно.

### Объявление функции

```javascript
function sayHello(name) {
  console.log(`Привет, ${name}!`);
}

// Вызов
sayHello('Иван');   // Привет, Иван!
sayHello('Мария');  // Привет, Мария!
```

### Возврат значения

```javascript
function add(a, b) {
  return a + b;
}

let result = add(5, 3);  // 8
console.log(result);
```

### Стрелочные функции (современный синтаксис)

```javascript
// Обычная
function multiply(a, b) {
  return a * b;
}

// Стрелочная
const multiply = (a, b) => {
  return a * b;
};

// Короткая запись (если одно выражение)
const multiply = (a, b) => a * b;
```

---

## Массивы

Массив — список значений.

```javascript
let fruits = ['яблоко', 'банан', 'апельсин'];

// Доступ по индексу (начиная с 0)
console.log(fruits[0]);  // яблоко
console.log(fruits[1]);  // банан
console.log(fruits[2]);  // апельсин

// Длина
console.log(fruits.length);  // 3

// Добавить в конец
fruits.push('груша');

// Удалить последний
fruits.pop();

// Перебор
fruits.forEach(function(fruit) {
  console.log(fruit);
});

// Перебор стрелочной функцией
fruits.forEach(fruit => console.log(fruit));
```

---

## Объекты

Объект — набор свойств (ключ: значение).

```javascript
let user = {
  name: 'Иван',
  age: 25,
  email: 'ivan@example.com'
};

// Доступ к свойствам
console.log(user.name);     // Иван
console.log(user['age']);   // 25

// Изменение
user.age = 26;

// Добавление
user.city = 'Москва';

// Объект с методом
let calculator = {
  result: 0,
  add: function(n) {
    this.result += n;
  },
  getResult: function() {
    return this.result;
  }
};

calculator.add(5);
calculator.add(3);
console.log(calculator.getResult());  // 8
```

---

## DOM — работа с HTML

**DOM** (Document Object Model) — представление HTML в виде объектов.

### Получение элементов

```javascript
// По ID
const header = document.getElementById('header');

// По классу (возвращает коллекцию)
const buttons = document.getElementsByClassName('btn');

// По CSS-селектору (первый найденный)
const nav = document.querySelector('.nav');

// По CSS-селектору (все найденные)
const items = document.querySelectorAll('.item');
```

### Изменение содержимого

```javascript
const title = document.querySelector('h1');

// Изменить текст
title.textContent = 'Новый заголовок';

// Изменить HTML внутри
title.innerHTML = '<span>Заголовок</span>';
```

### Изменение стилей

```javascript
const box = document.querySelector('.box');

box.style.backgroundColor = 'red';
box.style.width = '200px';
box.style.display = 'none';  // скрыть
```

### Работа с классами

```javascript
const element = document.querySelector('.card');

element.classList.add('active');      // добавить класс
element.classList.remove('active');   // удалить класс
element.classList.toggle('active');   // переключить
element.classList.contains('active'); // проверить (true/false)
```

---

## События

Событие — это действие пользователя (клик, ввод, наведение).

### addEventListener

```javascript
const button = document.querySelector('#myButton');

button.addEventListener('click', function() {
  console.log('Кнопка нажата!');
});

// Стрелочная функция
button.addEventListener('click', () => {
  console.log('Клик!');
});
```

### Частые события

```javascript
// Клик
element.addEventListener('click', handler);

// Наведение мыши
element.addEventListener('mouseenter', handler);
element.addEventListener('mouseleave', handler);

// Ввод в поле
input.addEventListener('input', handler);
input.addEventListener('change', handler);

// Отправка формы
form.addEventListener('submit', handler);

// Нажатие клавиши
document.addEventListener('keydown', handler);
```

### Получение данных из формы

```html
<input type="number" id="length">
<button id="calculate">Рассчитать</button>
<div id="result"></div>
```

```javascript
const lengthInput = document.querySelector('#length');
const button = document.querySelector('#calculate');
const resultDiv = document.querySelector('#result');

button.addEventListener('click', function() {
  const length = lengthInput.value;  // значение из поля
  const price = length * 5000;       // расчёт
  resultDiv.textContent = `Стоимость: ${price} ₽`;
});
```

---

## Пример: Простой калькулятор

HTML:
```html
<div class="calculator">
  <label>Длина перил (м):</label>
  <input type="number" id="length" value="1">

  <label>Материал:</label>
  <select id="material">
    <option value="5000">Нержавейка (5000 ₽/м)</option>
    <option value="8000">Стекло (8000 ₽/м)</option>
    <option value="3000">Дерево (3000 ₽/м)</option>
  </select>

  <button id="calculate">Рассчитать</button>

  <div id="result"></div>
</div>
```

JavaScript:
```javascript
// Получаем элементы
const lengthInput = document.querySelector('#length');
const materialSelect = document.querySelector('#material');
const calculateBtn = document.querySelector('#calculate');
const resultDiv = document.querySelector('#result');

// Функция расчёта
function calculate() {
  const length = parseFloat(lengthInput.value);
  const pricePerMeter = parseFloat(materialSelect.value);

  if (isNaN(length) || length <= 0) {
    resultDiv.textContent = 'Введите корректную длину';
    return;
  }

  const total = length * pricePerMeter;
  resultDiv.textContent = `Итого: ${total.toLocaleString()} ₽`;
}

// Обработчик клика
calculateBtn.addEventListener('click', calculate);

// Расчёт при изменении полей (удобнее)
lengthInput.addEventListener('input', calculate);
materialSelect.addEventListener('change', calculate);
```

---

## Отладка (debug)

### console.log — вывод в консоль

```javascript
let x = 10;
console.log('Значение x:', x);

let user = { name: 'Иван', age: 25 };
console.log('Пользователь:', user);
```

### Точки останова (breakpoints)

1. Открой DevTools → Sources
2. Найди свой JS-файл
3. Кликни на номер строки — появится синяя точка
4. Обнови страницу
5. Выполнение остановится на этой строке
6. Смотри значения переменных

---

## Чеклист: Что должен знать

- [ ] Подключение JS к HTML
- [ ] Переменные (let, const)
- [ ] Типы данных (числа, строки, булевы)
- [ ] Операторы сравнения (===, !==, >, <)
- [ ] Условия (if-else)
- [ ] Функции
- [ ] Массивы и объекты
- [ ] DOM (querySelector, addEventListener)
- [ ] События (click, input, change)
- [ ] console.log для отладки

---

**Следующий урок →** [04-devtools.md](04-devtools.md)
