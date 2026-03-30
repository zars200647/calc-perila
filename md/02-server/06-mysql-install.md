# Установка MySQL

## Что такое MySQL

**MySQL** — реляционная база данных.

Хранит данные в таблицах:
```
┌─────────────────────────────────────┐
│           Таблица users             │
├────┬──────────┬─────────────────────┤
│ id │ name     │ email               │
├────┼──────────┼─────────────────────┤
│ 1  │ Иван     │ ivan@example.com    │
│ 2  │ Мария    │ maria@example.com   │
└────┴──────────┴─────────────────────┘
```

WordPress хранит в MySQL:
- Посты и страницы
- Пользователей
- Настройки
- Комментарии

---

## Установка

```bash
sudo apt update
sudo apt install mysql-server -y
```

### Проверка

```bash
sudo systemctl status mysql
# Должно быть active (running)
```

---

## Безопасная настройка

Запусти скрипт безопасности:

```bash
sudo mysql_secure_installation
```

Ответы на вопросы:

1. **VALIDATE PASSWORD component** — `N` (для простоты)
2. **New password** — придумай надёжный пароль для root
3. **Re-enter password** — повтори пароль
4. **Remove anonymous users** — `Y`
5. **Disallow root login remotely** — `Y`
6. **Remove test database** — `Y`
7. **Reload privilege tables** — `Y`

---

## Вход в MySQL

```bash
# От имени root (без пароля, через sudo)
sudo mysql

# Или с паролем
mysql -u root -p
```

Появится приглашение:
```
mysql>
```

### Выход

```sql
exit;
```

---

## Основные команды SQL

### Базы данных

```sql
-- Показать все базы
SHOW DATABASES;

-- Создать базу
CREATE DATABASE mysite CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Выбрать базу для работы
USE mysite;

-- Удалить базу
DROP DATABASE mysite;
```

### Пользователи

```sql
-- Создать пользователя
CREATE USER 'developer'@'localhost' IDENTIFIED BY 'надёжный_пароль';

-- Дать права на базу
GRANT ALL PRIVILEGES ON mysite.* TO 'developer'@'localhost';

-- Применить права
FLUSH PRIVILEGES;

-- Показать пользователей
SELECT User, Host FROM mysql.user;
```

### Таблицы

```sql
-- Показать таблицы в текущей базе
SHOW TABLES;

-- Структура таблицы
DESCRIBE users;

-- Создать таблицу
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100),
    total DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Удалить таблицу
DROP TABLE orders;
```

### Данные

```sql
-- Вставить данные
INSERT INTO orders (customer_name, total) VALUES ('Иван', 15000.00);

-- Выбрать все данные
SELECT * FROM orders;

-- Выбрать с условием
SELECT * FROM orders WHERE total > 10000;

-- Обновить данные
UPDATE orders SET total = 20000 WHERE id = 1;

-- Удалить данные
DELETE FROM orders WHERE id = 1;
```

---

## Создание базы для WordPress

```sql
-- Войди в MySQL
sudo mysql

-- Создай базу
CREATE DATABASE wordpress CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Создай пользователя
CREATE USER 'wp_user'@'localhost' IDENTIFIED BY 'надёжный_пароль_123';

-- Дай права
GRANT ALL PRIVILEGES ON wordpress.* TO 'wp_user'@'localhost';

-- Применить
FLUSH PRIVILEGES;

-- Выйти
exit;
```

> Запиши эти данные! Понадобятся при установке WordPress:
> - База: `wordpress`
> - Пользователь: `wp_user`
> - Пароль: `надёжный_пароль_123`
> - Хост: `localhost`

---

## Бэкап и восстановление

### Создание бэкапа

```bash
# Одна база
mysqldump -u root -p wordpress > wordpress_backup.sql

# Все базы
mysqldump -u root -p --all-databases > all_databases.sql
```

### Восстановление

```bash
# Создай базу если не существует
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS wordpress"

# Восстанови данные
mysql -u root -p wordpress < wordpress_backup.sql
```

---

## Настройка MySQL

Конфиг: `/etc/mysql/mysql.conf.d/mysqld.cnf`

```bash
sudo nano /etc/mysql/mysql.conf.d/mysqld.cnf
```

Полезные параметры:

```ini
[mysqld]
# Кодировка по умолчанию
character-set-server = utf8mb4
collation-server = utf8mb4_unicode_ci

# Размер буфера (зависит от RAM)
innodb_buffer_pool_size = 256M

# Логирование медленных запросов
slow_query_log = 1
slow_query_log_file = /var/log/mysql/slow.log
long_query_time = 2
```

После изменений:
```bash
sudo systemctl restart mysql
```

---

## GUI-клиенты

Для удобной работы с базой можно использовать:

- **phpMyAdmin** — веб-интерфейс
- **MySQL Workbench** — десктопное приложение
- **DBeaver** — универсальный клиент
- **HeidiSQL** — для Windows

### Установка phpMyAdmin

```bash
sudo apt install phpmyadmin -y
```

При установке:
- Выбери `apache2` или `nginx` (пробел для выбора)
- Конфигурировать базу: `Yes`
- Введи пароль

Для Nginx создай симлинк:
```bash
sudo ln -s /usr/share/phpmyadmin /var/www/mysite/phpmyadmin
```

Доступ: `https://твой-домен.com/phpmyadmin`

> ⚠️ На продакшене лучше закрыть доступ или использовать SSH-туннель!

---

## Проверка подключения из PHP

Создай тестовый файл:

```php
<?php
$host = 'localhost';
$user = 'wp_user';
$pass = 'надёжный_пароль_123';
$db = 'wordpress';

$conn = new mysqli($host, $user, $pass, $db);

if ($conn->connect_error) {
    die('Ошибка подключения: ' . $conn->connect_error);
}

echo 'Подключение успешно!';
$conn->close();
```

---

## Практическое задание

1. **Установи MySQL**
   ```bash
   sudo apt install mysql-server -y
   ```

2. **Настрой безопасность**
   ```bash
   sudo mysql_secure_installation
   ```

3. **Создай базу для WordPress**
   ```sql
   CREATE DATABASE wordpress CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   CREATE USER 'wp_user'@'localhost' IDENTIFIED BY 'пароль';
   GRANT ALL PRIVILEGES ON wordpress.* TO 'wp_user'@'localhost';
   FLUSH PRIVILEGES;
   ```

4. **Проверь подключение из PHP**

5. **Сделай бэкап**
   ```bash
   mysqldump -u root -p wordpress > backup.sql
   ```

---

## Чеклист

- [ ] MySQL установлен и запущен
- [ ] Безопасность настроена
- [ ] Создана база `wordpress`
- [ ] Создан пользователь `wp_user`
- [ ] PHP подключается к базе
- [ ] Умею делать бэкап

---

**Следующий урок →** [07-firewall.md](07-firewall.md)
