# Задание: Полная настройка LEMP

## Цель

Настроить полноценный веб-сервер (LEMP-стек).

---

## LEMP = Linux + Nginx + MySQL + PHP

---

## Шаги выполнения

### 1. Обнови систему

```bash
sudo apt update && sudo apt upgrade -y
```

### 2. Установи Nginx

```bash
sudo apt install nginx -y
sudo systemctl status nginx
```

Проверь: `http://твой-ip` в браузере.

### 3. Установи PHP

```bash
sudo apt install php-fpm php-mysql php-curl php-gd php-mbstring php-xml php-zip -y
php -v
```

### 4. Настрой Nginx для PHP

Создай конфиг сайта:
```bash
sudo nano /etc/nginx/sites-available/mysite
```

```nginx
server {
    listen 80;
    server_name твой-домен.com;
    root /var/www/mysite;
    index index.php index.html;

    location / {
        try_files $uri $uri/ /index.php?$args;
    }

    location ~ \.php$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/var/run/php/php8.1-fpm.sock;
    }
}
```

```bash
sudo mkdir -p /var/www/mysite
sudo ln -s /etc/nginx/sites-available/mysite /etc/nginx/sites-enabled/
sudo rm /etc/nginx/sites-enabled/default
sudo nginx -t
sudo systemctl reload nginx
```

### 5. Установи MySQL

```bash
sudo apt install mysql-server -y
sudo mysql_secure_installation
```

### 6. Создай базу данных

```bash
sudo mysql
```

```sql
CREATE DATABASE wordpress CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'wp_user'@'localhost' IDENTIFIED BY 'надёжный_пароль';
GRANT ALL PRIVILEGES ON wordpress.* TO 'wp_user'@'localhost';
FLUSH PRIVILEGES;
exit;
```

### 7. Получи SSL-сертификат

```bash
sudo apt install certbot python3-certbot-nginx -y
sudo certbot --nginx -d твой-домен.com
```

### 8. Настрой файрвол

```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow ssh
sudo ufw allow 'Nginx Full'
sudo ufw enable
```

### 9. Проверь всё

- [ ] `http://твой-домен.com` → редирект на HTTPS
- [ ] `https://твой-домен.com` → работает
- [ ] PHP-файлы выполняются
- [ ] MySQL принимает подключения

---

## Тестовый PHP-файл

```bash
sudo nano /var/www/mysite/test.php
```

```php
<?php
echo "PHP работает!<br>";

$conn = new mysqli('localhost', 'wp_user', 'надёжный_пароль', 'wordpress');
if ($conn->connect_error) {
    die('MySQL ошибка: ' . $conn->connect_error);
}
echo "MySQL подключён!";
$conn->close();
```

Открой `https://твой-домен.com/test.php`

**После проверки удали файл!**
```bash
sudo rm /var/www/mysite/test.php
```

---

## Чеклист

- [ ] Linux обновлён
- [ ] Nginx установлен и работает
- [ ] PHP установлен (версия 8.x)
- [ ] MySQL установлен и защищён
- [ ] База `wordpress` создана
- [ ] Пользователь `wp_user` создан
- [ ] SSL-сертификат получен
- [ ] UFW настроен
- [ ] Тестовый PHP работает

---

## Итог

Сервер готов для установки WordPress!

Данные для записи:
- Домен: _______________
- Путь к сайту: /var/www/mysite
- База данных: wordpress
- Пользователь БД: wp_user
- Пароль БД: _______________
