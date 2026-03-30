# SSL-сертификат (Let's Encrypt)

## Что такое SSL/HTTPS

**SSL** (Secure Sockets Layer) — шифрование соединения между браузером и сервером.

```
HTTP:   http://site.com   — данные передаются открыто 🔓
HTTPS:  https://site.com  — данные зашифрованы 🔒
```

Зачем нужен HTTPS:
- Защита данных пользователей (пароли, личная информация)
- Браузеры помечают HTTP-сайты как "небезопасные"
- SEO: Google повышает сайты с HTTPS
- Обязателен для форм, платежей, авторизации

---

## Let's Encrypt

**Let's Encrypt** — бесплатные SSL-сертификаты.

- Полностью бесплатно
- Автоматическое продление
- Признаётся всеми браузерами

---

## Установка Certbot

**Certbot** — программа для получения сертификатов Let's Encrypt.

```bash
# Установить Certbot и плагин для Nginx
sudo apt update
sudo apt install certbot python3-certbot-nginx -y
```

---

## Получение сертификата

### Требования

Перед получением сертификата:
- [ ] Nginx установлен и работает
- [ ] Домен привязан к IP сервера (DNS настроен)
- [ ] Сайт открывается по HTTP

### Получение

```bash
sudo certbot --nginx -d твой-домен.com -d www.твой-домен.com
```

Certbot спросит:
1. **Email** — для уведомлений об истечении
2. **Согласие с условиями** — `Y`
3. **Подписка на рассылку** — можно `N`
4. **Редирект HTTP→HTTPS** — выбери `2` (Redirect)

---

## Что делает Certbot

1. Проверяет что домен указывает на этот сервер
2. Получает сертификат от Let's Encrypt
3. Автоматически изменяет конфиг Nginx
4. Настраивает редирект HTTP → HTTPS

После успешного получения:
```
Congratulations! Your certificate and chain have been saved at:
/etc/letsencrypt/live/твой-домен.com/fullchain.pem
```

---

## Проверка

Открой в браузере:
```
https://твой-домен.com
```

Должен быть замочек 🔒 в адресной строке.

### Проверка редиректа

```bash
curl -I http://твой-домен.com
```

Должно быть `301 Moved Permanently` и `Location: https://...`

---

## Как выглядит конфиг после Certbot

Certbot добавляет в конфиг:

```nginx
server {
    listen 80;
    server_name твой-домен.com www.твой-домен.com;

    # Редирект на HTTPS
    return 301 https://$host$request_uri;
}

server {
    listen 443 ssl;
    server_name твой-домен.com www.твой-домен.com;

    # Сертификаты
    ssl_certificate /etc/letsencrypt/live/твой-домен.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/твой-домен.com/privkey.pem;
    include /etc/letsencrypt/options-ssl-nginx.conf;
    ssl_dhparam /etc/letsencrypt/ssl-dhparams.pem;

    root /var/www/mysite;
    index index.html;

    location / {
        try_files $uri $uri/ =404;
    }
}
```

---

## Автоматическое продление

Сертификаты Let's Encrypt действуют 90 дней.

Certbot автоматически продлевает их через systemd timer:

```bash
# Проверить таймер
sudo systemctl status certbot.timer

# Тест продления (без реального продления)
sudo certbot renew --dry-run
```

Если тест успешен — всё настроено правильно.

---

## Ручное продление

Если нужно продлить вручную:

```bash
sudo certbot renew
```

После продления перезагрузи Nginx:
```bash
sudo systemctl reload nginx
```

---

## Удаление сертификата

Если нужно удалить:

```bash
sudo certbot delete --cert-name твой-домен.com
```

---

## Получение сертификата вручную

Если автоматический способ не работает:

```bash
# Только получить сертификат (без изменения Nginx)
sudo certbot certonly --nginx -d твой-домен.com
```

Затем вручную добавь в конфиг Nginx:

```nginx
server {
    listen 443 ssl;
    server_name твой-домен.com;

    ssl_certificate /etc/letsencrypt/live/твой-домен.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/твой-домен.com/privkey.pem;

    # остальные настройки...
}
```

---

## Частые проблемы

### "Challenge failed"

DNS ещё не обновился. Подожди 10-30 минут.

Проверь DNS:
```bash
dig твой-домен.com +short
```

Должен показать IP твоего сервера.

### "Too many requests"

Let's Encrypt имеет лимиты (5 сертификатов на домен в неделю).

Для тестов используй staging-сервер:
```bash
sudo certbot --nginx --staging -d твой-домен.com
```

### Порт 80 закрыт

Certbot нужен открытый порт 80 для проверки.

```bash
# Проверь файрвол
sudo ufw status

# Открой порт
sudo ufw allow 80
sudo ufw allow 443
```

---

## Проверка SSL онлайн

После настройки проверь качество SSL:

https://www.ssllabs.com/ssltest/

Введи свой домен — покажет оценку (A, B, C...) и проблемы.

---

## Практическое задание

1. **Убедись что домен работает**
   ```bash
   curl http://твой-домен.com
   ```

2. **Установи Certbot**
   ```bash
   sudo apt install certbot python3-certbot-nginx -y
   ```

3. **Получи сертификат**
   ```bash
   sudo certbot --nginx -d твой-домен.com
   ```

4. **Проверь HTTPS в браузере**

5. **Проверь автопродление**
   ```bash
   sudo certbot renew --dry-run
   ```

---

## Чеклист

- [ ] Certbot установлен
- [ ] Сертификат получен
- [ ] Сайт открывается по HTTPS
- [ ] HTTP редиректит на HTTPS
- [ ] Автопродление работает (`--dry-run` успешен)

---

**Следующий урок →** [05-php-install.md](05-php-install.md)
