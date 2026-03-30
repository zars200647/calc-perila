# JavaScript массивы и объекты — справочник

## Создание массивов

```javascript
// Литерал (рекомендуется)
const arr = [1, 2, 3];
const empty = [];

// Конструктор
const arr = new Array(3);        // [undefined, undefined, undefined]
const arr = Array.of(1, 2, 3);   // [1, 2, 3]
const arr = Array.from('abc');   // ['a', 'b', 'c']
const arr = Array.from({length: 5}, (_, i) => i);  // [0, 1, 2, 3, 4]
```

---

## Добавление и удаление

```javascript
const arr = [1, 2, 3];

// В конец
arr.push(4);           // [1, 2, 3, 4] — возвращает длину
arr.push(5, 6);        // Несколько элементов

// В начало
arr.unshift(0);        // [0, 1, 2, 3] — возвращает длину

// Удалить с конца
arr.pop();             // Возвращает удалённый элемент

// Удалить с начала
arr.shift();           // Возвращает удалённый элемент

// splice — универсальный (изменяет оригинал!)
arr.splice(1, 2);           // Удалить 2 элемента начиная с индекса 1
arr.splice(1, 0, 'a', 'b'); // Вставить элементы на позицию 1
arr.splice(1, 1, 'new');    // Заменить элемент

// Очистить массив
arr.length = 0;
arr.splice(0);
```

---

## Поиск

```javascript
const arr = [1, 2, 3, 2, 1];

// Индекс элемента
arr.indexOf(2);        // 1 (первое вхождение)
arr.lastIndexOf(2);    // 3 (последнее вхождение)
arr.indexOf(99);       // -1 (не найден)

// Есть ли элемент
arr.includes(2);       // true
arr.includes(99);      // false

// Найти элемент по условию
const users = [{id: 1, name: 'Иван'}, {id: 2, name: 'Мария'}];

users.find(u => u.id === 2);       // {id: 2, name: 'Мария'}
users.findIndex(u => u.id === 2);  // 1
users.findLast(u => u.id > 0);     // Последний подходящий
users.findLastIndex(u => u.id > 0);

// Проверка условия
arr.some(x => x > 2);   // true — хотя бы один
arr.every(x => x > 0);  // true — все
```

---

## Перебор

```javascript
const arr = [1, 2, 3];

// forEach — просто перебрать
arr.forEach((item, index, array) => {
    console.log(item);
});

// for...of — современный цикл
for (const item of arr) {
    console.log(item);
}

// for...in — для индексов (обычно для объектов)
for (const index in arr) {
    console.log(arr[index]);
}

// Классический for
for (let i = 0; i < arr.length; i++) {
    console.log(arr[i]);
}
```

---

## Трансформация (возвращают новый массив)

```javascript
const arr = [1, 2, 3, 4, 5];

// map — преобразовать каждый элемент
arr.map(x => x * 2);            // [2, 4, 6, 8, 10]
arr.map((x, i) => ({id: i, value: x}));

// filter — отфильтровать
arr.filter(x => x > 2);         // [3, 4, 5]
arr.filter(x => x % 2 === 0);   // [2, 4]

// reduce — свернуть в одно значение
arr.reduce((sum, x) => sum + x, 0);      // 15 (сумма)
arr.reduce((max, x) => Math.max(max, x), -Infinity);  // 5 (максимум)

// reduceRight — справа налево
[1, 2, 3].reduceRight((acc, x) => acc + x, '');  // '321'

// flat — "распрямить" вложенные
[[1, 2], [3, 4]].flat();        // [1, 2, 3, 4]
[1, [2, [3]]].flat(2);          // [1, 2, 3] — глубина 2

// flatMap — map + flat
arr.flatMap(x => [x, x * 2]);   // [1, 2, 2, 4, 3, 6, 4, 8, 5, 10]
```

---

## Сортировка

```javascript
const arr = [3, 1, 4, 1, 5];

// sort — изменяет оригинал!
arr.sort();                      // [1, 1, 3, 4, 5] — как строки!
arr.sort((a, b) => a - b);       // По возрастанию чисел
arr.sort((a, b) => b - a);       // По убыванию

// Сортировка объектов
const users = [{name: 'Иван', age: 30}, {name: 'Анна', age: 25}];
users.sort((a, b) => a.age - b.age);           // По возрастанию возраста
users.sort((a, b) => a.name.localeCompare(b.name));  // По имени (с кириллицей)

// reverse — перевернуть (изменяет оригинал)
arr.reverse();

// toSorted, toReversed — не изменяют оригинал (ES2023)
const sorted = arr.toSorted((a, b) => a - b);
const reversed = arr.toReversed();
```

---

## Копирование и объединение

```javascript
const arr = [1, 2, 3];

// slice — копировать часть (не изменяет оригинал)
arr.slice();           // [1, 2, 3] — полная копия
arr.slice(1);          // [2, 3] — с индекса 1
arr.slice(1, 2);       // [2] — с 1 до 2 (не включая)
arr.slice(-2);         // [2, 3] — последние 2

// concat — объединить
[1, 2].concat([3, 4]);          // [1, 2, 3, 4]
[1, 2].concat([3, 4], [5, 6]);  // [1, 2, 3, 4, 5, 6]

// Spread оператор (рекомендуется)
const copy = [...arr];
const merged = [...arr1, ...arr2];
const withNew = [...arr, 4, 5];
```

