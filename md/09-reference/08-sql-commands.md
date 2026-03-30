# SQL команды — справочник

## Основы

SQL (Structured Query Language) — язык для работы с базами данных.

```sql
-- Это комментарий
/* Многострочный
   комментарий */
```

---

## SELECT — выборка данных

### Базовый синтаксис

```sql
-- Все колонки
SELECT * FROM users;

-- Конкретные колонки
SELECT name, email FROM users;

-- С псевдонимом
SELECT name AS имя, email AS почта FROM users;

-- Уникальные значения
SELECT DISTINCT city FROM users;
```

### WHERE — условия

```sql
SELECT * FROM users WHERE age > 18;
SELECT * FROM users WHERE city = 'Москва';
SELECT * FROM users WHERE name LIKE '%Иван%';  -- Содержит
SELECT * FROM users WHERE name LIKE 'Иван%';   -- Начинается с
SELECT * FROM users WHERE email IS NULL;
SELECT * FROM users WHERE email IS NOT NULL;
SELECT * FROM users WHERE age BETWEEN 18 AND 30;
SELECT * FROM users WHERE city IN ('Москва', 'СПб', 'Казань');
```

### Логические операторы

```sql
SELECT * FROM users WHERE age > 18 AND city = 'Москва';
SELECT * FROM users WHERE age < 18 OR age > 65;
SELECT * FROM users WHERE NOT (city = 'Москва');
```

### ORDER BY — сортировка

```sql
SELECT * FROM users ORDER BY name;           -- По возрастанию
SELECT * FROM users ORDER BY age DESC;       -- По убыванию
SELECT * FROM users ORDER BY city, name;     -- Несколько колонок
```

### LIMIT — ограничение

```sql
SELECT * FROM users LIMIT 10;          -- Первые 10
SELECT * FROM users LIMIT 10 OFFSET 20; -- 10 записей, начиная с 21-й
SELECT * FROM users LIMIT 20, 10;       -- То же (MySQL синтаксис)
```

### Агрегатные функции

```sql
SELECT COUNT(*) FROM users;                    -- Количество строк
SELECT COUNT(email) FROM users;                -- Не-NULL значений
SELECT SUM(price) FROM orders;                 -- Сумма
SELECT AVG(age) FROM users;                    -- Среднее
SELECT MIN(price) FROM products;               -- Минимум
SELECT MAX(price) FROM products;               -- Максимум

-- С группировкой
SELECT city, COUNT(*) as count
FROM users
GROUP BY city;

-- Фильтр по агрегату (HAVING вместо WHERE)
SELECT city, COUNT(*) as count
FROM users
GROUP BY city
HAVING count > 10;
```

---

## INSERT — добавление данных

```sql
-- Одна запись
INSERT INTO users (name, email, age)
VALUES ('Иван', 'ivan@test.ru', 30);

-- Несколько записей
INSERT INTO users (name, email, age) VALUES
('Иван', 'ivan@test.ru', 30),
('Мария', 'maria@test.ru', 25),
('Пётр', 'petr@test.ru', 35);

-- Все колонки (порядок как в таблице)
INSERT INTO users
VALUES (NULL, 'Иван', 'ivan@test.ru', 30, NOW());
```

---

## UPDATE — обновление данных

```sql
-- Обновить одну запись
UPDATE users SET email = 'new@test.ru' WHERE id = 1;

-- Несколько колонок
UPDATE users
SET name = 'Иван Петров', age = 31
WHERE id = 1;

-- Обновить все (ОСТОРОЖНО!)
UPDATE users SET status = 'inactive';

-- С вычислением
UPDATE products SET price = price * 1.1;  -- +10% к цене
```

---

## DELETE — удаление данных

```sql
-- Удалить одну запись
DELETE FROM users WHERE id = 1;

-- Удалить по условию
DELETE FROM users WHERE status = 'deleted';

-- Удалить все (ОСТОРОЖНО!)
DELETE FROM users;

-- Быстрая очистка таблицы
TRUNCATE TABLE users;
```

---

## CREATE — создание

### База данных

```sql
CREATE DATABASE myapp
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE myapp;
```

### Таблица

```sql
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    age INT DEFAULT 18,
    balance DECIMAL(10, 2) DEFAULT 0.00,
    status ENUM('active', 'inactive', 'banned') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'new',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
```

### Типы данных (MySQL)

| Тип | Описание |
|-----|----------|
| `INT` | Целое число |
| `BIGINT` | Большое целое |
| `DECIMAL(10,2)` | Точное число (деньги) |
| `FLOAT`, `DOUBLE` | Приблизительные числа |
| `VARCHAR(255)` | Строка до 255 символов |
| `TEXT` | Длинный текст |
| `DATE` | Дата (YYYY-MM-DD) |
| `TIME` | Время (HH:MM:SS) |
| `DATETIME` | Дата и время |
| `TIMESTAMP` | Временная метка |
| `BOOLEAN` | true/false (0/1) |
| `ENUM(...)` | Одно из значений |
| `JSON` | JSON данные |

---

## ALTER — изменение структуры

```sql
-- Добавить колонку
ALTER TABLE users ADD phone VARCHAR(20);
ALTER TABLE users ADD COLUMN phone VARCHAR(20) AFTER email;

-- Изменить колонку
ALTER TABLE users MODIFY phone VARCHAR(30);
ALTER TABLE users CHANGE phone mobile VARCHAR(30);

-- Удалить колонку
ALTER TABLE users DROP COLUMN phone;

-- Добавить индекс
ALTER TABLE users ADD INDEX idx_email (email);
ALTER TABLE users ADD UNIQUE INDEX idx_email (email);

-- Удалить индекс
ALTER TABLE users DROP INDEX idx_email;
```

