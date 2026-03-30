# Установка PHP

## Что такое PHP

**PHP** — язык программирования для веб-разработки.

Работает на сервере:
```
Браузер ──► Nginx ──► PHP ──► База данных
                │           │
                └───────────┘
                  HTML ответ
```

WordPress написан на PHP, поэтому нам нужен PHP.

---

## Установка PHP-FPM

**PHP-FPM** (FastCGI Process Manager) — PHP для работы с Nginx.

```bash
# Обновить список пакетов
sudo apt update

# Установить PHP и необходимые модули
sudo apt install php-fpm php-mysql php-curl php-gd php-mbstring php-xml php-zip php-imagick -y
```

### Проверка версии

```bash
php -v
# PHP 8.1.x (cli) ...
```

### Проверка статуса

```bash
sudo systemctl status php8.1-fpm
# Или для другой версии: php8.2-fpm, php8.3-fpm
```

---

## Список установленных модулей

```bash
php -m
```

Основные модули для WordPress:
- `curl` — HTTP-запросы
- `gd` / `imagick` — работа с изображениями
- `mbstring` — многобайтовые строки (UTF-8)
- `mysql` / `mysqli` — работа с MySQL
- `xml` — парсинг XML
- `zip` — архивы

---

## Настройка Nginx для PHP

Отредактируй конфиг сайта:

```bash
sudo nano /etc/nginx/sites-available/mysite
```

Добавь обработку PHP:

```nginx
server {
    listen 80;
    server_name твой-домен.com;

    root /var/www/mysite;
    index index.php index.html index.htm;

    location / {
        try_files $uri $uri/ /index.php?$args;
    }

    # Обработка PHP
    location ~ \.php$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/var/run/php/php8.1-fpm.sock;
        fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
        include fastcgi_params;
    }

    # Запрет доступа к скрытым файлам
    location ~ /\. {
        deny all;
    }
}
```

> Замени `php8.1-fpm.sock` на свою версию PHP!

### Проверка и перезагрузка

```bash
sudo nginx -t
sudo systemctl reload nginx
```

---

## Проверка PHP

Создай тестовый файл:

```bash
sudo nano /var/www/mysite/info.php
```

Содержимое:
```php
<?php
phpinfo();
```

Открой в браузере:
```
http://твой-домен.com/info.php
```

Должна появиться страница с информацией о PHP.

> ⚠️ После проверки УДАЛИ этот файл! Он раскрывает информацию о сервере.

```bash
sudo rm /var/www/mysite/info.php
```

---

## Настройка PHP

Главный конфиг PHP-FPM:
```
/etc/php/8.1/fpm/php.ini
```

### Важные параметры

```bash
sudo nano /etc/php/8.1/fpm/php.ini
```

Найди и измени (Ctrl+W для поиска в nano):

```ini
; Максимальный размер загружаемого файла
upload_max_filesize = 64M

; Максимальный размер POST-запроса
post_max_size = 64M

; Лимит памяти
memory_limit = 256M

; Максимальное время выполнения скрипта
max_execution_time = 300

; Временная зона
date.timezone = Europe/Moscow
```

### Применение изменений

```bash
sudo systemctl restart php8.1-fpm
```

---

## Настройка пула PHP-FPM

```bash
sudo nano /etc/php/8.1/fpm/pool.d/www.conf
```

Основные параметры:

```ini
; Пользователь от которого работает PHP
user = www-data
group = www-data

; Сокет для связи с Nginx
listen = /run/php/php8.1-fpm.sock

; Управление процессами
pm = dynamic
pm.max_children = 5
pm.start_servers = 2
pm.min_spare_servers = 1
pm.max_spare_servers = 3
```

---

## Логи PHP

```bash
# Логи ошибок PHP-FPM
sudo tail -f /var/log/php8.1-fpm.log

# Логи в Nginx (если PHP падает)
sudo tail -f /var/log/nginx/error.log
```

### Включение логов ошибок в php.ini

```ini
; Показывать ошибки (только для разработки!)
display_errors = On
error_reporting = E_ALL

; Логировать ошибки
log_errors = On
error_log = /var/log/php_errors.log
```

> ⚠️ На продакшене `display_errors = Off`!

---

## Установка Composer (менеджер пакетов)

**Composer** — менеджер зависимостей для PHP.

```bash
# Скачать установщик
curl -sS https://getcomposer.org/installer | php

# Переместить в системную папку
sudo mv composer.phar /usr/local/bin/composer

# Проверить
composer --version
```

---

## Практическое задание

1. **Установи PHP-FPM**
   ```bash
   sudo apt install php-fpm php-mysql php-curl php-gd php-mbstring php-xml php-zip -y
   ```

2. **Проверь версию**
   ```bash
   php -v
   ```

3. **Настрой Nginx для PHP**
   - Добавь блок `location ~ \.php$`

4. **Создай тестовый файл info.php**

5. **Проверь в браузере**

6. **Удали info.php**

7. **Настрой php.ini**
   - `upload_max_filesize = 64M`
   - `post_max_size = 64M`
   - `memory_limit = 256M`

---

## Чеклист

- [ ] PHP-FPM установлен и запущен
- [ ] Nginx настроен для обработки PHP
- [ ] phpinfo() работает (и удалён после проверки)
- [ ] php.ini настроен (upload, memory)
- [ ] Composer установлен

---

**Следующий урок →** [06-mysql-install.md](06-mysql-install.md)
