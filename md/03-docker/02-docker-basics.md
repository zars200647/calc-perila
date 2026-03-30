# Основные команды Docker

## Работа с образами

### Поиск образов

```bash
# Поиск на Docker Hub
docker search nginx
docker search wordpress
```

Docker Hub (https://hub.docker.com) — главный репозиторий образов.

### Скачивание образа

```bash
docker pull nginx
docker pull nginx:1.25        # Конкретная версия
docker pull mysql:8.0
docker pull php:8.1-fpm
```

### Список локальных образов

```bash
docker images
# или
docker image ls
```

### Удаление образа

```bash
docker rmi nginx
docker rmi nginx:1.25
docker image rm nginx
```

---

## Работа с контейнерами

### Запуск контейнера

```bash
# Простой запуск
docker run nginx

# В фоне (detached)
docker run -d nginx

# С именем
docker run -d --name my-nginx nginx

# С пробросом порта
docker run -d -p 8080:80 nginx

# С переменными окружения
docker run -d -e MYSQL_ROOT_PASSWORD=secret mysql

# С томом (volume)
docker run -d -v /local/path:/container/path nginx

# Всё вместе
docker run -d \
  --name my-nginx \
  -p 8080:80 \
  -v $(pwd)/html:/usr/share/nginx/html \
  nginx
```

### Список контейнеров

```bash
# Запущенные
docker ps

# Все (включая остановленные)
docker ps -a
```

### Управление контейнерами

```bash
# Остановить
docker stop my-nginx

# Запустить остановленный
docker start my-nginx

# Перезапустить
docker restart my-nginx

# Удалить (должен быть остановлен)
docker rm my-nginx

# Принудительно удалить
docker rm -f my-nginx
```

### Логи контейнера

```bash
# Все логи
docker logs my-nginx

# Последние 100 строк
docker logs --tail 100 my-nginx

# Следить в реальном времени
docker logs -f my-nginx
```

### Выполнение команд внутри контейнера

```bash
# Одноразовая команда
docker exec my-nginx ls /etc/nginx

# Интерактивный терминал
docker exec -it my-nginx bash
# или
docker exec -it my-nginx sh
```

Внутри контейнера:
```bash
# Смотри файлы, выполняй команды
ls
cat /etc/nginx/nginx.conf
exit  # Выйти
```

---

## Тома (Volumes)

Тома сохраняют данные после удаления контейнера.

### Два способа

**1. Bind mount — связь с папкой на хосте:**
```bash
docker run -v /путь/на/хосте:/путь/в/контейнере nginx
docker run -v $(pwd)/html:/usr/share/nginx/html nginx
```

**2. Named volume — управляемый Docker:**
```bash
docker volume create my-data
docker run -v my-data:/var/lib/mysql mysql
```

### Управление томами

```bash
# Список томов
docker volume ls

# Создать том
docker volume create my-data

# Информация о томе
docker volume inspect my-data

# Удалить том
docker volume rm my-data

# Удалить неиспользуемые тома
docker volume prune
```

---

## Сети (Networks)

Контейнеры могут общаться друг с другом через сети.

```bash
# Список сетей
docker network ls

# Создать сеть
docker network create my-network

# Запустить контейнер в сети
docker run -d --network my-network --name web nginx
docker run -d --network my-network --name db mysql

# Теперь контейнер web может обращаться к db по имени
# curl http://db:3306
```

---

## Практический пример

Запустим связку Nginx + PHP:

### Шаг 1: Создай сеть

```bash
docker network create web-network
```

### Шаг 2: Создай папку для файлов

```bash
mkdir -p ~/docker-test/html
echo "<?php phpinfo();" > ~/docker-test/html/index.php
```

### Шаг 3: Запусти PHP-FPM

```bash
docker run -d \
  --name php \
  --network web-network \
  -v ~/docker-test/html:/var/www/html \
  php:8.1-fpm
```

### Шаг 4: Создай конфиг Nginx

```bash
mkdir -p ~/docker-test/nginx
```

Создай файл `~/docker-test/nginx/default.conf`:
```nginx
server {
    listen 80;
    root /var/www/html;
    index index.php index.html;

    location ~ \.php$ {
        fastcgi_pass php:9000;
        fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
        include fastcgi_params;
    }
}
```

### Шаг 5: Запусти Nginx

```bash
docker run -d \
  --name nginx \
  --network web-network \
  -p 8080:80 \
  -v ~/docker-test/html:/var/www/html \
  -v ~/docker-test/nginx/default.conf:/etc/nginx/conf.d/default.conf \
  nginx
```

### Шаг 6: Проверь

Открой `http://localhost:8080` — должна появиться страница phpinfo().

### Шаг 7: Очистка

```bash
docker stop nginx php
docker rm nginx php
docker network rm web-network
```

---

## Полезные команды

```bash
# Информация о контейнере
docker inspect my-nginx

# Статистика ресурсов
docker stats

# Скопировать файл в контейнер
docker cp file.txt my-nginx:/tmp/

# Скопировать из контейнера
docker cp my-nginx:/etc/nginx/nginx.conf ./

# Очистить всё неиспользуемое
docker system prune -a

# Место на диске
docker system df
```

---

## Чеклист команд

Запомни основные:

| Действие | Команда |
|----------|---------|
| Скачать образ | `docker pull image` |
| Запустить | `docker run -d image` |
| Список контейнеров | `docker ps` |
| Остановить | `docker stop name` |
| Удалить | `docker rm name` |
| Логи | `docker logs name` |
| Войти внутрь | `docker exec -it name bash` |

---

**Следующий урок →** [03-docker-compose.md](03-docker-compose.md)
