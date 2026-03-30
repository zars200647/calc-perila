# Nginx Reverse Proxy

## Что такое Reverse Proxy

Nginx принимает запросы и перенаправляет их на другой сервер.

```
Пользователь → main-site.ru/calc/ → Nginx → calc-server/
```

---

## Конфигурация

```nginx
server {
    listen 443 ssl;
    server_name main-site.ru;

    # Основной сайт
    location / {
        root /var/www/main-site;
        index index.html;
    }

    # Проксирование калькулятора
    location /calc/ {
        proxy_pass http://calc-server.local/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

---

## Проксирование на localhost (Docker)

```nginx
location /calc/ {
    proxy_pass http://127.0.0.1:8080/;
    proxy_http_version 1.1;
    proxy_set_header Upgrade $http_upgrade;
    proxy_set_header Connection "upgrade";
}
```

---

**Следующий урок →** [01-cors.md](01-cors.md)
