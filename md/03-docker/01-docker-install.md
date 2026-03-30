# Установка Docker Desktop

## Требования

### Windows

- Windows 10 64-bit: Home, Pro, Enterprise, Education (версия 1903+)
- WSL 2 (Windows Subsystem for Linux)
- 4 GB RAM минимум (8 GB рекомендуется)
- Виртуализация включена в BIOS

### Mac

- macOS 11 (Big Sur) или новее
- 4 GB RAM минимум

### Linux

- Ubuntu 18.04+ или другой современный дистрибутив

---

## Установка на Windows

### Шаг 1: Включи WSL 2

Открой PowerShell от администратора и выполни:

```powershell
wsl --install
```

Перезагрузи компьютер.

После перезагрузки проверь:
```powershell
wsl --version
```

### Шаг 2: Скачай Docker Desktop

1. Зайди на https://www.docker.com/products/docker-desktop/
2. Нажми "Download for Windows"
3. Запусти установщик

### Шаг 3: Установка

1. Отметь "Use WSL 2 instead of Hyper-V"
2. Нажми "Ok" и дождись установки
3. Перезагрузи компьютер

### Шаг 4: Запуск

1. Запусти Docker Desktop из меню Пуск
2. Прими лицензионное соглашение
3. Дождись пока Docker запустится (иконка в трее станет зелёной)

### Шаг 5: Проверка

Открой PowerShell или CMD:

```bash
docker --version
# Docker version 24.x.x

docker-compose --version
# Docker Compose version v2.x.x

# Тестовый запуск
docker run hello-world
```

Если видишь "Hello from Docker!" — всё работает!

---

## Установка на Mac

### Шаг 1: Скачай Docker Desktop

1. Зайди на https://www.docker.com/products/docker-desktop/
2. Выбери версию для своего Mac:
   - Apple Silicon (M1/M2/M3)
   - Intel chip
3. Скачай .dmg файл

### Шаг 2: Установка

1. Открой .dmg файл
2. Перетащи Docker в Applications
3. Запусти Docker из Applications
4. Введи пароль при запросе

### Шаг 3: Проверка

```bash
docker --version
docker run hello-world
```

---

## Установка на Linux (Ubuntu)

```bash
# Удали старые версии
sudo apt remove docker docker-engine docker.io containerd runc

# Установи зависимости
sudo apt update
sudo apt install ca-certificates curl gnupg lsb-release

# Добавь GPG ключ Docker
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

# Добавь репозиторий
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Установи Docker
sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-compose-plugin

# Добавь себя в группу docker
sudo usermod -aG docker $USER

# Перелогинься или выполни
newgrp docker

# Проверь
docker --version
docker run hello-world
```

---

## Настройка Docker Desktop

### Ресурсы

Settings → Resources:
- **CPUs:** 2-4 (половина от доступных)
- **Memory:** 4-8 GB
- **Disk:** 64+ GB

### WSL Integration (Windows)

Settings → Resources → WSL Integration:
- Включи для нужных дистрибутивов

---

## Основные команды

```bash
# Информация о Docker
docker info

# Список запущенных контейнеров
docker ps

# Список всех контейнеров (включая остановленные)
docker ps -a

# Список образов
docker images

# Скачать образ
docker pull nginx

# Запустить контейнер
docker run nginx

# Запустить в фоне
docker run -d nginx

# Остановить контейнер
docker stop <container_id>

# Удалить контейнер
docker rm <container_id>

# Удалить образ
docker rmi nginx

# Очистить всё неиспользуемое
docker system prune -a
```

---

## Запуск простого контейнера

Попробуем запустить Nginx:

```bash
# Скачать и запустить Nginx
docker run -d -p 8080:80 --name my-nginx nginx
```

Разберём:
- `-d` — в фоновом режиме (detached)
- `-p 8080:80` — порт 8080 на твоём компьютере → порт 80 в контейнере
- `--name my-nginx` — имя контейнера
- `nginx` — образ

Открой в браузере: `http://localhost:8080`

Должна появиться страница "Welcome to nginx!".

### Остановка и удаление

```bash
# Остановить
docker stop my-nginx

# Удалить
docker rm my-nginx
```

---

## Частые проблемы

### "Docker Desktop requires a newer WSL kernel version"

```powershell
wsl --update
```

### "Cannot connect to Docker daemon"

Docker Desktop не запущен. Запусти его.

### "Port already in use"

Порт занят другим приложением.

```bash
# Узнать что занимает порт (Windows)
netstat -ano | findstr :8080

# Использовать другой порт
docker run -d -p 9090:80 nginx
```

### Медленная работа на Windows

Убедись что используешь WSL 2, а не Hyper-V.

---

## Практическое задание

1. **Установи Docker Desktop**

2. **Проверь установку**
   ```bash
   docker --version
   docker-compose --version
   docker run hello-world
   ```

3. **Запусти Nginx**
   ```bash
   docker run -d -p 8080:80 --name test-nginx nginx
   ```

4. **Открой в браузере** `http://localhost:8080`

5. **Останови и удали**
   ```bash
   docker stop test-nginx
   docker rm test-nginx
   ```

---

## Чеклист

- [ ] Docker Desktop установлен
- [ ] `docker --version` работает
- [ ] `docker run hello-world` успешен
- [ ] Nginx запустился и открылся в браузере

---

**Следующий урок →** [02-docker-basics.md](02-docker-basics.md)
