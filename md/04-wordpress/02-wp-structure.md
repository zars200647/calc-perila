# Структура WordPress

## Файловая структура

```
wordpress/
├── index.php              # Точка входа
├── wp-config.php          # Конфигурация (БД, ключи)
├── wp-config-sample.php   # Пример конфига
├── .htaccess              # Настройки Apache
│
├── wp-admin/              # Админка (НЕ ТРОГАЕМ)
│   ├── css/
│   ├── js/
│   └── ...
│
├── wp-includes/           # Ядро (НЕ ТРОГАЕМ)
│   ├── css/
│   ├── js/
│   ├── class-wp-*.php
│   └── ...
│
└── wp-content/            # РАБОЧАЯ ПАПКА
    ├── themes/            # Темы
    ├── plugins/           # Плагины
    ├── uploads/           # Медиафайлы
    ├── languages/         # Переводы
    └── upgrade/           # Временные файлы обновлений
```

---

## wp-config.php

Главный конфигурационный файл:

```php
<?php
// Подключение к БД
define('DB_NAME', 'wordpress');
define('DB_USER', 'wp_user');
define('DB_PASSWORD', 'password');
define('DB_HOST', 'localhost');
define('DB_CHARSET', 'utf8mb4');

// Префикс таблиц
$table_prefix = 'wp_';

// Ключи безопасности (генерируй на https://api.wordpress.org/secret-key/1.1/salt/)
define('AUTH_KEY', '...');
define('SECURE_AUTH_KEY', '...');
// ...

// Режим отладки
define('WP_DEBUG', false);
define('WP_DEBUG_LOG', false);
define('WP_DEBUG_DISPLAY', false);

// Путь к WordPress
if (!defined('ABSPATH')) {
    define('ABSPATH', __DIR__ . '/');
}

require_once ABSPATH . 'wp-settings.php';
```

---

## Структура темы

```
wp-content/themes/my-theme/
├── style.css              # ОБЯЗАТЕЛЬНО! Метаданные темы
├── index.php              # ОБЯЗАТЕЛЬНО! Главный шаблон
├── functions.php          # Функции темы
│
├── header.php             # Шапка
├── footer.php             # Подвал
├── sidebar.php            # Сайдбар
│
├── single.php             # Одиночная запись
├── page.php               # Страница
├── archive.php            # Архив записей
├── category.php           # Категория
├── search.php             # Результаты поиска
├── 404.php                # Страница 404
│
├── front-page.php         # Главная страница
├── home.php               # Страница блога
│
├── template-parts/        # Части шаблонов
│   ├── content.php
│   ├── content-single.php
│   └── content-page.php
│
├── assets/                # Статика
│   ├── css/
│   ├── js/
│   └── images/
│
└── screenshot.png         # Превью темы (1200×900)
```

---

## Иерархия шаблонов

WordPress выбирает шаблон по приоритету:

### Главная страница
```
front-page.php → home.php → index.php
```

### Одиночная запись
```
single-{post-type}-{slug}.php
single-{post-type}.php
single.php
singular.php
index.php
```

### Страница
```
{custom-template}.php (выбранный в редакторе)
page-{slug}.php
page-{id}.php
page.php
singular.php
index.php
```

### Категория
```
category-{slug}.php
category-{id}.php
category.php
archive.php
index.php
```

### 404
```
404.php → index.php
```

---

## Структура плагина

```
wp-content/plugins/my-plugin/
├── my-plugin.php          # Главный файл (метаданные)
├── readme.txt             # Описание для WordPress.org
├── uninstall.php          # Код при удалении
│
├── includes/              # PHP классы и функции
│   ├── class-plugin.php
│   └── functions.php
│
├── admin/                 # Админка плагина
│   ├── css/
│   ├── js/
│   └── views/
│
├── public/                # Фронтенд
│   ├── css/
│   ├── js/
│   └── views/
│
├── languages/             # Переводы
│   └── my-plugin-ru_RU.po
│
└── assets/                # Картинки и прочее
```

---

## База данных WordPress

### Основные таблицы

```sql
-- Записи, страницы, вложения
wp_posts
├── ID
├── post_author
├── post_date
├── post_content
├── post_title
├── post_excerpt
├── post_status (publish, draft, private)
├── post_type (post, page, attachment, custom)
└── ...

-- Метаданные записей
wp_postmeta
├── meta_id
├── post_id
├── meta_key
└── meta_value

-- Настройки
wp_options
├── option_id
├── option_name
├── option_value
└── autoload

-- Пользователи
wp_users
├── ID
├── user_login
├── user_pass
├── user_email
└── ...

-- Термины (категории, теги)
wp_terms
wp_term_taxonomy
wp_term_relationships
```

---

## Глобальные переменные

```php
global $wpdb;      // Объект базы данных
global $post;      // Текущая запись
global $wp_query;  // Текущий запрос
global $wp;        // Объект WordPress
```

---

## Важные функции

### Информация о сайте

```php
bloginfo('name');          // Название сайта
bloginfo('description');   // Описание
bloginfo('url');           // URL сайта
bloginfo('template_url');  // URL темы

get_bloginfo('name');      // То же, но возвращает значение
home_url();                // URL главной
site_url();                // URL установки WP
```

### Работа с записями

```php
the_title();               // Вывести заголовок
the_content();             // Вывести контент
the_excerpt();             // Вывести отрывок
the_permalink();           // Вывести ссылку
the_post_thumbnail();      // Вывести миниатюру

get_the_title();           // Получить заголовок
get_the_content();         // Получить контент
get_permalink();           // Получить ссылку
```

### Условные теги

```php
is_home();                 // Страница блога?
is_front_page();           // Главная страница?
is_single();               // Одиночная запись?
is_page();                 // Страница?
is_page('about');          // Конкретная страница?
is_category();             // Страница категории?
is_archive();              // Архив?
is_search();               // Поиск?
is_404();                  // 404?
is_user_logged_in();       // Пользователь залогинен?
is_admin();                // Админка?
```

---

## Цикл WordPress (The Loop)

```php
<?php if (have_posts()) : ?>
    <?php while (have_posts()) : the_post(); ?>
        <article>
            <h2><a href="<?php the_permalink(); ?>"><?php the_title(); ?></a></h2>
            <div class="content">
                <?php the_content(); ?>
            </div>
        </article>
    <?php endwhile; ?>
<?php else : ?>
    <p>Записей не найдено.</p>
<?php endif; ?>
```

---

## Хуки

### Actions — выполнить код

```php
// Добавить действие
add_action('wp_head', 'my_custom_head');

function my_custom_head() {
    echo '<meta name="author" content="Developer">';
}

// Важные хуки
'init'           // Инициализация WP
'wp_head'        // Внутри <head>
'wp_footer'      // Перед </body>
'wp_enqueue_scripts'  // Подключение скриптов
'admin_menu'     // Меню админки
'save_post'      // Сохранение записи
```

### Filters — изменить данные

```php
// Добавить фильтр
add_filter('the_title', 'modify_title');

function modify_title($title) {
    return $title . ' | Мой сайт';
}

// Важные фильтры
'the_content'    // Контент записи
'the_title'      // Заголовок
'body_class'     // Классы body
'excerpt_length' // Длина отрывка
```

---

## Чеклист

- [ ] Понимаю структуру папок WordPress
- [ ] Знаю что такое wp-config.php
- [ ] Понимаю иерархию шаблонов темы
- [ ] Знаю структуру плагина
- [ ] Понимаю The Loop
- [ ] Знаю что такое хуки

---

**Следующий урок →** [03-wp-themes.md](03-wp-themes.md)