---

## DROP — удаление

```sql
DROP TABLE users;           -- Удалить таблицу
DROP TABLE IF EXISTS users; -- Без ошибки если нет
DROP DATABASE myapp;        -- Удалить БД
```

---

## JOIN — объединение таблиц

```sql
-- INNER JOIN — только совпадающие
SELECT users.name, orders.total
FROM users
INNER JOIN orders ON users.id = orders.user_id;

-- LEFT JOIN — все из левой + совпадения
SELECT users.name, orders.total
FROM users
LEFT JOIN orders ON users.id = orders.user_id;

-- RIGHT JOIN — все из правой + совпадения
SELECT users.name, orders.total
FROM users
RIGHT JOIN orders ON users.id = orders.user_id;

-- Несколько JOIN
SELECT u.name, o.total, p.name as product
FROM users u
JOIN orders o ON u.id = o.user_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id;
```

```
INNER JOIN:        LEFT JOIN:         RIGHT JOIN:
    A ∩ B              A                    B
   ┌───┐            ┌─────┐            ┌─────┐
   │   │            │  ●──│──●         ●──│──●  │
   └───┘            └─────┘            └─────┘
```

---

## Подзапросы

```sql
-- В WHERE
SELECT * FROM users
WHERE id IN (SELECT user_id FROM orders WHERE total > 1000);

-- В SELECT
SELECT name,
    (SELECT COUNT(*) FROM orders WHERE orders.user_id = users.id) as order_count
FROM users;

-- В FROM
SELECT avg_total FROM (
    SELECT user_id, AVG(total) as avg_total
    FROM orders
    GROUP BY user_id
) as user_avgs
WHERE avg_total > 500;
```

---

## Полезные функции

### Строки

```sql
CONCAT('Привет', ' ', 'мир')     -- 'Привет мир'
CONCAT_WS(', ', 'a', 'b', 'c')   -- 'a, b, c'
UPPER('текст')                   -- 'ТЕКСТ'
LOWER('ТЕКСТ')                   -- 'текст'
LENGTH('текст')                  -- длина в байтах
CHAR_LENGTH('текст')             -- длина в символах
TRIM('  текст  ')                -- 'текст'
SUBSTRING('текст', 1, 3)         -- 'тек'
REPLACE('текст', 'е', 'и')       -- 'тикст'
```

### Числа

```sql
ROUND(3.7)           -- 4
ROUND(3.14159, 2)    -- 3.14
CEIL(3.1)            -- 4
FLOOR(3.9)           -- 3
ABS(-5)              -- 5
```

### Даты

```sql
NOW()                            -- Текущие дата и время
CURDATE()                        -- Текущая дата
CURTIME()                        -- Текущее время
DATE('2024-01-15 10:30:00')      -- '2024-01-15'
YEAR(date_col)                   -- Год
MONTH(date_col)                  -- Месяц
DAY(date_col)                    -- День
DATE_FORMAT(date_col, '%d.%m.%Y') -- '15.01.2024'
DATE_ADD(NOW(), INTERVAL 7 DAY)  -- +7 дней
DATEDIFF(date1, date2)           -- Разница в днях
```

### Условия

```sql
-- IF
SELECT IF(age >= 18, 'Взрослый', 'Ребёнок') FROM users;

-- CASE
SELECT
    name,
    CASE
        WHEN age < 18 THEN 'Ребёнок'
        WHEN age < 65 THEN 'Взрослый'
        ELSE 'Пенсионер'
    END as category
FROM users;

-- COALESCE — первое не-NULL
SELECT COALESCE(phone, email, 'Нет контакта') FROM users;

-- NULLIF — NULL если равны
SELECT NULLIF(value, 0) FROM data;  -- Избежать деления на 0
```

---

## Индексы

```sql
-- Создание
CREATE INDEX idx_email ON users(email);
CREATE UNIQUE INDEX idx_email ON users(email);
CREATE INDEX idx_name_city ON users(name, city);  -- Составной

-- Просмотр
SHOW INDEX FROM users;

-- Удаление
DROP INDEX idx_email ON users;
```

**Когда нужны индексы:**
- Колонки в WHERE
- Колонки в JOIN
- Колонки в ORDER BY
- Уникальные значения

---

## WordPress и $wpdb

```php
global $wpdb;

// SELECT
$results = $wpdb->get_results("SELECT * FROM {$wpdb->prefix}posts");
$row = $wpdb->get_row("SELECT * FROM table WHERE id = 1");
$value = $wpdb->get_var("SELECT COUNT(*) FROM table");

// Подготовленные запросы (ОБЯЗАТЕЛЬНО!)
$id = 5;
$name = "Иван";
$results = $wpdb->get_results(
    $wpdb->prepare("SELECT * FROM table WHERE id = %d AND name = %s", $id, $name)
);

// INSERT
$wpdb->insert(
    'table_name',
    ['name' => 'Иван', 'age' => 30],
    ['%s', '%d']  // Форматы
);
$new_id = $wpdb->insert_id;

// UPDATE
$wpdb->update(
    'table_name',
    ['name' => 'Пётр'],      // Что обновить
    ['id' => 1],              // Условие WHERE
    ['%s'],                   // Форматы данных
    ['%d']                    // Формат условия
);

// DELETE
$wpdb->delete('table_name', ['id' => 1], ['%d']);

// Свой запрос
$wpdb->query("UPDATE table SET views = views + 1 WHERE id = 1");
```
