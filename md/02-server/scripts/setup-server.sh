#!/bin/bash

#######################################
# Скрипт автоматической настройки LEMP
# Для Ubuntu 22.04 / 24.04
#######################################

set -e  # Остановка при ошибке

# Цвета для вывода
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Настройка сервера для калькулятора   ${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

# Проверка root
if [ "$EUID" -ne 0 ]; then
    echo -e "${RED}Запусти скрипт с sudo: sudo bash setup-server.sh${NC}"
    exit 1
fi

# Запрос данных
read -p "Введи домен (например: calc.example.ru): " DOMAIN
read -p "Введи email для SSL: " EMAIL
read -p "Введи имя пользователя БД [wpuser]: " DB_USER
DB_USER=${DB_USER:-wpuser}
read -p "Введи имя базы данных [wordpress]: " DB_NAME
DB_NAME=${DB_NAME:-wordpress}
read -sp "Введи пароль для БД: " DB_PASS
echo ""

if [ -z "$DOMAIN" ] || [ -z "$EMAIL" ] || [ -z "$DB_PASS" ]; then
    echo -e "${RED}Все поля обязательны!${NC}"
    exit 1
fi

echo ""
echo -e "${YELLOW}Начинаю установку...${NC}"
echo ""

#######################################
# 1. Обновление системы
#######################################
echo -e "${GREEN}[1/8] Обновление системы...${NC}"
apt update && apt upgrade -y

#######################################
# 2. Установка пакетов
#######################################
echo -e "${GREEN}[2/8] Установка Nginx, PHP, MySQL...${NC}"
apt install -y nginx \
    php-fpm php-mysql php-curl php-gd php-mbstring php-xml php-zip php-imagick \
    mysql-server \
    certbot python3-certbot-nginx \
    ufw

# Определяем версию PHP
PHP_VERSION=$(php -r "echo PHP_MAJOR_VERSION.'.'.PHP_MINOR_VERSION;")
echo -e "${GREEN}Версия PHP: ${PHP_VERSION}${NC}"

#######################################
# 3. Запуск сервисов
#######################################
echo -e "${GREEN}[3/8] Запуск сервисов...${NC}"
systemctl enable --now nginx
systemctl enable --now mysql
systemctl enable --now php${PHP_VERSION}-fpm

#######################################
# 4. Настройка MySQL
#######################################
echo -e "${GREEN}[4/8] Настройка базы данных...${NC}"
mysql -e "CREATE DATABASE IF NOT EXISTS ${DB_NAME} DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
mysql -e "CREATE USER IF NOT EXISTS '${DB_USER}'@'localhost' IDENTIFIED BY '${DB_PASS}';"
mysql -e "GRANT ALL PRIVILEGES ON ${DB_NAME}.* TO '${DB_USER}'@'localhost';"
mysql -e "FLUSH PRIVILEGES;"

#######################################
# 5. Создание папки сайта
#######################################
echo -e "${GREEN}[5/8] Создание папки сайта...${NC}"
mkdir -p /var/www/${DOMAIN}
chown -R www-data:www-data /var/www/${DOMAIN}

# Тестовая страница
cat > /var/www/${DOMAIN}/index.php << 'PHPEOF'
<?php
echo "<h1>Сервер настроен!</h1>";
echo "<p>PHP работает. Версия: " . phpversion() . "</p>";
echo "<p>Теперь можно устанавливать WordPress.</p>";
?>
PHPEOF

#######################################
# 6. Настройка Nginx
#######################################
echo -e "${GREEN}[6/8] Настройка Nginx...${NC}"
cat > /etc/nginx/sites-available/${DOMAIN} << NGINXEOF
server {
    listen 80;
    server_name ${DOMAIN} www.${DOMAIN};
    root /var/www/${DOMAIN};
    index index.php index.html;

    location / {
        try_files \$uri \$uri/ /index.php?\$args;
    }

    location ~ \.php$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/var/run/php/php${PHP_VERSION}-fpm.sock;
    }

    location ~ /\.ht {
        deny all;
    }

    client_max_body_size 64M;
}
NGINXEOF

ln -sf /etc/nginx/sites-available/${DOMAIN} /etc/nginx/sites-enabled/
rm -f /etc/nginx/sites-enabled/default
nginx -t && systemctl reload nginx

#######################################
# 7. Настройка файрвола
#######################################
echo -e "${GREEN}[7/8] Настройка файрвола...${NC}"
ufw allow OpenSSH
ufw allow 'Nginx Full'
ufw --force enable

#######################################
# 8. Получение SSL
#######################################
echo -e "${GREEN}[8/8] Получение SSL сертификата...${NC}"
certbot --nginx -d ${DOMAIN} -d www.${DOMAIN} --non-interactive --agree-tos -m ${EMAIL} --redirect || {
    echo -e "${YELLOW}SSL не удалось получить. Проверь что DNS настроен.${NC}"
    echo -e "${YELLOW}Можешь запустить позже: sudo certbot --nginx -d ${DOMAIN}${NC}"
}

#######################################
# Готово!
#######################################
echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}           УСТАНОВКА ЗАВЕРШЕНА         ${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "Домен:     ${GREEN}https://${DOMAIN}${NC}"
echo -e "Папка:     ${GREEN}/var/www/${DOMAIN}${NC}"
echo ""
echo -e "База данных:"
echo -e "  Имя:     ${GREEN}${DB_NAME}${NC}"
echo -e "  User:    ${GREEN}${DB_USER}${NC}"
echo -e "  Pass:    ${GREEN}${DB_PASS}${NC}"
echo ""
echo -e "${YELLOW}Следующий шаг: установи WordPress${NC}"
echo -e "cd /var/www/${DOMAIN}"
echo -e "wget https://wordpress.org/latest.tar.gz"
echo -e "tar -xzf latest.tar.gz --strip-components=1"
echo -e "rm latest.tar.gz"
echo ""
