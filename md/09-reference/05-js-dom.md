# JavaScript DOM — справочник

## Что такое DOM

**DOM** (Document Object Model) — представление HTML-документа в виде дерева объектов, которым можно управлять через JavaScript.

```
document
└── html
    ├── head
    │   └── title
    └── body
        ├── header
        ├── main
        │   ├── h1
        │   └── p
        └── footer
```

---

## Поиск элементов

### По селектору (рекомендуется)

```javascript
// Один элемент (первый найденный)
const el = document.querySelector('.class');
const el = document.querySelector('#id');
const el = document.querySelector('div.card');
const el = document.querySelector('[data-id="123"]');

// Все элементы (NodeList)
const els = document.querySelectorAll('.item');
const els = document.querySelectorAll('input[type="text"]');

// Перебор
els.forEach(el => {
    console.log(el);
});
```

### Устаревшие методы (но работают)

```javascript
document.getElementById('myId');           // По ID
document.getElementsByClassName('myClass'); // HTMLCollection
document.getElementsByTagName('div');       // HTMLCollection
document.getElementsByName('email');        // По атрибуту name
```

### Поиск относительно элемента

```javascript
const parent = document.querySelector('.parent');
const child = parent.querySelector('.child');
const children = parent.querySelectorAll('.item');
```

---

## Навигация по DOM

```javascript
const el = document.querySelector('.item');

// Родитель
el.parentElement
el.parentNode

// Дети
el.children            // HTMLCollection (только элементы)
el.childNodes          // NodeList (включая текст и комменты)
el.firstElementChild   // Первый ребёнок-элемент
el.lastElementChild    // Последний ребёнок-элемент

// Соседи
el.previousElementSibling  // Предыдущий
el.nextElementSibling      // Следующий

// Ближайший родитель по селектору
el.closest('.container')   // Ищет вверх по дереву
```

---

## Создание и вставка элементов

### Создание

```javascript
// Создать элемент
const div = document.createElement('div');
div.className = 'card';
div.id = 'myCard';
div.textContent = 'Привет';
div.innerHTML = '<p>HTML внутри</p>';

// Создать текстовый узел
const text = document.createTextNode('Текст');

// Создать из HTML строки
const template = `<div class="card"><h2>Заголовок</h2></div>`;
```

### Вставка

```javascript
const parent = document.querySelector('.container');
const newEl = document.createElement('div');

// В конец
parent.appendChild(newEl);
parent.append(newEl);           // Можно несколько + текст
parent.append(el1, el2, 'текст');

// В начало
parent.prepend(newEl);

// До/после элемента
existingEl.before(newEl);
existingEl.after(newEl);

// Заменить
existingEl.replaceWith(newEl);

// Вставить HTML
parent.insertAdjacentHTML('beforeend', '<div>HTML</div>');
// Позиции: 'beforebegin', 'afterbegin', 'beforeend', 'afterend'
```

```
<!-- beforebegin -->
<div class="parent">
    <!-- afterbegin -->
    содержимое
    <!-- beforeend -->
</div>
<!-- afterend -->
```

### Удаление

```javascript
el.remove();                    // Удалить элемент
parent.removeChild(child);      // Удалить ребёнка
el.innerHTML = '';              // Очистить содержимое
```

### Клонирование

```javascript
const clone = el.cloneNode(true);  // true = с детьми
```

---

## Атрибуты

```javascript
// Получить
el.getAttribute('href');
el.href;  // Для стандартных атрибутов

// Установить
el.setAttribute('href', 'https://example.com');
el.href = 'https://example.com';

// Удалить
el.removeAttribute('disabled');

// Проверить наличие
el.hasAttribute('disabled');

// data-атрибуты
el.dataset.id;           // data-id
el.dataset.userId;       // data-user-id
el.dataset.id = '123';   // Установить
```

---

## Классы

```javascript
// classList API (рекомендуется)
el.classList.add('active');
el.classList.add('class1', 'class2');
el.classList.remove('active');
el.classList.toggle('active');        // Переключить
el.classList.toggle('active', true);  // Принудительно добавить
el.classList.contains('active');      // Проверить
el.classList.replace('old', 'new');   // Заменить

// className (строка)
el.className = 'card active';
el.className += ' new-class';
```

---

## Стили

```javascript
// Инлайн стили
el.style.color = 'red';
el.style.backgroundColor = 'blue';  // camelCase!
el.style.cssText = 'color: red; background: blue;';

// Получить вычисленные стили
const styles = getComputedStyle(el);
styles.width;
styles.getPropertyValue('background-color');

// CSS переменные
el.style.setProperty('--primary-color', '#3498db');
getComputedStyle(el).getPropertyValue('--primary-color');
```

---

## Содержимое

```javascript
// Текст
el.textContent = 'Текст';        // Безопасно (экранирует HTML)
el.innerText = 'Текст';          // Учитывает CSS (видимость)

// HTML
el.innerHTML = '<p>HTML</p>';    // ОСТОРОЖНО с пользовательским вводом!
el.outerHTML;                    // Включая сам элемент

// Значение полей форм
input.value = 'значение';
checkbox.checked = true;
select.value = 'option1';
textarea.value = 'текст';
```

---

## События

### Добавление обработчика

