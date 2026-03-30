# Темы WordPress: Основы

## Минимальная тема

Для работы темы нужны только 2 файла:

### style.css

```css
/*
Theme Name: Calculator Theme
Theme URI: https://example.com/calculator
Author: Developer
Author URI: https://example.com
Description: Тема для калькулятора перил
Version: 1.0
License: GNU General Public License v2 or later
Text Domain: calculator-theme
*/

/* Стили ниже */
body {
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 0;
}
```

Комментарий в начале — **обязательный**! WordPress читает метаданные из него.

### index.php

```php
<!DOCTYPE html>
<html <?php language_attributes(); ?>>
<head>
    <meta charset="<?php bloginfo('charset'); ?>">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php wp_title('|', true, 'right'); ?><?php bloginfo('name'); ?></title>
    <?php wp_head(); ?>
</head>
<body <?php body_class(); ?>>

    <header>
        <h1><a href="<?php echo home_url(); ?>"><?php bloginfo('name'); ?></a></h1>
    </header>

    <main>
        <?php if (have_posts()) : ?>
            <?php while (have_posts()) : the_post(); ?>
                <article>
                    <h2><a href="<?php the_permalink(); ?>"><?php the_title(); ?></a></h2>
                    <?php the_content(); ?>
                </article>
            <?php endwhile; ?>
        <?php else : ?>
            <p>Ничего не найдено.</p>
        <?php endif; ?>
    </main>

    <footer>
        <p>&copy; <?php echo date('Y'); ?> <?php bloginfo('name'); ?></p>
    </footer>

    <?php wp_footer(); ?>
</body>
</html>
```

---

## functions.php

Файл для настройки темы:

```php
<?php

// Поддержка возможностей темы
function calculator_theme_setup() {
    // Поддержка заголовка
    add_theme_support('title-tag');

    // Поддержка миниатюр
    add_theme_support('post-thumbnails');

    // Поддержка HTML5
    add_theme_support('html5', array(
        'search-form',
        'comment-form',
        'comment-list',
        'gallery',
        'caption',
    ));

    // Регистрация меню
    register_nav_menus(array(
        'primary' => 'Главное меню',
        'footer'  => 'Меню в футере',
    ));
}
add_action('after_setup_theme', 'calculator_theme_setup');

// Подключение стилей и скриптов
function calculator_theme_scripts() {
    // Стили
    wp_enqueue_style(
        'calculator-style',
        get_stylesheet_uri(),
        array(),
        '1.0'
    );

    // Дополнительные стили
    wp_enqueue_style(
        'calculator-main',
        get_template_directory_uri() . '/assets/css/main.css',
        array(),
        '1.0'
    );

    // Скрипты
    wp_enqueue_script(
        'calculator-script',
        get_template_directory_uri() . '/assets/js/main.js',
        array('jquery'),
        '1.0',
        true  // В футер
    );
}
add_action('wp_enqueue_scripts', 'calculator_theme_scripts');

// Регистрация сайдбара
function calculator_widgets_init() {
    register_sidebar(array(
        'name'          => 'Сайдбар',
        'id'            => 'sidebar-1',
        'before_widget' => '<div class="widget">',
        'after_widget'  => '</div>',
        'before_title'  => '<h3 class="widget-title">',
        'after_title'   => '</h3>',
    ));
}
add_action('widgets_init', 'calculator_widgets_init');
```

---

## Разделение на части

### header.php

```php
<!DOCTYPE html>
<html <?php language_attributes(); ?>>
<head>
    <meta charset="<?php bloginfo('charset'); ?>">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <?php wp_head(); ?>
</head>
<body <?php body_class(); ?>>

<header class="site-header">
    <div class="container">
        <div class="logo">
            <a href="<?php echo home_url(); ?>">
                <?php bloginfo('name'); ?>
            </a>
        </div>
        <nav class="main-nav">
            <?php
            wp_nav_menu(array(
                'theme_location' => 'primary',
                'container' => false,
                'menu_class' => 'nav-menu',
            ));
            ?>
        </nav>
    </div>
</header>

<main class="site-main">
```

