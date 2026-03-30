# Создание темы калькулятора

## Структура темы

```
calculator-theme/
├── style.css
├── functions.php
├── index.php
├── header.php
├── footer.php
├── page.php
├── page-calculator.php
├── assets/
│   ├── css/main.css
│   └── js/main.js
└── screenshot.png
```

---

## style.css

```css
/*
Theme Name: Calculator Theme
Description: Тема для калькулятора перил
Version: 1.0
Author: Developer
Text Domain: calculator-theme
*/

/* Сброс */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Arial, sans-serif;
    font-size: 16px;
    line-height: 1.6;
    color: #333;
    background: #f5f5f5;
}

.container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 20px;
}

/* Шапка */
.site-header {
    background: #2c3e50;
    color: white;
    padding: 20px 0;
}

.site-header .container {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo a {
    color: white;
    text-decoration: none;
    font-size: 24px;
    font-weight: bold;
}

.nav-menu {
    list-style: none;
    display: flex;
    gap: 30px;
}

.nav-menu a {
    color: white;
    text-decoration: none;
}

.nav-menu a:hover {
    text-decoration: underline;
}

/* Основной контент */
.site-main {
    padding: 40px 0;
    min-height: calc(100vh - 200px);
}

/* Футер */
.site-footer {
    background: #2c3e50;
    color: white;
    padding: 20px 0;
    text-align: center;
}
```

---

## functions.php

```php
<?php

// Настройка темы
function calc_theme_setup() {
    add_theme_support('title-tag');
    add_theme_support('post-thumbnails');

    register_nav_menus(array(
        'primary' => 'Главное меню',
    ));
}
add_action('after_setup_theme', 'calc_theme_setup');

// Подключение стилей и скриптов
function calc_theme_scripts() {
    wp_enqueue_style('calc-style', get_stylesheet_uri(), array(), '1.0');
    wp_enqueue_style('calc-main', get_template_directory_uri() . '/assets/css/main.css', array(), '1.0');
    wp_enqueue_script('calc-main', get_template_directory_uri() . '/assets/js/main.js', array('jquery'), '1.0', true);
}
add_action('wp_enqueue_scripts', 'calc_theme_scripts');
```

---

## header.php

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
            <a href="<?php echo home_url(); ?>"><?php bloginfo('name'); ?></a>
        </div>
        <nav>
            <?php wp_nav_menu(array(
                'theme_location' => 'primary',
                'container' => false,
                'menu_class' => 'nav-menu',
            )); ?>
        </nav>
    </div>
</header>

<main class="site-main">
```

---

## footer.php

```php
</main>

<footer class="site-footer">
    <div class="container">
        <p>&copy; <?php echo date('Y'); ?> <?php bloginfo('name'); ?></p>
    </div>
</footer>

<?php wp_footer(); ?>
</body>
</html>
```

---

## index.php

```php
<?php get_header(); ?>

<div class="container">
    <?php if (have_posts()) : ?>
        <?php while (have_posts()) : the_post(); ?>
            <article>
                <h2><a href="<?php the_permalink(); ?>"><?php the_title(); ?></a></h2>
                <?php the_excerpt(); ?>
            </article>
        <?php endwhile; ?>
    <?php endif; ?>
</div>

<?php get_footer(); ?>
```

---

## page.php

```php
<?php get_header(); ?>

<div class="container">
    <?php while (have_posts()) : the_post(); ?>
        <h1><?php the_title(); ?></h1>
        <div class="page-content">
            <?php the_content(); ?>
        </div>
    <?php endwhile; ?>
</div>

<?php get_footer(); ?>
```

---

## page-calculator.php

```php
<?php
/*
Template Name: Калькулятор
*/
get_header();
?>

<div class="container">
    <h1><?php the_title(); ?></h1>

    <div class="calculator-wrapper">
        <?php echo do_shortcode('[calculator]'); ?>
    </div>
</div>

<?php get_footer(); ?>
```

---

## assets/css/main.css

```css
/* Калькулятор */
.calculator {
    background: white;
    border-radius: 10px;
    padding: 30px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    max-width: 600px;
    margin: 0 auto;
}

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    margin-bottom: 5px;
    font-weight: bold;
}

.form-group input,
.form-group select {
    width: 100%;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 5px;
    font-size: 16px;
}

.form-group input:focus,
.form-group select:focus {
    outline: none;
    border-color: #3498db;
}

.btn-calculate {
    width: 100%;
    padding: 15px;
    background: #3498db;
    color: white;
    border: none;
    border-radius: 5px;
    font-size: 18px;
    cursor: pointer;
    transition: background 0.3s;
}

.btn-calculate:hover {
    background: #2980b9;
}

.result {
    margin-top: 20px;
    padding: 20px;
    background: #e8f5e9;
    border-radius: 5px;
    text-align: center;
    font-size: 24px;
    font-weight: bold;
}
```

---

## Активация темы

1. Помести папку `calculator-theme` в `wp-content/themes/`
2. Админка → Внешний вид → Темы
3. Активируй "Calculator Theme"
4. Внешний вид → Меню → Создай меню и привяжи к "Главное меню"

---

**Следующий урок →** [06-wp-custom-plugin.md](06-wp-custom-plugin.md)
