# Настройка файрвола (UFW)

## Что такое файрвол

**Файрвол** (firewall) — защита сервера от несанкционированного доступа.

Он контролирует какие порты открыты:
```
Интернет ──► Файрвол ──► Сервер
               │
               ├─ Порт 22 (SSH) ✅ Разрешён
               ├─ Порт 80 (HTTP) ✅ Разрешён
               ├─ Порт 443 (HTTPS) ✅ Разрешён
               └─ Порт 3306 (MySQL) ❌ Закрыт
```

---

## UFW — простой файрвол

**UFW** (Uncomplicated Firewall) — простая надстройка над iptables.

### Проверка статуса

```bash
sudo ufw status
# Status: inactive (выключен по умолчанию)
```

---

## Базовая настройка

### Шаг 1: Политики по умолчанию

```bash
# Запретить все входящие
sudo ufw default deny incoming

# Разрешить все исходящие
sudo ufw default allow outgoing
```

### Шаг 2: Разрешить SSH (ВАЖНО!)

```bash
# Разрешить SSH (порт 22)
sudo ufw allow ssh
# или
sudo ufw allow 22
```

> ⚠️ **КРИТИЧЕСКИ ВАЖНО!** Если не разрешить SSH до включения UFW — потеряешь доступ к серверу!

### Шаг 3: Разрешить веб-порты

```bash
# HTTP
sudo ufw allow 80

# HTTPS
sudo ufw allow 443

# Или оба сразу (Nginx Full)
sudo ufw allow 'Nginx Full'
```

### Шаг 4: Включить UFW

```bash
sudo ufw enable
```

Подтверди: `y`

---

## Проверка правил

```bash
sudo ufw status verbose
```

Вывод:
```
Status: active
Logging: on (low)
Default: deny (incoming), allow (outgoing), disabled (routed)
New profiles: skip

To                         Action      From
--                         ------      ----
22/tcp                     ALLOW IN    Anywhere
80/tcp                     ALLOW IN    Anywhere
443/tcp                    ALLOW IN    Anywhere
```

---

## Управление правилами

### Разрешить порт

```bash
# По номеру
sudo ufw allow 8080

# По имени сервиса
sudo ufw allow ssh

# TCP только
sudo ufw allow 8080/tcp

# UDP только
sudo ufw allow 53/udp
```

### Запретить порт

```bash
sudo ufw deny 3306
```

### Удалить правило

```bash
# По номеру правила
sudo ufw status numbered
sudo ufw delete 3

# По описанию
sudo ufw delete allow 8080
```

---

## Разрешить доступ с определённого IP

```bash
# Разрешить всё с конкретного IP
sudo ufw allow from 192.168.1.100

# Разрешить порт с конкретного IP
sudo ufw allow from 192.168.1.100 to any port 22

# Разрешить подсеть
sudo ufw allow from 192.168.1.0/24
```

### Пример: MySQL только локально

```bash
# Запретить MySQL снаружи (по умолчанию закрыт)
sudo ufw deny 3306

# Но phpMyAdmin работает через localhost — это OK
```

---

## Профили приложений

UFW знает популярные приложения:

```bash
# Список профилей
sudo ufw app list

# Available applications:
#   Nginx Full
#   Nginx HTTP
#   Nginx HTTPS
#   OpenSSH
```

```bash
# Разрешить профиль
sudo ufw allow 'Nginx Full'

# Информация о профиле
sudo ufw app info 'Nginx Full'
```

---

## Логирование

```bash
# Включить логи
sudo ufw logging on

# Уровни: off, low, medium, high, full
sudo ufw logging medium

# Смотреть логи
sudo tail -f /var/log/ufw.log
```

---

## Отключение UFW

```bash
# Временно отключить
sudo ufw disable

# Сбросить все правила
sudo ufw reset
```

---

## Типичная конфигурация для веб-сервера

```bash
# Сбросить (если есть старые правила)
sudo ufw reset

# Политики
sudo ufw default deny incoming
sudo ufw default allow outgoing

# SSH (ОБЯЗАТЕЛЬНО ПЕРВЫМ!)
sudo ufw allow ssh

# Веб
sudo ufw allow 'Nginx Full'

# Включить
sudo ufw enable

# Проверить
sudo ufw status verbose
```

---

## Дополнительная защита SSH

### Изменить порт SSH

```bash
# Редактировать конфиг SSH
sudo nano /etc/ssh/sshd_config

# Найти и изменить
Port 2222  # вместо 22

# Разрешить новый порт в UFW
sudo ufw allow 2222

# Перезапустить SSH
sudo systemctl restart sshd

# Удалить старое правило
sudo ufw delete allow 22
```

Теперь подключение:
```bash
ssh -p 2222 user@server
```

### Ограничить попытки подключения

```bash
# Ограничить SSH (6 попыток за 30 сек)
sudo ufw limit ssh
```

---

## Fail2ban — защита от брутфорса

**Fail2ban** — блокирует IP после неудачных попыток входа.

```bash
# Установка
sudo apt install fail2ban -y

# Статус
sudo systemctl status fail2ban

# Создать локальный конфиг
sudo cp /etc/fail2ban/jail.conf /etc/fail2ban/jail.local
sudo nano /etc/fail2ban/jail.local
```

Основные настройки:
```ini
[DEFAULT]
bantime = 1h
findtime = 10m
maxretry = 5

[sshd]
enabled = true
port = ssh
filter = sshd
logpath = /var/log/auth.log
```

```bash
# Перезапустить
sudo systemctl restart fail2ban

# Посмотреть заблокированные IP
sudo fail2ban-client status sshd
```

---

## Практическое задание

1. **Проверь текущий статус**
   ```bash
   sudo ufw status
   ```

2. **Настрой базовые правила**
   ```bash
   sudo ufw default deny incoming
   sudo ufw default allow outgoing
   sudo ufw allow ssh
   sudo ufw allow 'Nginx Full'
   ```

3. **Включи UFW**
   ```bash
   sudo ufw enable
   ```

4. **Проверь доступ**
   - SSH работает?
   - Сайт открывается?

5. **Установи Fail2ban**
   ```bash
   sudo apt install fail2ban -y
   ```

---

## Чеклист

- [ ] UFW установлен и активен
- [ ] SSH разрешён (порт 22 или другой)
- [ ] HTTP (80) и HTTPS (443) разрешены
- [ ] MySQL (3306) закрыт снаружи
- [ ] Fail2ban установлен

---

## Итоги блока 02-server

Ты настроил полноценный веб-сервер:

| Компонент | Статус |
|-----------|--------|
| Linux (Ubuntu) | ✅ |
| SSH доступ | ✅ |
| Домен + DNS | ✅ |
| Nginx | ✅ |
| SSL (HTTPS) | ✅ |
| PHP | ✅ |
| MySQL | ✅ |
| Firewall | ✅ |

Это называется **LEMP-стек**:
- **L**inux
- **E**ngine-X (Nginx)
- **M**ySQL
- **P**HP

---

**Следующий блок →** [../03-docker/](../03-docker/)
