# Основы Linux

## Что такое Linux

**Linux** — операционная система для серверов (и не только).

Большинство веб-серверов в мире работают на Linux:
- Бесплатный
- Надёжный
- Безопасный
- Потребляет мало ресурсов

Мы будем использовать **Ubuntu** — популярный дистрибутив Linux.

---

## Терминал

На сервере нет графического интерфейса. Всё управление — через **терминал** (командную строку).

```
пользователь@сервер:~$
│           │      │ │
│           │      │ └─ Ожидание команды
│           │      └─ Текущая папка (~ = домашняя)
│           └─ Имя сервера
└─ Имя пользователя
```

---

## Базовые команды

### Навигация

```bash
# Где я нахожусь?
pwd
# /home/user

# Что в этой папке?
ls
# file1.txt  folder1  folder2

# Подробный список
ls -la
# drwxr-xr-x  2 user user 4096 Jan 1 12:00 folder1
# -rw-r--r--  1 user user  123 Jan 1 12:00 file1.txt

# Перейти в папку
cd folder1
cd /var/www/html    # Абсолютный путь
cd ..               # На уровень выше
cd ~                # В домашнюю папку
cd -                # В предыдущую папку
```

### Работа с файлами

```bash
# Создать папку
mkdir mysite
mkdir -p parent/child/grandchild  # С вложенными

# Создать пустой файл
touch file.txt

# Копировать
cp file.txt file2.txt
cp -r folder1 folder2    # Папку с содержимым

# Переместить/переименовать
mv file.txt newname.txt
mv file.txt /other/folder/

# Удалить файл
rm file.txt

# Удалить папку
rm -r folder           # С содержимым
rm -rf folder          # Без подтверждений (осторожно!)
```

### Просмотр файлов

```bash
# Весь файл
cat file.txt

# Постранично (пробел = вперёд, q = выход)
less file.txt

# Первые 10 строк
head file.txt
head -20 file.txt      # Первые 20

# Последние 10 строк
tail file.txt
tail -f file.txt       # Следить в реальном времени (для логов)
```

### Редактирование файлов

```bash
# Nano — простой редактор
nano file.txt

# Внутри nano:
# Ctrl+O — сохранить
# Ctrl+X — выйти
# Ctrl+W — поиск
```

---

## Права доступа

В Linux у файлов есть права: кто может читать, писать, выполнять.

```
-rw-r--r--  1 user group 1234 Jan 1 12:00 file.txt
│├─┤├─┤├─┤
││  │  │
││  │  └─ Остальные (other): r-- (только чтение)
││  └─ Группа (group): r-- (только чтение)
│└─ Владелец (user): rw- (чтение и запись)
└─ Тип (- = файл, d = папка)
```

Обозначения:
- `r` — read (чтение)
- `w` — write (запись)
- `x` — execute (выполнение)
- `-` — нет права

### Изменение прав

```bash
# Числовой формат
chmod 755 script.sh
# 7 = rwx (владелец)
# 5 = r-x (группа)
# 5 = r-x (остальные)

# Часто используемые:
chmod 644 file.txt     # Файл: владелец rw, остальные r
chmod 755 folder       # Папка: владелец rwx, остальные rx
chmod 600 secret.key   # Только владелец rw

# Символьный формат
chmod +x script.sh     # Добавить право выполнения
chmod -w file.txt      # Убрать право записи
```

### Смена владельца

```bash
# Сменить владельца
chown user file.txt

# Сменить владельца и группу
chown user:group file.txt

# Рекурсивно (для папки с содержимым)
chown -R www-data:www-data /var/www/html
```

---

## Sudo — суперпользователь

Некоторые команды требуют прав администратора (root).

```bash
# Выполнить команду от root
sudo apt update

# Введи свой пароль (символы не отображаются)
```

> Будь осторожен с sudo! Можно сломать систему.

---

## Менеджер пакетов APT

**APT** — установщик программ в Ubuntu/Debian.

```bash
# Обновить список пакетов
sudo apt update

# Обновить все установленные пакеты
sudo apt upgrade

# Установить программу
sudo apt install nginx

# Удалить программу
sudo apt remove nginx

# Поиск пакета
apt search nginx
```

---

## Системные команды

```bash
# Информация о системе
uname -a

# Сколько места на диске
df -h

# Сколько памяти
free -h

# Запущенные процессы
ps aux

# Интерактивный мониторинг
top
htop    # Красивее, но нужно установить

# Перезагрузить сервер
sudo reboot

# Выключить сервер
sudo shutdown now
```

---

## Работа с сетью

```bash
# Мой IP-адрес
ip a
# или
hostname -I

# Проверить доступность хоста
ping google.com

# Открытые порты
sudo netstat -tulpn
# или
sudo ss -tulpn
```

---

## Systemd — управление сервисами

Сервисы (nginx, mysql и т.д.) управляются через systemd.

```bash
# Статус сервиса
sudo systemctl status nginx

# Запустить
sudo systemctl start nginx

# Остановить
sudo systemctl stop nginx

# Перезапустить
sudo systemctl restart nginx

# Перезагрузить конфиг (без перезапуска)
sudo systemctl reload nginx

# Включить автозапуск
sudo systemctl enable nginx

# Отключить автозапуск
sudo systemctl disable nginx
```

---

## Полезные сочетания

| Комбинация | Действие |
|------------|----------|
| `Tab` | Автодополнение |
| `↑` / `↓` | История команд |
| `Ctrl+C` | Прервать выполнение |
| `Ctrl+D` | Выйти / закрыть |
| `Ctrl+L` | Очистить экран |
| `Ctrl+R` | Поиск по истории |

---

## Переменные окружения

```bash
# Посмотреть все
env

# Посмотреть конкретную
echo $HOME
echo $PATH

# Установить временно (до закрытия терминала)
export MY_VAR="hello"

# Установить постоянно
echo 'export MY_VAR="hello"' >> ~/.bashrc
source ~/.bashrc
```

---

## Практическое задание

Подключись к серверу (см. следующий урок) и выполни:

```bash
# 1. Узнай где ты
pwd

# 2. Посмотри содержимое
ls -la

# 3. Создай папку
mkdir test_folder

# 4. Перейди в неё
cd test_folder

# 5. Создай файл
echo "Hello, Linux!" > hello.txt

# 6. Прочитай его
cat hello.txt

# 7. Вернись назад
cd ..

# 8. Удали папку
rm -r test_folder

# 9. Проверь что удалилось
ls
```

---

## Чеклист: Что должен уметь

- [ ] Навигация: `pwd`, `ls`, `cd`
- [ ] Файлы: `mkdir`, `touch`, `cp`, `mv`, `rm`
- [ ] Просмотр: `cat`, `less`, `head`, `tail`
- [ ] Редактор: `nano`
- [ ] Права: `chmod`, `chown`
- [ ] Пакеты: `apt update`, `apt install`
- [ ] Сервисы: `systemctl status/start/stop/restart`

---

**Следующий урок →** [01-ssh-connect.md](01-ssh-connect.md)
