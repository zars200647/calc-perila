# Задание 3: JavaScript — Логика калькулятора

## Цель

Добавить интерактивность: расчёт стоимости перил при заполнении формы.

---

## Исходные данные

У тебя есть:
- `index.html` со структурой
- `styles.css` со стилями

---

## Что нужно сделать

1. Создай файл `script.js`
2. Подключи его к HTML (в конце body)
3. Напиши логику расчёта

---

## Логика расчёта

### Формула

```
Стоимость = Длина × Высота × Цена за м² × Коэффициент типа
```

### Цены за м² (примерные)

| Материал | Цена за м² |
|----------|------------|
| Нержавеющая сталь | 8000 ₽ |
| Стекло | 12000 ₽ |
| Дерево | 5000 ₽ |

### Коэффициенты типа

| Тип | Коэффициент |
|-----|-------------|
| Балкон | 1.0 |
| Лестница | 1.3 |

---

## Требования

### Функциональность

- [ ] При нажатии кнопки "Рассчитать" — показать результат
- [ ] Проверка на пустые/некорректные значения
- [ ] Результат отображается в блоке #result

### Дополнительно (по желанию)

- [ ] Расчёт в реальном времени (при изменении любого поля)
- [ ] Форматирование числа с пробелами (12 000 вместо 12000)

---

## Подсказки

### Получение элементов

```javascript
const form = document.getElementById('calculator-form');
const lengthInput = document.getElementById('length');
const heightInput = document.getElementById('height');
const materialSelect = document.getElementById('material');
const resultDiv = document.getElementById('result');
```

### Получение значения radio

```javascript
// Получить выбранный radio
const typeRadio = document.querySelector('input[name="type"]:checked');
const type = typeRadio ? typeRadio.value : null;
```

### Цены в объекте

```javascript
const prices = {
  steel: 8000,
  glass: 12000,
  wood: 5000
};

const typeCoefficients = {
  balcony: 1.0,
  stairs: 1.3
};
```

### Функция расчёта

```javascript
function calculate() {
  // Получаем значения
  const length = parseFloat(lengthInput.value);
  const height = parseFloat(heightInput.value);
  const material = materialSelect.value;
  const typeRadio = document.querySelector('input[name="type"]:checked');

  // Проверка
  if (isNaN(length) || isNaN(height) || length <= 0 || height <= 0) {
    resultDiv.textContent = 'Введите корректные размеры';
    return;
  }

  if (!typeRadio) {
    resultDiv.textContent = 'Выберите тип ограждения';
    return;
  }

  // Расчёт
  const pricePerSqM = prices[material];
  const coefficient = typeCoefficients[typeRadio.value];
  const area = length * height;
  const total = area * pricePerSqM * coefficient;

  // Вывод результата
  resultDiv.textContent = `Стоимость: ${total.toLocaleString('ru-RU')} ₽`;
}
```

### Обработчик формы

```javascript
form.addEventListener('submit', function(event) {
  event.preventDefault();  // Не перезагружать страницу
  calculate();
});
```

### Расчёт в реальном времени

```javascript
// Добавить обработчики на все поля
lengthInput.addEventListener('input', calculate);
heightInput.addEventListener('input', calculate);
materialSelect.addEventListener('change', calculate);

// Для radio нужно на каждый
document.querySelectorAll('input[name="type"]').forEach(radio => {
  radio.addEventListener('change', calculate);
});
```

---

## Полный код script.js

```javascript
// Цены и коэффициенты
const prices = {
  steel: 8000,
  glass: 12000,
  wood: 5000
};

const typeCoefficients = {
  balcony: 1.0,
  stairs: 1.3
};

// Элементы
const form = document.getElementById('calculator-form');
const lengthInput = document.getElementById('length');
const heightInput = document.getElementById('height');
const materialSelect = document.getElementById('material');
const resultDiv = document.getElementById('result');

// Функция расчёта
function calculate() {
  const length = parseFloat(lengthInput.value);
  const height = parseFloat(heightInput.value);
  const material = materialSelect.value;
  const typeRadio = document.querySelector('input[name="type"]:checked');

  // Проверки
  if (!length || !height || length <= 0 || height <= 0) {
    resultDiv.innerHTML = '<span class="error">Укажите корректные размеры</span>';
    return;
  }

  if (!typeRadio) {
    resultDiv.innerHTML = '<span class="error">Выберите тип ограждения</span>';
    return;
  }

  // Расчёт
  const area = length * height;
  const pricePerSqM = prices[material];
  const coefficient = typeCoefficients[typeRadio.value];
  const total = Math.round(area * pricePerSqM * coefficient);

  // Детализация
  const details = `
    <div class="result-details">
      <p>Площадь: ${area.toFixed(2)} м²</p>
      <p>Цена за м²: ${pricePerSqM.toLocaleString('ru-RU')} ₽</p>
      <p>Коэффициент: ×${coefficient}</p>
      <p class="total">Итого: ${total.toLocaleString('ru-RU')} ₽</p>
    </div>
  `;

  resultDiv.innerHTML = details;
}

// Обработчик формы
form.addEventListener('submit', function(event) {
  event.preventDefault();
  calculate();
});

// Расчёт при изменении полей
lengthInput.addEventListener('input', calculate);
heightInput.addEventListener('input', calculate);
materialSelect.addEventListener('change', calculate);

document.querySelectorAll('input[name="type"]').forEach(radio => {
  radio.addEventListener('change', calculate);
});
```

---

## Чеклист проверки

- [ ] Скрипт подключён и работает (нет ошибок в консоли)
- [ ] При заполнении полей и нажатии кнопки — показывается результат
- [ ] При пустых полях — сообщение об ошибке
- [ ] При изменении материала — меняется цена
- [ ] При изменении типа — меняется итог
- [ ] Числа форматируются с пробелами (1 000 вместо 1000)

---

## Как проверить

1. Открой страницу в браузере
2. Открой DevTools → Console
3. Проверь что нет ошибок
4. Заполни форму и нажми кнопку
5. Измени значения — результат должен пересчитаться

---

## Отладка

Если что-то не работает:

1. Проверь консоль на ошибки
2. Добавь `console.log()` чтобы видеть значения:

```javascript
function calculate() {
  console.log('Вызвана функция calculate');

  const length = parseFloat(lengthInput.value);
  console.log('Длина:', length);

  // ...
}
```

3. Поставь breakpoint в DevTools → Sources

---

## Дополнительно

### Сохранение в localStorage

```javascript
function saveToStorage() {
  const data = {
    length: lengthInput.value,
    height: heightInput.value,
    material: materialSelect.value
  };
  localStorage.setItem('calculator', JSON.stringify(data));
}

function loadFromStorage() {
  const saved = localStorage.getItem('calculator');
  if (saved) {
    const data = JSON.parse(saved);
    lengthInput.value = data.length || '';
    heightInput.value = data.height || '';
    materialSelect.value = data.material || 'steel';
  }
}

// Загрузить при открытии
loadFromStorage();

// Сохранять при изменении
form.addEventListener('change', saveToStorage);
```

---

**Блок 01-basics завершён!**

**Следующий блок →** [../../02-server/](../../02-server/)
