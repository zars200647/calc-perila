# Установка Nginx

## Что такое Nginx

**Nginx** (читается "энджинкс") — веб-сервер.

Он принимает HTTP-запросы от браузеров и отдаёт файлы (HTML, CSS, JS, картинки).

```
Браузер  ──► HTTP запрос ──►  Nginx  ──► HTML файл
         ◄── HTTP ответ ◄──          ◄──
```

Также Nginx умеет:
- Проксировать запросы (reverse proxy)
- Балансировать нагрузку
- Кешировать
- Работать с SSL (HTTPS)

---

## Установка

Подключись к серверу и выполни:

```bash
# Обновить список пакетов
sudo apt update

# Установить Nginx
sudo apt install nginx -y

# Проверить статус
sudo systemctl status nginx
```

Должно показать `active (running)`.

---

## Проверка в браузере

Открой в браузере:
```
http://твой-ip-адрес
```

Или:
```
http://твой-домен.com
```

Должна появиться страница "Welcome to nginx!".

---

## Структура Nginx

```
/etc/nginx/                    # Главная папка конфигов
├── nginx.conf                 # Главный конфиг
├── sites-available/           # Доступные сайты
│   └── default                # Конфиг по умолчанию
├── sites-enabled/             # Включённые сайты (симлинки)
│   └── default -> ../sites-available/default
├── conf.d/                    # Дополнительные конфиги
└── snippets/                  # Сниппеты (куски конфигов)

/var/www/html/                 # Папка для файлов сайта
└── index.nginx-debian.html    # Стартовая страница
```

---

## Основные команды

```bash
# Статус
sudo systemctl status nginx

# Запустить
sudo systemctl start nginx

# Остановить
sudo systemctl stop nginx

# Перезапустить
sudo systemctl restart nginx

# Перезагрузить конфиг (без остановки)
sudo systemctl reload nginx

# Проверить синтаксис конфигов
sudo nginx -t
```

---

## Конфигурация сайта

### Создание папки для сайта

```bash
# Создать папку
sudo mkdir -p /var/www/mysite

# Создать тестовую страницу
sudo nano /var/www/mysite/index.html
```

Вставь HTML:
```html
<!DOCTYPE html>
<html>
<head>
    <title>Мой сайт</title>
</head>
<body>
    <h1>Привет! Nginx работает!</h1>
</body>
</html>
```

### Создание конфига сайта

```bash
sudo nano /etc/nginx/sites-available/mysite
```

Вставь:
```nginx
server {
    listen 80;
    listen [::]:80;

    server_name твой-домен.com www.твой-домен.com;

    root /var/www/mysite;
    index index.html index.htm;

    location / {
        try_files $uri $uri/ =404;
    }
}
```

### Включение сайта

```bash
# Создать симлинк в sites-enabled
sudo ln -s /etc/nginx/sites-available/mysite /etc/nginx/sites-enabled/

# Удалить дефолтный сайт (опционально)
sudo rm /etc/nginx/sites-enabled/default

# Проверить синтаксис
sudo nginx -t

# Перезагрузить Nginx
sudo systemctl reload nginx
```

---

## Права доступа

Nginx работает от пользователя `www-data`. Нужны правильные права:

```bash
# Установить владельца
sudo chown -R www-data:www-data /var/www/mysite

# Установить права
sudo chmod -R 755 /var/www/mysite
```

---

## Логи

```bash
# Логи доступа
sudo tail -f /var/log/nginx/access.log

# Логи ошибок
sudo tail -f /var/log/nginx/error.log

# Для конкретного сайта (если настроено)
sudo tail -f /var/log/nginx/mysite.access.log
```

---

## Разбор конфига

```nginx
server {
    # Слушать порт 80 (HTTP)
    listen 80;
    listen [::]:80;  # IPv6

    # Доменные имена
    server_name mysite.com www.mysite.com;

    # Корневая папка сайта
    root /var/www/mysite;

    # Файлы по умолчанию
    index index.html index.htm index.php;

    # Обработка запросов
    location / {
        # Искать файл, потом папку, потом 404
        try_files $uri $uri/ =404;
    }

    # Обработка PHP (если нужно)
    location ~ \.php$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/var/run/php/php8.1-fpm.sock;
    }

    # Запрет доступа к скрытым файлам
    location ~ /\. {
        deny all;
    }
}
```

---

## Несколько сайтов на одном сервере

Можно разместить много сайтов:

```bash
# Сайт 1
/etc/nginx/sites-available/site1.com
/var/www/site1.com/

# Сайт 2
/etc/nginx/sites-available/site2.com
/var/www/site2.com/

# Сайт 3
/etc/nginx/sites-available/site3.com
/var/www/site3.com/
```

Nginx определяет какой сайт отдать по заголовку `Host` в запросе.

---

## Практическое задание

1. **Установи Nginx**
   ```bash
   sudo apt update && sudo apt install nginx -y
   ```

2. **Проверь в браузере** по IP-адресу

3. **Создай папку и страницу**
   ```bash
   sudo mkdir -p /var/www/calculator
   sudo nano /var/www/calculator/index.html
   ```
   Вставь HTML калькулятора из предыдущих заданий.

4. **Создай конфиг сайта**
   ```bash
   sudo nano /etc/nginx/sites-available/calculator
   ```

5. **Включи сайт**
   ```bash
   sudo ln -s /etc/nginx/sites-available/calculator /etc/nginx/sites-enabled/
   sudo nginx -t
   sudo systemctl reload nginx
   ```

6. **Проверь** по домену или IP

---

## Чеклист

- [ ] Nginx установлен и запущен
- [ ] В браузере открывается страница по IP
- [ ] Создана папка `/var/www/mysite`
- [ ] Создан и включён конфиг сайта
- [ ] Сайт открывается по домену

---

**Следующий урок →** [04-ssl-letsencrypt.md](04-ssl-letsencrypt.md)
