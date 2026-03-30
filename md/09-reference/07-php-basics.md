# PHP синтаксис — справочник

## Основы

```php
<?php
// PHP код

// Однострочный комментарий
# Тоже комментарий

/*
   Многострочный
   комментарий
*/
?>

<!-- HTML можно смешивать -->
<?php echo "Привет"; ?>
<?= "Короткий вывод" ?>  <!-- Эквивалент echo -->
```

---

## Переменные и типы

```php
// Переменные начинаются с $
$name = "Иван";
$age = 30;
$price = 99.99;
$isActive = true;
$nothing = null;

// Типы
$string = "текст";
$int = 42;
$float = 3.14;
$bool = true;        // или false
$array = [1, 2, 3];
$null = null;

// Проверка типа
is_string($var);
is_int($var);
is_float($var);
is_bool($var);
is_array($var);
is_null($var);
isset($var);         // Существует и не null
empty($var);         // Пустое значение (0, '', [], null, false)

// Приведение типов
$int = (int) "42";
$string = (string) 42;
$array = (array) $object;
```

---

## Строки

```php
// Одинарные кавычки — без интерполяции
$str = 'Просто текст';

// Двойные кавычки — с интерполяцией
$name = "Иван";
$str = "Привет, $name!";        // Привет, Иван!
$str = "Сумма: {$price}руб";    // Со скобками для сложных выражений

// Конкатенация
$full = $first . ' ' . $last;
$str .= " дополнение";

// Основные функции
strlen($str);                   // Длина (байты)
mb_strlen($str);                // Длина (символы UTF-8)
strtolower($str);               // нижний регистр
strtoupper($str);               // ВЕРХНИЙ РЕГИСТР
mb_strtolower($str);            // для UTF-8
trim($str);                     // Убрать пробелы по краям
ltrim($str);                    // Слева
rtrim($str);                    // Справа
str_replace('a', 'b', $str);    // Замена
substr($str, 0, 5);             // Подстрока
mb_substr($str, 0, 5);          // UTF-8
strpos($str, 'искать');         // Позиция (или false)
str_contains($str, 'текст');    // Содержит? (PHP 8+)
str_starts_with($str, 'Пр');    // Начинается с? (PHP 8+)
str_ends_with($str, '!');       // Заканчивается на? (PHP 8+)
explode(',', $str);             // Строка в массив
implode(',', $arr);             // Массив в строку
sprintf("Цена: %d руб", 100);   // Форматирование
number_format(1234.5, 2, '.', ' ');  // "1 234.50"
```

---

## Массивы

```php
// Индексированный
$arr = [1, 2, 3];
$arr = array(1, 2, 3);  // Старый синтаксис
$arr[0];                // 1
$arr[] = 4;             // Добавить в конец

// Ассоциативный
$user = [
    'name' => 'Иван',
    'age' => 30,
    'email' => 'ivan@test.ru'
];
$user['name'];          // 'Иван'
$user['phone'] = '123'; // Добавить ключ

// Многомерный
$matrix = [
    [1, 2, 3],
    [4, 5, 6]
];
$matrix[0][1];          // 2

// Основные функции
count($arr);            // Количество элементов
array_push($arr, $item); // Добавить в конец
array_pop($arr);        // Удалить с конца
array_shift($arr);      // Удалить с начала
array_unshift($arr, $item); // Добавить в начало
array_merge($arr1, $arr2);  // Объединить
array_keys($arr);       // Все ключи
array_values($arr);     // Все значения
in_array($val, $arr);   // Есть ли значение
array_key_exists('key', $arr);  // Есть ли ключ
array_search($val, $arr);       // Найти ключ по значению
array_filter($arr, fn($x) => $x > 0);  // Фильтрация
array_map(fn($x) => $x * 2, $arr);     // Преобразование
array_reduce($arr, fn($acc, $x) => $acc + $x, 0);  // Свёртка
sort($arr);             // Сортировка (изменяет)
usort($arr, fn($a, $b) => $a - $b);    // Своя сортировка
array_reverse($arr);    // Перевернуть
array_unique($arr);     // Уникальные значения
array_slice($arr, 1, 2); // Вырезать часть
array_splice($arr, 1, 2, [...]); // Вырезать и вставить
```

---

## Операторы

```php
// Арифметические
$a + $b;    // Сложение
$a - $b;    // Вычитание
$a * $b;    // Умножение
$a / $b;    // Деление
$a % $b;    // Остаток
$a ** $b;   // Степень

// Сравнение
$a == $b;   // Равно (с приведением типов)
$a === $b;  // Строго равно (без приведения)
$a != $b;   // Не равно
$a !== $b;  // Строго не равно
$a <=> $b;  // Spaceship: -1, 0, или 1

// Логические
$a && $b;   // И
$a || $b;   // Или
!$a;        // Не
$a and $b;  // И (низкий приоритет)
$a or $b;   // Или (низкий приоритет)

// Null coalescing
$value = $var ?? 'default';  // Если null, то default
$value ??= 'default';        // Присвоить если null

// Тернарный
$result = $condition ? 'да' : 'нет';
$result = $value ?: 'default';  // Elvis: если falsy, то default
```

