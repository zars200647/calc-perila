# Docker Compose

## Что это

**Docker Compose** — инструмент для управления несколькими контейнерами.

Вместо множества команд `docker run` — один файл `docker-compose.yml`.

---

## Проблема без Compose

Запуск трёх контейнеров вручную:

```bash
docker network create my-network

docker run -d --name db --network my-network \
  -e MYSQL_ROOT_PASSWORD=secret \
  -v db-data:/var/lib/mysql \
  mysql:8.0

docker run -d --name php --network my-network \
  -v ./html:/var/www/html \
  php:8.1-fpm

docker run -d --name nginx --network my-network \
  -p 80:80 \
  -v ./html:/var/www/html \
  -v ./nginx.conf:/etc/nginx/conf.d/default.conf \
  nginx
```

Сложно запомнить и легко ошибиться!

---

## Решение с Compose

Один файл `docker-compose.yml`:

```yaml
services:
  db:
    image: mysql:8.0
    environment:
      MYSQL_ROOT_PASSWORD: secret
    volumes:
      - db-data:/var/lib/mysql

  php:
    image: php:8.1-fpm
    volumes:
      - ./html:/var/www/html

  nginx:
    image: nginx
    ports:
      - "80:80"
    volumes:
      - ./html:/var/www/html
      - ./nginx.conf:/etc/nginx/conf.d/default.conf

volumes:
  db-data:
```

Одна команда:
```bash
docker-compose up -d
```

---

## Структура docker-compose.yml

```yaml
version: "3.8"           # Версия формата (можно опустить)

services:                 # Контейнеры
  service1:
    image: nginx
    # настройки...

  service2:
    image: mysql
    # настройки...

volumes:                  # Именованные тома
  data:

networks:                 # Сети (опционально)
  frontend:
  backend:
```

---

## Основные параметры сервиса

```yaml
services:
  web:
    # Образ
    image: nginx:1.25

    # Или сборка из Dockerfile
    build: ./path/to/dockerfile

    # Имя контейнера
    container_name: my-web

    # Порты: хост:контейнер
    ports:
      - "8080:80"
      - "443:443"

    # Переменные окружения
    environment:
      - DEBUG=true
      - DB_HOST=db
    # или
    environment:
      DEBUG: "true"
      DB_HOST: db

    # Файл с переменными
    env_file:
      - .env

    # Тома
    volumes:
      - ./html:/var/www/html          # bind mount
      - data:/var/lib/mysql           # named volume

    # Зависимости (запустить после)
    depends_on:
      - db

    # Перезапуск
    restart: unless-stopped
    # варианты: no, always, on-failure, unless-stopped

    # Сети
    networks:
      - frontend
      - backend

    # Команда
    command: nginx -g 'daemon off;'
```

---

## Основные команды

```bash
# Запустить все сервисы
docker-compose up

# В фоне
docker-compose up -d

# Пересобрать и запустить
docker-compose up -d --build

# Остановить
docker-compose stop

# Остановить и удалить контейнеры
docker-compose down

# Удалить вместе с томами
docker-compose down -v

# Логи
docker-compose logs

# Логи конкретного сервиса
docker-compose logs nginx

# Следить за логами
docker-compose logs -f

# Статус
docker-compose ps

# Выполнить команду в сервисе
docker-compose exec nginx bash

# Перезапустить сервис
docker-compose restart nginx
```

---

## Файл .env

Переменные можно вынести в файл `.env`:

```env
MYSQL_ROOT_PASSWORD=secret123
MYSQL_DATABASE=wordpress
PHP_VERSION=8.1
```

Использование в docker-compose.yml:

```yaml
services:
  db:
    image: mysql:8.0
    environment:
      MYSQL_ROOT_PASSWORD: ${MYSQL_ROOT_PASSWORD}
      MYSQL_DATABASE: ${MYSQL_DATABASE}

  php:
    image: php:${PHP_VERSION}-fpm
```

---

## Пример: LEMP-стек

```yaml
services:
  nginx:
    image: nginx:alpine
    ports:
      - "80:80"
    volumes:
      - ./html:/var/www/html
      - ./nginx/default.conf:/etc/nginx/conf.d/default.conf
    depends_on:
      - php
    networks:
      - app-network

  php:
    image: php:8.1-fpm-alpine
    volumes:
      - ./html:/var/www/html
    networks:
      - app-network

  mysql:
    image: mysql:8.0
    environment:
      MYSQL_ROOT_PASSWORD: root
      MYSQL_DATABASE: app
      MYSQL_USER: user
      MYSQL_PASSWORD: password
    volumes:
      - mysql-data:/var/lib/mysql
    networks:
      - app-network

volumes:
  mysql-data:

networks:
  app-network:
```

Конфиг Nginx (`nginx/default.conf`):

```nginx
server {
    listen 80;
    root /var/www/html;
    index index.php index.html;

    location / {
        try_files $uri $uri/ /index.php?$args;
    }

    location ~ \.php$ {
        fastcgi_split_path_info ^(.+\.php)(/.+)$;
        fastcgi_pass php:9000;
        fastcgi_index index.php;
        include fastcgi_params;
        fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
    }
}
```

---

## Несколько файлов Compose

```bash
# Основной файл
docker-compose.yml

# Переопределение для разработки
docker-compose.override.yml    # Подхватывается автоматически

# Для продакшена
docker-compose.prod.yml
docker-compose -f docker-compose.yml -f docker-compose.prod.yml up -d
```

---

## Практическое задание

1. **Создай папку проекта**
   ```bash
   mkdir ~/compose-test
   cd ~/compose-test
   ```

2. **Создай docker-compose.yml**
   ```yaml
   services:
     web:
       image: nginx:alpine
       ports:
         - "8080:80"
       volumes:
         - ./html:/usr/share/nginx/html
   ```

3. **Создай тестовую страницу**
   ```bash
   mkdir html
   echo "<h1>Docker Compose работает!</h1>" > html/index.html
   ```

4. **Запусти**
   ```bash
   docker-compose up -d
   ```

5. **Проверь** `http://localhost:8080`

6. **Останови**
   ```bash
   docker-compose down
   ```

---

## Чеклист

- [ ] Понимаю структуру docker-compose.yml
- [ ] Умею запускать `docker-compose up -d`
- [ ] Умею останавливать `docker-compose down`
- [ ] Умею смотреть логи `docker-compose logs`

---

**Следующий урок →** [04-wp-docker.md](04-wp-docker.md)
