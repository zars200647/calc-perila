# Быстрая настройка сервера

Пошаговая инструкция: от получения доступа до работающего LEMP за 30 минут.

> **Для кого:** Ты получил SSH-ключи к VPS и хочешь быстро настроить сервер.
> **Результат:** Работающий Nginx + PHP + MySQL + SSL.

---

## Что тебе дали

- IP-адрес сервера: `xxx.xxx.xxx.xxx`
- Логин: `root` (или другой пользователь)
- Пароль или SSH-ключ

---

## Шаг 1: Подключение по SSH

### Windows (PowerShell)
```bash
ssh root@xxx.xxx.xxx.xxx
```

### С ключом
```bash
ssh -i C:\path\to\key.pem root@xxx.xxx.xxx.xxx
```

### Если ошибка "Permission denied"
```bash
# Windows: скопируй ключ в папку .ssh
copy key.pem C:\Users\ВАШ_ЛОГИН\.ssh\

# Подключись снова
ssh -i ~/.ssh/key.pem root@xxx.xxx.xxx.xxx
```

---

## Шаг 2: Создание пользователя (если вошёл под root)

```bash
# Создаём пользователя
adduser developer
# Введи пароль и нажимай Enter на остальные вопросы

# Даём права sudo
usermod -aG sudo developer

# Копируем SSH-ключи для нового пользователя
mkdir -p /home/developer/.ssh
cp ~/.ssh/authorized_keys /home/developer/.ssh/
chown -R developer:developer /home/developer/.ssh
chmod 700 /home/developer/.ssh
chmod 600 /home/developer/.ssh/authorized_keys

# Выходим и подключаемся под новым пользователем
exit
```

```bash
ssh developer@xxx.xxx.xxx.xxx
```

---

## Шаг 3: Обновление системы

```bash
sudo apt update && sudo apt upgrade -y
```

---

## Шаг 4: Установка Nginx

```bash
# Установка
sudo apt install nginx -y

# Запуск и автозагрузка
sudo systemctl start nginx
sudo systemctl enable nginx

# Проверка
sudo systemctl status nginx
```

**Тест:** Открой в браузере `http://xxx.xxx.xxx.xxx` — должна быть страница Nginx.

---

## Шаг 5: Установка PHP

```bash
# Установка PHP и расширений для WordPress
sudo apt install php-fpm php-mysql php-curl php-gd php-mbstring php-xml php-zip php-imagick -y

# Проверка версии
php -v

# Проверка статуса
sudo systemctl status php8.3-fpm
# (версия может отличаться: php8.1-fpm, php8.2-fpm)
```

---

## Шаг 6: Установка MySQL

```bash
# Установка
sudo apt install mysql-server -y

# Запуск
sudo systemctl start mysql
sudo systemctl enable mysql

# Безопасная настройка
sudo mysql_secure_installation
# Отвечай: Y, задай пароль root, Y на все остальные вопросы
```

### Создание базы данных для WordPress

```bash
sudo mysql
```

В консоли MySQL:
```sql
CREATE DATABASE wordpress DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'wpuser'@'localhost' IDENTIFIED BY 'ТВОЙ_СЛОЖНЫЙ_ПАРОЛЬ';
GRANT ALL PRIVILEGES ON wordpress.* TO 'wpuser'@'localhost';
FLUSH PRIVILEGES;
EXIT;
```

> **Запомни:** База: `wordpress`, Пользователь: `wpuser`, Пароль: `ТВОЙ_СЛОЖНЫЙ_ПАРОЛЬ`

---

## Шаг 7: Настройка Nginx для сайта

```bash
# Создаём папку для сайта
sudo mkdir -p /var/www/calc-perila
sudo chown -R $USER:$USER /var/www/calc-perila

# Создаём конфиг
sudo nano /etc/nginx/sites-available/calc-perila
```

Вставь конфиг (замени `твой-домен.ru` на свой домен или IP):

