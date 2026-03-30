# Деплой на сервер

## Способы деплоя

1. **FTP/SFTP** — вручную загрузить файлы
2. **Git** — pull с сервера
3. **rsync** — синхронизация папок
4. **CI/CD** — автоматический деплой

---

## Деплой через Git

### На сервере

```bash
cd /var/www
git clone git@github.com:user/calculator.git mysite
cd mysite
git pull origin main
```

### Скрипт обновления

```bash
#!/bin/bash
cd /var/www/mysite
git pull origin main
composer install --no-dev
npm run build
sudo systemctl reload nginx
```

---

## Деплой через rsync

```bash
rsync -avz --delete \
    --exclude 'node_modules' \
    --exclude '.git' \
    --exclude 'wp-config.php' \
    ./wp-content/ \
    user@server:/var/www/mysite/wp-content/
```

---

## Чеклист деплоя

- [ ] Бэкап базы данных
- [ ] Бэкап файлов
- [ ] Загрузить новые файлы
- [ ] Обновить зависимости (composer)
- [ ] Проверить права доступа
- [ ] Очистить кеш
- [ ] Проверить работу сайта

---

**Блок 07-integration завершён!**

**Следующий блок →** [../08-advanced/](../08-advanced/)
