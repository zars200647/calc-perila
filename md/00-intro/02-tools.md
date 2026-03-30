# Необходимые инструменты

## Что нужно установить

### 1. IDE: PhpStorm (рекомендуется)

**Что это:** Профессиональная среда разработки для PHP и веб-проектов от JetBrains.

**Скачать:** https://www.jetbrains.com/phpstorm/

**Лицензия:**
- Платная, но есть 30-дневный триал
- Бесплатно для студентов: https://www.jetbrains.com/community/education/
- Или EAP-версия (бета): https://www.jetbrains.com/phpstorm/nextversion/

**Почему PhpStorm лучше VS Code для этого курса:**
- Встроенная поддержка PHP, WordPress, MySQL
- Встроенный Git-клиент с визуальным интерфейсом
- Деплой на сервер по SFTP одной кнопкой
- Автодополнение для WordPress функций
- Встроенный терминал и SSH

**Первоначальная настройка:**
1. Установи и открой PhpStorm
2. `File` → `New Project` → выбери папку `calc-perila`
3. Подключи PHP интерпретатор: `Settings` → `PHP` → укажи путь

**Настройка деплоя (SFTP):**
1. `Tools` → `Deployment` → `Configuration`
2. Нажми `+` → `SFTP`
3. Заполни: Host, User, Password/Key
4. Вкладка `Mappings` — укажи папку на сервере
5. Теперь ПКМ на файле → `Deployment` → `Upload`

**Полезные плагины:**
- `.env files support` — подсветка .env
- `WordPress` — автодополнение WP функций

---

### 1.1. Альтернатива: VS Code (бесплатно)

**Что это:** Бесплатный редактор кода от Microsoft.

**Скачать:** https://code.visualstudio.com/

**Установка:**
1. Скачай установщик для своей ОС
2. Запусти и следуй инструкциям
3. При установке отметь "Add to PATH"

**Полезные расширения (установи после):**
- `Russian Language Pack` — русский интерфейс
- `Live Server` — локальный сервер для HTML
- `PHP Intelephense` — подсказки для PHP
- `Docker` — работа с Docker
- `Remote - SSH` — редактирование файлов на сервере
- `GitLens` — расширенный Git

> **Совет:** Начни с PhpStorm — он удобнее для PHP/WordPress. VS Code хорош для фронтенда.

---

### 2. Браузер: Google Chrome

**Что это:** Браузер с мощными инструментами разработчика.

**Скачать:** https://www.google.com/chrome/

> Можно использовать Firefox, но примеры будут на Chrome DevTools.

---

### 3. Терминал

**Windows:**
- Встроенный PowerShell (уже есть)
- Или установи Windows Terminal из Microsoft Store (красивее)
- Или Git Bash (установится вместе с Git)

**Mac:**
- Встроенный Terminal (уже есть)

**Linux:**
- Встроенный терминал (уже есть)

---

### 4. Git

**Что это:** Система контроля версий. Сохраняет историю изменений кода.

**Скачать:** https://git-scm.com/downloads

**Проверка установки:**
```bash
git --version
# Должно показать: git version 2.x.x
```

---

### 5. Docker Desktop

**Что это:** Платформа для запуска приложений в контейнерах.

**Скачать:** https://www.docker.com/products/docker-desktop/

**Важно для Windows:**
- Нужен WSL2 (Windows Subsystem for Linux)
- Docker попросит установить при первом запуске

**Проверка:**
```bash
docker --version
# Должно показать: Docker version 24.x.x

docker-compose --version
# Должно показать: Docker Compose version v2.x.x
```

---

### 6. SSH-клиент

**Что это:** Программа для подключения к серверу.

**Windows:**
- Встроенный OpenSSH (Windows 10+)
- Или PuTTY: https://www.putty.org/

**Mac/Linux:**
- Уже встроен

**Проверка:**
```bash
ssh -V
# Должно показать: OpenSSH_...
```

---

### 7. FileZilla (опционально)

**Что это:** Программа для передачи файлов на сервер по SFTP.

**Скачать:** https://filezilla-project.org/

> Можно обойтись командой `scp` в терминале, но FileZilla удобнее для начинающих.

---

## Чеклист установки

Отметь что установлено:

- [ ] PhpStorm (или VS Code)
- [ ] Google Chrome
- [ ] Терминал (PowerShell/Terminal)
- [ ] Git
- [ ] Docker Desktop
- [ ] SSH-клиент

---

## Проверка всего вместе

Открой терминал и выполни:

```bash
# Проверка Git
git --version

# Проверка Docker
docker --version
docker-compose --version

# Проверка SSH
ssh -V
```

Если все команды работают — ты готов начинать!

---

## Структура рабочей папки

Создай папку для проекта:

```
C:\projects\calc-perila\     (Windows)
~/projects/calc-perila/      (Mac/Linux)
```

Внутри будет:
```
calc-perila/
├── docker/           # Конфигурация Docker
├── src/              # Исходный код
│   ├── wordpress/    # Тема и плагины WP
│   └── calculator/   # Код калькулятора
├── docs/             # Документация
└── README.md         # Описание проекта
```

---

## Настройка VS Code

### Открыть папку проекта:
1. `File` → `Open Folder`
2. Выбери папку `calc-perila`

### Открыть терминал в VS Code:
- Меню: `View` → `Terminal`
- Или горячая клавиша: `` Ctrl+` ``

### Полезные горячие клавиши:
| Действие | Windows | Mac |
|----------|---------|-----|
| Сохранить | Ctrl+S | Cmd+S |
| Поиск | Ctrl+F | Cmd+F |
| Поиск по файлам | Ctrl+Shift+F | Cmd+Shift+F |
| Открыть файл | Ctrl+P | Cmd+P |
| Терминал | Ctrl+` | Cmd+` |
| Комментарий | Ctrl+/ | Cmd+/ |

---

## Аккаунты которые понадобятся

Зарегистрируйся заранее:

1. **GitHub** — https://github.com/
   - Хранение кода
   - Бесплатно

2. **Docker Hub** — https://hub.docker.com/
   - Образы контейнеров
   - Бесплатно

3. **Хостинг VPS** — уже есть (по условию)

---

## Готово!

Если всё установлено — переходи к первому блоку обучения.

**Следующий раздел →** [../01-basics/00-how-web-works.md](../01-basics/00-how-web-works.md)
