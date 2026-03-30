# WordPress в Docker

## Зачем

Локальная разработка WordPress без установки PHP, MySQL, Nginx на свой компьютер.

- Быстрый старт
- Чистое окружение
- Легко удалить и начать заново
- Идентично продакшену

---

## Быстрый старт

Создай папку и файл:

```bash
mkdir ~/wp-docker
cd ~/wp-docker
```

`docker-compose.yml`:

```yaml
services:
  wordpress:
    image: wordpress:latest
    ports:
      - "8080:80"
    environment:
      WORDPRESS_DB_HOST: db
      WORDPRESS_DB_USER: wordpress
      WORDPRESS_DB_PASSWORD: wordpress
      WORDPRESS_DB_NAME: wordpress
    volumes:
      - ./wp-content:/var/www/html/wp-content
    depends_on:
      - db

  db:
    image: mysql:8.0
    environment:
      MYSQL_DATABASE: wordpress
      MYSQL_USER: wordpress
      MYSQL_PASSWORD: wordpress
      MYSQL_ROOT_PASSWORD: root
    volumes:
      - db-data:/var/lib/mysql

volumes:
  db-data:
```

Запуск:
```bash
docker-compose up -d
```

Открой `http://localhost:8080` — установщик WordPress!

---

## Расширенная конфигурация

Для разработки калькулятора нам нужно больше контроля.

### Структура проекта

```
wp-docker/
├── docker-compose.yml
├── .env
├── nginx/
│   └── default.conf
├── php/
│   └── uploads.ini
└── wp-content/
    ├── themes/
    │   └── calculator-theme/
    └── plugins/
        └── calculator-plugin/
```

### docker-compose.yml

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
    networks:
      - wp-network

  wordpress:
    image: wordpress:php8.1-fpm-alpine
    environment:
      WORDPRESS_DB_HOST: db
      WORDPRESS_DB_USER: ${DB_USER}
      WORDPRESS_DB_PASSWORD: ${DB_PASSWORD}
      WORDPRESS_DB_NAME: ${DB_NAME}
      WORDPRESS_DEBUG: "true"
    volumes:
      - ./wordpress:/var/www/html
      - ./php/uploads.ini:/usr/local/etc/php/conf.d/uploads.ini
    depends_on:
      - db
    networks:
      - wp-network

  db:
    image: mysql:8.0
    environment:
      MYSQL_DATABASE: ${DB_NAME}
      MYSQL_USER: ${DB_USER}
      MYSQL_PASSWORD: ${DB_PASSWORD}
      MYSQL_ROOT_PASSWORD: ${DB_ROOT_PASSWORD}
    volumes:
      - db-data:/var/lib/mysql
    networks:
      - wp-network

  phpmyadmin:
    image: phpmyadmin:latest
    ports:
      - "8081:80"
    environment:
      PMA_HOST: db
    depends_on:
      - db
    networks:
      - wp-network

volumes:
  db-data:

networks:
  wp-network:
```

### .env

```env
DB_NAME=wordpress
DB_USER=wordpress
DB_PASSWORD=wordpress123
DB_ROOT_PASSWORD=root123
```

### nginx/default.conf

```nginx
server {
    listen 80;
    server_name localhost;
    root /var/www/html;
    index index.php index.html;

    client_max_body_size 64M;

    location / {
        try_files $uri $uri/ /index.php?$args;
    }

    location ~ \.php$ {
        fastcgi_split_path_info ^(.+\.php)(/.+)$;
        fastcgi_pass wordpress:9000;
        fastcgi_index index.php;
        include fastcgi_params;
        fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
        fastcgi_param PATH_INFO $fastcgi_path_info;
    }

    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg)$ {
        expires max;
        log_not_found off;
    }
}
```

### php/uploads.ini

```ini
upload_max_filesize = 64M
post_max_size = 64M
memory_limit = 256M
max_execution_time = 300
```

---

## Запуск и использование

```bash
# Запустить
docker-compose up -d

# Подождать пока MySQL запустится (30 сек)
# Открыть http://localhost:8080

# phpMyAdmin: http://localhost:8081

# Логи
docker-compose logs -f

# Остановить
docker-compose down

# Удалить с данными
docker-compose down -v
```

---

## Установка WordPress

1. Открой `http://localhost:8080`
2. Выбери язык
3. Заполни:
   - Название сайта: Калькулятор перил
   - Имя пользователя: admin
   - Пароль: (запиши!)
   - Email: твой email
4. Нажми "Установить WordPress"

---

## Разработка темы/плагина

Файлы в папке `wordpress/wp-content/` синхронизируются с контейнером.

```bash
# Создать тему
mkdir -p wordpress/wp-content/themes/calculator-theme

# Создать плагин
mkdir -p wordpress/wp-content/plugins/calculator-plugin
```

Редактируй файлы локально — изменения сразу видны на сайте.

---

## WP-CLI

**WP-CLI** — командная строка для WordPress.

```bash
# Войти в контейнер
docker-compose exec wordpress bash

# Или выполнить команду напрямую
docker-compose exec wordpress wp --info

# Установить плагин
docker-compose exec wordpress wp plugin install contact-form-7

# Активировать тему
docker-compose exec wordpress wp theme activate calculator-theme

# Сбросить пароль
docker-compose exec wordpress wp user update admin --user_pass=newpassword
```

---

## Отладка

### Включение WP_DEBUG

В docker-compose.yml уже есть `WORDPRESS_DEBUG: "true"`.

Для вывода ошибок добавь в `wordpress/wp-config.php`:
```php
define('WP_DEBUG', true);
define('WP_DEBUG_LOG', true);
define('WP_DEBUG_DISPLAY', true);
```

### Логи

```bash
# Все логи
docker-compose logs -f

# Только WordPress
docker-compose logs -f wordpress

# PHP ошибки
docker-compose exec wordpress cat /var/www/html/wp-content/debug.log
```

---

## Бэкап и восстановление

### Экспорт базы

```bash
docker-compose exec db mysqldump -u wordpress -pwordpress123 wordpress > backup.sql
```

### Импорт базы

```bash
docker-compose exec -T db mysql -u wordpress -pwordpress123 wordpress < backup.sql
```

### Экспорт файлов

Просто скопируй папку `wordpress/`.

---

## Полезные команды

```bash
# Перезапустить после изменения конфигов
docker-compose restart

# Пересобрать
docker-compose up -d --build

# Войти в контейнер
docker-compose exec wordpress bash
docker-compose exec db mysql -u root -proot123

# Права на файлы (если проблемы)
docker-compose exec wordpress chown -R www-data:www-data /var/www/html
```

---

## Практическое задание

1. **Создай проект**
   ```bash
   mkdir ~/wp-calculator
   cd ~/wp-calculator
   ```

2. **Создай docker-compose.yml** (из примера выше)

3. **Создай вспомогательные файлы**
   - `.env`
   - `nginx/default.conf`
   - `php/uploads.ini`

4. **Запусти**
   ```bash
   docker-compose up -d
   ```

5. **Установи WordPress**

6. **Создай папку для темы**
   ```bash
   mkdir -p wordpress/wp-content/themes/calc-theme
   ```

7. **Проверь что всё работает**

---

## Чеклист

- [ ] Docker Compose запускается без ошибок
- [ ] WordPress открывается на localhost:8080
- [ ] phpMyAdmin работает на localhost:8081
- [ ] Могу редактировать файлы темы локально

---

**Следующий блок →** [../04-wordpress/](../04-wordpress/)