---

## Другие методы

```javascript
// join — в строку
[1, 2, 3].join(', ');     // '1, 2, 3'
['a', 'b'].join('-');     // 'a-b'

// toString
[1, 2, 3].toString();     // '1,2,3'

// fill — заполнить значением
new Array(5).fill(0);     // [0, 0, 0, 0, 0]
[1, 2, 3].fill(0, 1);     // [1, 0, 0] — с индекса 1

// copyWithin — скопировать внутри
[1, 2, 3, 4, 5].copyWithin(0, 3);  // [4, 5, 3, 4, 5]

// at — элемент по индексу (поддерживает отрицательные)
arr.at(0);     // Первый
arr.at(-1);    // Последний
arr.at(-2);    // Предпоследний
```

---

## Объекты

### Создание

```javascript
// Литерал
const obj = {
    name: 'Иван',
    age: 30,
    'key with spaces': true
};

// Вычисляемые ключи
const key = 'dynamic';
const obj = {
    [key]: 'value',
    [`prefix_${key}`]: 'value2'
};
```

### Доступ к свойствам

```javascript
obj.name;              // 'Иван'
obj['age'];            // 30
obj['key with spaces']; // true

// Безопасный доступ (optional chaining)
obj.address?.city;     // undefined (не ошибка)
obj.method?.();        // Вызов если существует
```

### Добавление/удаление свойств

```javascript
obj.email = 'test@test.ru';    // Добавить
obj['phone'] = '123';          // Добавить

delete obj.age;                // Удалить

// Проверка наличия
'name' in obj;                 // true
obj.hasOwnProperty('name');    // true (только собственные)
```

### Методы объекта

```javascript
const obj = {name: 'Иван', age: 30};

// Ключи, значения, пары
Object.keys(obj);      // ['name', 'age']
Object.values(obj);    // ['Иван', 30]
Object.entries(obj);   // [['name', 'Иван'], ['age', 30]]

// Из пар в объект
Object.fromEntries([['a', 1], ['b', 2]]);  // {a: 1, b: 2}

// Копирование/слияние
Object.assign({}, obj);                // Копия
Object.assign(target, source1, source2); // Слияние в target
const merged = {...obj1, ...obj2};     // Spread (рекомендуется)

// Заморозка
Object.freeze(obj);    // Нельзя изменять
Object.seal(obj);      // Нельзя добавлять/удалять
Object.isFrozen(obj);
Object.isSealed(obj);
```

### Перебор объекта

```javascript
const obj = {a: 1, b: 2, c: 3};

// for...in
for (const key in obj) {
    console.log(key, obj[key]);
}

// Object.keys/values/entries + forEach
Object.keys(obj).forEach(key => {
    console.log(key, obj[key]);
});

Object.entries(obj).forEach(([key, value]) => {
    console.log(key, value);
});
```

---

## Деструктуризация

### Массивы

```javascript
const arr = [1, 2, 3, 4, 5];

const [first, second] = arr;           // first=1, second=2
const [a, , c] = arr;                  // Пропуск элемента
const [head, ...rest] = arr;           // head=1, rest=[2,3,4,5]
const [x = 0, y = 0] = [];             // Значения по умолчанию

// Обмен переменных
let a = 1, b = 2;
[a, b] = [b, a];
```

### Объекты

```javascript
const user = {name: 'Иван', age: 30, city: 'Москва'};

const {name, age} = user;              // name='Иван', age=30
const {name: userName} = user;         // Переименование
const {name, ...rest} = user;          // rest={age: 30, city: 'Москва'}
const {phone = 'не указан'} = user;    // Значение по умолчанию

// Вложенные
const {address: {city}} = {address: {city: 'Москва'}};

// В параметрах функции
function greet({name, age = 18}) {
    console.log(`${name}, ${age}`);
}
greet(user);
```

---

## Полезные примеры для калькулятора

```javascript
// Сумма массива
const prices = [100, 200, 300];
const total = prices.reduce((sum, p) => sum + p, 0);

// Найти по ID
const materials = [{id: 1, name: 'Нержавейка'}, {id: 2, name: 'Алюминий'}];
const found = materials.find(m => m.id === 2);

// Отфильтровать
const expensive = materials.filter(m => m.price > 3000);

// Преобразовать
const names = materials.map(m => m.name);  // ['Нержавейка', 'Алюминий']

// Группировка (Object.groupBy, ES2024)
const grouped = Object.groupBy(items, item => item.category);

// Уникальные значения
const unique = [...new Set([1, 2, 2, 3, 3, 3])];  // [1, 2, 3]

// Объект в массив для FormData
const params = {length: 5, height: 1.2};
const entries = Object.entries(params);  // [['length', 5], ['height', 1.2]]
```