```nginx
server {
    listen 80;
    server_name твой-домен.ru www.твой-домен.ru;
    root /var/www/calc-perila;
    index index.php index.html;

    location / {
        try_files $uri $uri/ /index.php?$args;
    }

    location ~ \.php$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/var/run/php/php8.3-fpm.sock;
        # Измени версию PHP если отличается
    }

    location ~ /\.ht {
        deny all;
    }

    client_max_body_size 64M;
}
```

Сохрани: `Ctrl+O`, `Enter`, `Ctrl+X`

```bash
# Активируем сайт
sudo ln -s /etc/nginx/sites-available/calc-perila /etc/nginx/sites-enabled/

# Удаляем дефолтный сайт
sudo rm /etc/nginx/sites-enabled/default

# Проверяем конфиг
sudo nginx -t

# Перезагружаем
sudo systemctl reload nginx
```

---

## Шаг 8: Установка SSL (Let's Encrypt)

```bash
# Установка Certbot
sudo apt install certbot python3-certbot-nginx -y

# Получение сертификата (замени домен)
sudo certbot --nginx -d твой-домен.ru -d www.твой-домен.ru
# Введи email, согласись с условиями (Y), выбери редирект (2)

# Проверка автообновления
sudo certbot renew --dry-run
```

**Тест:** Открой `https://твой-домен.ru` — должен быть замочек.

---

## Шаг 9: Настройка файрвола

```bash
# Установка UFW
sudo apt install ufw -y

# Разрешаем SSH (ВАЖНО! Иначе потеряешь доступ)
sudo ufw allow OpenSSH

# Разрешаем Nginx
sudo ufw allow 'Nginx Full'

# Включаем файрвол
sudo ufw enable
# Нажми Y

# Проверка
sudo ufw status
```

---

## Шаг 10: Проверка тестовой страницы

```bash
# Создаём тестовый файл
echo "<?php phpinfo(); ?>" | sudo tee /var/www/calc-perila/index.php
```

Открой `https://твой-домен.ru` — должна быть страница с информацией о PHP.

---

## Чеклист готовности

- [ ] SSH подключение работает
- [ ] Создан пользователь (не root)
- [ ] Nginx установлен и работает
- [ ] PHP установлен и работает
- [ ] MySQL установлен, создана БД
- [ ] SSL сертификат получен
- [ ] Файрвол настроен
- [ ] Тестовая страница открывается по HTTPS

---

## Быстрые команды для копирования

### Всё в одном (после подключения)

```bash
# Обновление системы
sudo apt update && sudo apt upgrade -y

# Установка LEMP
sudo apt install nginx php-fpm php-mysql php-curl php-gd php-mbstring php-xml php-zip php-imagick mysql-server certbot python3-certbot-nginx ufw -y

# Запуск сервисов
sudo systemctl enable --now nginx mysql php8.3-fpm

# Файрвол
sudo ufw allow OpenSSH && sudo ufw allow 'Nginx Full' && sudo ufw --force enable
```

---

## Что дальше

1. **Изучи детали** — прочитай отдельные уроки для понимания
2. **Установи WordPress** — [../04-wordpress/01-wp-install.md](../04-wordpress/01-wp-install.md)
3. **Или используй скрипт** — [scripts/setup-server.sh](scripts/setup-server.sh)

---

## Если что-то пошло не так

### Nginx не запускается
```bash
sudo nginx -t  # Покажет ошибку в конфиге
sudo journalctl -xe  # Подробные логи
```

### PHP не работает
```bash
sudo systemctl status php8.3-fpm
# Проверь версию PHP и путь в конфиге Nginx
```

### MySQL не пускает
```bash
sudo mysql  # Если работает — значит проблема с паролем пользователя
```

### SSL не получить
- Убедись что домен направлен на IP сервера (DNS)
- Порт 80 открыт в файрволе

---

**Детальные уроки →** [00-linux-basics.md](00-linux-basics.md)
