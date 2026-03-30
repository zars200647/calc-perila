# Задание: WordPress в Docker

## Цель

Развернуть локальную среду разработки WordPress с помощью Docker.

---

## Что нужно

- [ ] Установленный Docker Desktop
- [ ] Терминал

---

## Шаги выполнения

### 1. Создай структуру проекта

```bash
mkdir -p ~/calc-perila-docker
cd ~/calc-perila-docker
mkdir -p nginx php
```

### 2. Создай файл .env

```env
DB_NAME=calculator
DB_USER=developer
DB_PASSWORD=dev123password
DB_ROOT_PASSWORD=root123password
```

### 3. Создай nginx/default.conf

```nginx
server {
    listen 80;
    root /var/www/html;
    index index.php index.html;

    client_max_body_size 64M;

    location / {
        try_files $uri $uri/ /index.php?$args;
    }

    location ~ \.php$ {
        fastcgi_pass wordpress:9000;
        fastcgi_index index.php;
        include fastcgi_params;
        fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
    }
}
```

### 4. Создай php/uploads.ini

```ini
upload_max_filesize = 64M
post_max_size = 64M
memory_limit = 256M
```

### 5. Создай docker-compose.yml

```yaml
services:
  nginx:
    image: nginx:alpine
    ports:
      - "8080:80"
    volumes:
      - ./wordpress:/var/www/html
      - ./nginx/default.conf:/etc/nginx/conf.d/default.conf
    depends_on:
      - wordpress

  wordpress:
    image: wordpress:php8.1-fpm-alpine
    environment:
      WORDPRESS_DB_HOST: db
      WORDPRESS_DB_USER: ${DB_USER}
      WORDPRESS_DB_PASSWORD: ${DB_PASSWORD}
      WORDPRESS_DB_NAME: ${DB_NAME}
    volumes:
      - ./wordpress:/var/www/html
      - ./php/uploads.ini:/usr/local/etc/php/conf.d/uploads.ini
    depends_on:
      - db

  db:
    image: mysql:8.0
    environment:
      MYSQL_DATABASE: ${DB_NAME}
      MYSQL_USER: ${DB_USER}
      MYSQL_PASSWORD: ${DB_PASSWORD}
      MYSQL_ROOT_PASSWORD: ${DB_ROOT_PASSWORD}
    volumes:
      - db-data:/var/lib/mysql

  phpmyadmin:
    image: phpmyadmin
    ports:
      - "8081:80"
    environment:
      PMA_HOST: db
    depends_on:
      - db

volumes:
  db-data:
```

### 6. Запусти

```bash
docker-compose up -d
```

### 7. Подожди 30-60 секунд

MySQL нужно время на инициализацию.

```bash
# Проверь статус
docker-compose ps

# Смотри логи если что-то не так
docker-compose logs
```

### 8. Открой в браузере

- WordPress: `http://localhost:8080`
- phpMyAdmin: `http://localhost:8081`

### 9. Установи WordPress

- Язык: Русский
- Название сайта: Калькулятор перил
- Имя пользователя: admin
- Пароль: (создай и запиши!)
- Email: твой email

### 10. Создай папку для темы

```bash
mkdir -p wordpress/wp-content/themes/calculator-theme
```

Создай минимальные файлы темы:

**style.css:**
```css
/*
Theme Name: Calculator Theme
Author: Developer
Version: 1.0
*/

body {
    font-family: Arial, sans-serif;
}
```

**index.php:**
```php
<!DOCTYPE html>
<html>
<head>
    <title><?php bloginfo('name'); ?></title>
    <?php wp_head(); ?>
</head>
<body>
    <h1>Калькулятор перил</h1>
    <p>Тема работает!</p>
    <?php wp_footer(); ?>
</body>
</html>
```

### 11. Активируй тему

В админке WordPress: Внешний вид → Темы → Calculator Theme → Активировать

---

## Проверка

- [ ] `docker-compose ps` показывает 4 запущенных контейнера
- [ ] WordPress открывается на `localhost:8080`
- [ ] phpMyAdmin работает на `localhost:8081`
- [ ] Тема "Calculator Theme" активирована
- [ ] Сайт показывает "Калькулятор перил"

---

## Полезные команды

```bash
# Перезапустить
docker-compose restart

# Остановить
docker-compose stop

# Удалить контейнеры
docker-compose down

# Удалить всё включая данные
docker-compose down -v

# Логи
docker-compose logs -f wordpress
```

---

## Отчёт

Запиши:
- Путь к проекту: _______________
- Логин WordPress: _______________
- Пароль WordPress: _______________
- Название темы: calculator-theme

---

**После выполнения →** Переходи к блоку WordPress