---

## Условия и циклы

```php
// if
if ($age >= 18) {
    echo "Взрослый";
} elseif ($age >= 12) {
    echo "Подросток";
} else {
    echo "Ребёнок";
}

// switch
switch ($type) {
    case 'stainless':
        $price = 3500;
        break;
    case 'aluminum':
        $price = 4000;
        break;
    default:
        $price = 2500;
}

// match (PHP 8+)
$price = match($type) {
    'stainless' => 3500,
    'aluminum' => 4000,
    default => 2500,
};

// for
for ($i = 0; $i < 10; $i++) {
    echo $i;
}

// foreach
foreach ($arr as $item) {
    echo $item;
}

foreach ($arr as $key => $value) {
    echo "$key: $value";
}

// while
while ($condition) {
    // ...
}

// do-while
do {
    // ...
} while ($condition);
```

---

## Функции

```php
// Объявление
function greet($name) {
    return "Привет, $name!";
}

// Вызов
$result = greet("Иван");

// Значения по умолчанию
function greet($name = "Гость") {
    return "Привет, $name!";
}

// Типизация (PHP 7+)
function add(int $a, int $b): int {
    return $a + $b;
}

function process(?string $data): ?array {
    // ? — допускает null
}

// Strelочные функции (PHP 7.4+)
$double = fn($x) => $x * 2;

// Анонимные функции
$greet = function($name) {
    return "Привет, $name!";
};

// Замыкание (use)
$multiplier = 2;
$multiply = function($x) use ($multiplier) {
    return $x * $multiplier;
};
```

---

## Классы и объекты

```php
class User {
    // Свойства
    public string $name;
    private int $age;
    protected string $email;
    public static int $count = 0;

    // Конструктор
    public function __construct(string $name, int $age) {
        $this->name = $name;
        $this->age = $age;
        self::$count++;
    }

    // PHP 8 короткий синтаксис
    public function __construct(
        public string $name,
        private int $age
    ) {}

    // Методы
    public function getAge(): int {
        return $this->age;
    }

    // Статический метод
    public static function getCount(): int {
        return self::$count;
    }
}

// Использование
$user = new User("Иван", 30);
echo $user->name;
echo $user->getAge();
echo User::$count;
echo User::getCount();
```

---

## Работа с файлами

```php
// Чтение
$content = file_get_contents('file.txt');
$lines = file('file.txt', FILE_IGNORE_NEW_LINES);

// Запись
file_put_contents('file.txt', $content);
file_put_contents('file.txt', $data, FILE_APPEND);  // Дописать

// Проверки
file_exists('file.txt');
is_file('file.txt');
is_dir('folder');
is_readable('file.txt');
is_writable('file.txt');

// JSON
$json = json_encode($array);
$array = json_decode($json, true);  // true = в массив, иначе объект
```

---

## Суперглобальные

```php
$_GET['param'];          // GET параметры
$_POST['field'];         // POST данные
$_REQUEST['key'];        // GET + POST + COOKIE
$_SESSION['user'];       // Сессия
$_COOKIE['name'];        // Куки
$_FILES['upload'];       // Загруженные файлы
$_SERVER['REQUEST_URI']; // Информация о сервере

// Безопасное получение
$name = $_POST['name'] ?? '';
$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);
```

---

## Полезное для WordPress

```php
// Экранирование вывода (XSS защита)
echo esc_html($text);        // Для текста
echo esc_attr($value);       // Для атрибутов
echo esc_url($url);          // Для URL
echo wp_kses_post($html);    // Безопасный HTML

// Санитизация ввода
$clean = sanitize_text_field($_POST['name']);
$email = sanitize_email($_POST['email']);
$int = absint($_POST['id']);

// Проверка nonce
if (!wp_verify_nonce($_POST['nonce'], 'my_action')) {
    die('Ошибка безопасности');
}

// База данных
global $wpdb;
$results = $wpdb->get_results("SELECT * FROM {$wpdb->prefix}posts");
$wpdb->insert('table', ['col' => 'value']);
$wpdb->update('table', ['col' => 'new'], ['id' => 1]);
$wpdb->delete('table', ['id' => 1]);

// Prepared statements (обязательно!)
$wpdb->prepare("SELECT * FROM table WHERE id = %d", $id);
$wpdb->prepare("SELECT * FROM table WHERE name = %s", $name);
```

---

## Отладка

```php
// Вывод переменных
var_dump($var);         // Подробно с типами
print_r($array);        // Читабельно для массивов
echo "<pre>"; print_r($array); echo "</pre>";

// Логирование
error_log("Сообщение");
error_log(print_r($array, true));  // Массив в лог

// WordPress debug
if (WP_DEBUG) {
    error_log('Debug: ' . $message);
}
```
