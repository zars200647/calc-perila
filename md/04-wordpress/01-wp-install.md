# Установка WordPress на сервер

## Два способа работы

1. **Локально в Docker** — для разработки (уже настроили)
2. **На VPS-сервере** — для продакшена

В этом уроке — установка на реальный сервер.

---

## Требования

- VPS с настроенным LEMP (Nginx, PHP, MySQL)
- Домен, привязанный к серверу
- SSL-сертификат

Если ещё не настроено — вернись к блоку 02-server.

---

## Шаг 1: Подготовка базы данных

Подключись к MySQL:

```bash
sudo mysql
```

Создай базу и пользователя:

```sql
CREATE DATABASE wordpress CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'wp_user'@'localhost' IDENTIFIED BY 'надёжный_пароль_123';
GRANT ALL PRIVILEGES ON wordpress.* TO 'wp_user'@'localhost';
FLUSH PRIVILEGES;
exit;
```

**Запиши данные:**
- База: `wordpress`
- Пользователь: `wp_user`
- Пароль: `надёжный_пароль_123`

---

## Шаг 2: Скачивание WordPress

```bash
cd /var/www

# Скачать последнюю версию
wget https://wordpress.org/latest.tar.gz

# Распаковать
tar -xzf latest.tar.gz

# Переименовать папку
mv wordpress mysite

# Удалить архив
rm latest.tar.gz

# Установить права
sudo chown -R www-data:www-data /var/www/mysite
sudo chmod -R 755 /var/www/mysite
```

---

## Шаг 3: Конфигурация Nginx

```bash
sudo nano /etc/nginx/sites-available/mysite
```

```nginx
server {
    listen 80;
    listen [::]:80;
    server_name твой-домен.com www.твой-домен.com;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    listen [::]:443 ssl http2;

    server_name твой-домен.com www.твой-домен.com;
    root /var/www/mysite;
    index index.php index.html;

    # SSL (от Certbot)
    ssl_certificate /etc/letsencrypt/live/твой-домен.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/твой-домен.com/privkey.pem;

    # Лимит загрузки
    client_max_body_size 64M;

    # Основной location
    location / {
        try_files $uri $uri/ /index.php?$args;
    }

    # PHP
    location ~ \.php$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/var/run/php/php8.1-fpm.sock;
        fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
    }

    # Запрет доступа к скрытым файлам
    location ~ /\. {
        deny all;
    }

    # Запрет доступа к wp-config.php
    location ~ /wp-config\.php {
        deny all;
    }

    # Кеширование статики
    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg|woff|woff2)$ {
        expires 30d;
        add_header Cache-Control "public, immutable";
    }
}
```

Применить:

```bash
sudo ln -s /etc/nginx/sites-available/mysite /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx
```

---

## Шаг 4: Веб-установка

1. Открой `https://твой-домен.com`
2. Выбери язык → Русский
3. Нажми "Вперёд!"
4. Заполни данные:
   - Имя базы данных: `wordpress`
   - Имя пользователя: `wp_user`
   - Пароль: `надёжный_пароль_123`
   - Сервер базы данных: `localhost`
   - Префикс таблиц: `wp_` (можно изменить для безопасности)
5. Нажми "Отправить"
6. Нажми "Запустить установку"
7. Заполни информацию о сайте:
   - Название: Калькулятор перил
   - Имя пользователя: admin (лучше другое для безопасности)
   - Пароль: (создай надёжный!)
   - Email: твой@email.com
8. Нажми "Установить WordPress"

---

## Шаг 5: Безопасность

### Удали readme.html

```bash
rm /var/www/mysite/readme.html
```

### Защити wp-config.php

```bash
chmod 600 /var/www/mysite/wp-config.php
```

### Добавь в wp-config.php

```bash
nano /var/www/mysite/wp-config.php
```

```php
// Отключить редактор файлов в админке
define('DISALLOW_FILE_EDIT', true);

// Ограничить ревизии записей
define('WP_POST_REVISIONS', 5);

// Автоочистка корзины (дней)
define('EMPTY_TRASH_DAYS', 7);
```

### Измени URL входа (плагин)

Установи плагин "WPS Hide Login" для изменения /wp-admin.

---

## Шаг 6: Базовая настройка

В админке:

1. **Настройки → Общие**
   - Название сайта
   - Краткое описание
   - Часовой пояс

2. **Настройки → Постоянные ссылки**
   - Выбери "Название записи" (`/%postname%/`)
   - Сохрани

3. **Настройки → Чтение**
   - На главной: Статическую страницу (когда создашь)

4. **Настройки → Обсуждение**
   - Отключи комментарии если не нужны

---

## Рекомендуемые плагины

| Плагин | Назначение |
|--------|------------|
| Yoast SEO | SEO-оптимизация |
| WP Super Cache | Кеширование |
| Wordfence | Безопасность |
| UpdraftPlus | Бэкапы |
| WPS Hide Login | Скрыть wp-admin |

---

## Бэкап

### Файлы

```bash
tar -czf /home/user/backup-files.tar.gz /var/www/mysite
```

### База данных

```bash
mysqldump -u wp_user -p wordpress > /home/user/backup-db.sql
```

### Автоматический бэкап (cron)

```bash
crontab -e
```

```
# Каждый день в 3:00
0 3 * * * tar -czf /home/user/backups/files-$(date +\%Y\%m\%d).tar.gz /var/www/mysite
0 3 * * * mysqldump -u wp_user -pпароль wordpress > /home/user/backups/db-$(date +\%Y\%m\%d).sql
```

---

## Обновления

### Через админку

Админка показывает доступные обновления.

### Через WP-CLI

```bash
# Установить WP-CLI
curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
chmod +x wp-cli.phar
sudo mv wp-cli.phar /usr/local/bin/wp

# Обновить ядро
cd /var/www/mysite
sudo -u www-data wp core update

# Обновить плагины
sudo -u www-data wp plugin update --all

# Обновить темы
sudo -u www-data wp theme update --all
```

---

## Чеклист

- [ ] WordPress скачан и распакован
- [ ] База данных создана
- [ ] Nginx настроен
- [ ] Установка через веб-интерфейс завершена
- [ ] SSL работает (https)
- [ ] Постоянные ссылки настроены
- [ ] Базовая безопасность настроена

---

**Следующий урок →** [02-wp-structure.md](02-wp-structure.md)