```javascript
// addEventListener (рекомендуется)
el.addEventListener('click', function(event) {
    console.log('Клик!', event);
});

// Именованная функция (можно удалить)
function handleClick(event) {
    console.log('Клик!');
}
el.addEventListener('click', handleClick);
el.removeEventListener('click', handleClick);

// Стрелочная функция
el.addEventListener('click', (e) => {
    console.log(e.target);
});

// Опции
el.addEventListener('click', handler, {
    once: true,      // Сработает один раз
    capture: true,   // Фаза захвата
    passive: true    // Не будет preventDefault
});
```

### Объект события

```javascript
el.addEventListener('click', (event) => {
    event.target;          // Элемент на котором произошло событие
    event.currentTarget;   // Элемент с обработчиком
    event.type;            // Тип события ('click')

    event.preventDefault();   // Отменить действие по умолчанию
    event.stopPropagation(); // Остановить всплытие

    // Для мыши
    event.clientX, event.clientY;  // Координаты относительно viewport
    event.pageX, event.pageY;      // Координаты относительно страницы
    event.button;                  // 0=левая, 1=средняя, 2=правая

    // Для клавиатуры
    event.key;         // 'Enter', 'a', 'Escape'
    event.code;        // 'KeyA', 'Enter'
    event.ctrlKey;     // Зажат Ctrl?
    event.shiftKey;    // Зажат Shift?
    event.altKey;      // Зажат Alt?
});
```

### Основные события

| Событие | Описание |
|---------|----------|
| `click` | Клик |
| `dblclick` | Двойной клик |
| `mouseenter` | Курсор вошёл (не всплывает) |
| `mouseleave` | Курсор вышел (не всплывает) |
| `mouseover` | Курсор над элементом (всплывает) |
| `mouseout` | Курсор ушёл (всплывает) |
| `mousemove` | Движение мыши |
| `keydown` | Клавиша нажата |
| `keyup` | Клавиша отпущена |
| `input` | Ввод в поле (каждый символ) |
| `change` | Значение изменилось (при потере фокуса) |
| `submit` | Отправка формы |
| `focus` | Получение фокуса |
| `blur` | Потеря фокуса |
| `scroll` | Прокрутка |
| `resize` | Изменение размера окна |
| `load` | Загрузка завершена |
| `DOMContentLoaded` | DOM готов |

### Делегирование событий

Вешаем один обработчик на родителя:

```javascript
document.querySelector('.list').addEventListener('click', (e) => {
    // Проверяем, был ли клик на нужном элементе
    if (e.target.matches('.item')) {
        console.log('Клик на item:', e.target);
    }

    // Или найти ближайшего родителя
    const item = e.target.closest('.item');
    if (item) {
        console.log('Клик внутри item:', item);
    }
});
```

---

## Формы

```javascript
const form = document.querySelector('form');

// Получить все поля
form.elements;
form.elements.email;      // По name
form.elements['email'];

// Отправка формы
form.addEventListener('submit', (e) => {
    e.preventDefault();   // Отменить перезагрузку

    // Собрать данные
    const formData = new FormData(form);

    // Получить значение
    formData.get('email');
    formData.getAll('hobbies');  // Для checkbox с одним name

    // Преобразовать в объект
    const data = Object.fromEntries(formData);

    // Очистить форму
    form.reset();
});

// Валидация
input.checkValidity();   // Валидно ли поле
form.checkValidity();    // Валидна ли форма
input.validity;          // Объект с причинами невалидности
input.setCustomValidity('Своё сообщение об ошибке');
input.reportValidity();  // Показать сообщение
```

---

## Размеры и позиция

```javascript
// Размеры элемента
el.offsetWidth;   // Ширина с border и padding
el.offsetHeight;  // Высота с border и padding
el.clientWidth;   // Ширина с padding (без border и scrollbar)
el.clientHeight;  // Высота с padding
el.scrollWidth;   // Полная ширина контента
el.scrollHeight;  // Полная высота контента

// Позиция элемента
el.offsetTop;     // Относительно offsetParent
el.offsetLeft;

const rect = el.getBoundingClientRect();
rect.top;         // Относительно viewport
rect.left;
rect.width;
rect.height;

// Скролл
el.scrollTop;     // Прокрутка сверху
el.scrollLeft;    // Прокрутка слева
el.scrollTo(0, 100);
el.scrollIntoView();
el.scrollIntoView({ behavior: 'smooth' });
```

---

## Полезные примеры

### Калькулятор (реактивное обновление)

```javascript
const form = document.querySelector('.calc-form');
const result = document.querySelector('.result');

form.addEventListener('input', () => {
    const length = parseFloat(form.elements.length.value) || 0;
    const price = parseFloat(form.elements.price.value) || 0;
    const total = length * price;

    result.textContent = `Итого: ${total.toLocaleString()} руб.`;
});
```

### Показать/скрыть элемент

```javascript
function toggle(el) {
    el.classList.toggle('hidden');
}

// Или через display
function show(el) { el.style.display = ''; }
function hide(el) { el.style.display = 'none'; }
```

### Модальное окно

```javascript
const modal = document.querySelector('.modal');
const openBtn = document.querySelector('.open-modal');
const closeBtn = document.querySelector('.close-modal');

openBtn.addEventListener('click', () => modal.classList.add('active'));
closeBtn.addEventListener('click', () => modal.classList.remove('active'));

// Закрыть по клику вне
modal.addEventListener('click', (e) => {
    if (e.target === modal) {
        modal.classList.remove('active');
    }
});

// Закрыть по Escape
document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') {
        modal.classList.remove('active');
    }
});
```
