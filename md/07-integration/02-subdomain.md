# Работа с поддоменами

## Настройка DNS

```
Тип: A
Имя: calc
Адрес: 185.123.45.67

Результат: calc.mysite.ru → 185.123.45.67
```

---

## Nginx конфиг для поддомена

```nginx
server {
    listen 443 ssl;
    server_name calc.mysite.ru;

    ssl_certificate /etc/letsencrypt/live/calc.mysite.ru/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/calc.mysite.ru/privkey.pem;

    root /var/www/calculator;
    index index.php;

    location / {
        try_files $uri $uri/ /index.php?$args;
    }

    location ~ \.php$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/var/run/php/php8.1-fpm.sock;
    }
}
```

---

## SSL для поддомена

```bash
sudo certbot --nginx -d calc.mysite.ru
```

Или wildcard сертификат:
```bash
sudo certbot certonly --manual --preferred-challenges dns -d *.mysite.ru
```

---

**Следующий урок →** [03-deploy.md](03-deploy.md)
