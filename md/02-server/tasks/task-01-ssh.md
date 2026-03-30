# Задание: Настройка SSH

## Цель

Настроить безопасный доступ к серверу по SSH.

---

## Требования

- [ ] VPS-сервер с Ubuntu (или доступ к существующему)
- [ ] Терминал на локальном компьютере

---

## Шаги выполнения

### 1. Получи доступ к VPS

От хостинг-провайдера получи:
- IP-адрес сервера
- Логин (обычно root)
- Пароль

### 2. Первое подключение

```bash
ssh root@IP_АДРЕС
```

### 3. Создай SSH-ключи (на локальном компьютере)

```bash
ssh-keygen -t ed25519 -C "твой_email"
```

### 4. Скопируй публичный ключ на сервер

```bash
# Linux/Mac
ssh-copy-id root@IP_АДРЕС

# Windows - вручную
cat ~/.ssh/id_ed25519.pub
# Скопируй и добавь в ~/.ssh/authorized_keys на сервере
```

### 5. Проверь вход по ключу

```bash
ssh root@IP_АДРЕС
# Не должен спрашивать пароль
```

### 6. Создай обычного пользователя

```bash
adduser developer
usermod -aG sudo developer
```

### 7. Скопируй ключи для нового пользователя

```bash
mkdir -p /home/developer/.ssh
cp ~/.ssh/authorized_keys /home/developer/.ssh/
chown -R developer:developer /home/developer/.ssh
chmod 700 /home/developer/.ssh
chmod 600 /home/developer/.ssh/authorized_keys
```

### 8. Настрой конфиг на локальном компьютере

Файл `~/.ssh/config`:
```
Host myserver
    HostName IP_АДРЕС
    User developer
    IdentityFile ~/.ssh/id_ed25519
```

### 9. Проверь подключение

```bash
ssh myserver
```

---

## Чеклист выполнения

- [ ] Подключился к серверу по паролю
- [ ] Создал SSH-ключи
- [ ] Ключи работают (не спрашивает пароль)
- [ ] Создал пользователя developer
- [ ] Настроил ~/.ssh/config
- [ ] `ssh myserver` работает

---

## Отчёт

Запиши:
- IP-адрес сервера: _______________
- Имя пользователя: _______________
- Alias в конфиге: _______________