### footer.php

```php
</main>

<footer class="site-footer">
    <div class="container">
        <p>&copy; <?php echo date('Y'); ?> <?php bloginfo('name'); ?></p>
        <?php
        wp_nav_menu(array(
            'theme_location' => 'footer',
            'container' => false,
            'menu_class' => 'footer-menu',
        ));
        ?>
    </div>
</footer>

<?php wp_footer(); ?>
</body>
</html>
```

### index.php (обновлённый)

```php
<?php get_header(); ?>

<div class="container">
    <?php if (have_posts()) : ?>
        <?php while (have_posts()) : the_post(); ?>
            <article class="post">
                <h2><a href="<?php the_permalink(); ?>"><?php the_title(); ?></a></h2>
                <?php the_excerpt(); ?>
            </article>
        <?php endwhile; ?>

        <?php the_posts_pagination(); ?>
    <?php else : ?>
        <p>Записей не найдено.</p>
    <?php endif; ?>
</div>

<?php get_footer(); ?>
```

---

## Шаблоны страниц

### page.php — для всех страниц

```php
<?php get_header(); ?>

<div class="container">
    <?php while (have_posts()) : the_post(); ?>
        <article class="page">
            <h1><?php the_title(); ?></h1>
            <div class="page-content">
                <?php the_content(); ?>
            </div>
        </article>
    <?php endwhile; ?>
</div>

<?php get_footer(); ?>
```

### Кастомный шаблон страницы

Создай файл `page-calculator.php`:

```php
<?php
/*
Template Name: Страница калькулятора
*/

get_header();
?>

<div class="calculator-page">
    <h1><?php the_title(); ?></h1>

    <div class="calculator-container">
        <!-- Здесь будет калькулятор -->
        <?php echo do_shortcode('[calculator]'); ?>
    </div>
</div>

<?php get_footer(); ?>
```

В админке: Страницы → Добавить → в правой панели выбрать шаблон "Страница калькулятора".

---

## Меню

### Вывод меню

```php
wp_nav_menu(array(
    'theme_location' => 'primary',     // Зарегистрированная позиция
    'container'      => 'nav',         // Обёртка
    'container_class'=> 'main-nav',    // Класс обёртки
    'menu_class'     => 'nav-menu',    // Класс <ul>
    'depth'          => 2,             // Уровень вложенности
    'fallback_cb'    => false,         // Не показывать если меню не создано
));
```

### Настройка в админке

1. Внешний вид → Меню
2. Создать меню
3. Добавить пункты (страницы, ссылки)
4. Выбрать позицию отображения
5. Сохранить

---

## Миниатюры записей

```php
// В functions.php
add_theme_support('post-thumbnails');

// Размеры миниатюр
add_image_size('blog-thumb', 400, 300, true);

// В шаблоне
if (has_post_thumbnail()) {
    the_post_thumbnail('blog-thumb', array('class' => 'post-thumb'));
}
```

---

## Структура нашей темы

```
calculator-theme/
├── style.css
├── functions.php
├── index.php
├── header.php
├── footer.php
├── page.php
├── page-calculator.php    # Шаблон для калькулятора
├── single.php
├── 404.php
├── assets/
│   ├── css/
│   │   └── main.css
│   ├── js/
│   │   └── main.js
│   └── images/
└── screenshot.png
```

---

## Чеклист

- [ ] Понимаю структуру темы (style.css, index.php, functions.php)
- [ ] Умею разделять на header.php, footer.php
- [ ] Умею регистрировать и выводить меню
- [ ] Умею подключать стили и скрипты через wp_enqueue
- [ ] Знаю как создать кастомный шаблон страницы

---

**Следующий урок →** [04-wp-plugins.md](04-wp-plugins.md)
