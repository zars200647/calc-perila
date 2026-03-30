# Плагины WordPress: Основы

## Структура плагина

Минимальный плагин — один файл:

```php
<?php
/*
Plugin Name: Calculator Plugin
Plugin URI: https://example.com
Description: Калькулятор перил и ограждений
Version: 1.0
Author: Developer
Author URI: https://example.com
Text Domain: calculator-plugin
*/

// Защита от прямого доступа
if (!defined('ABSPATH')) {
    exit;
}

// Код плагина...
```

---

## Хуки: Actions и Filters

### Actions — выполнить код

```php
// Выполнить при инициализации WP
add_action('init', 'my_init_function');

function my_init_function() {
    // Код выполнится при каждой загрузке
}

// Выполнить при активации плагина
register_activation_hook(__FILE__, 'my_plugin_activate');

function my_plugin_activate() {
    // Создать таблицы, настройки...
}

// При деактивации
register_deactivation_hook(__FILE__, 'my_plugin_deactivate');
```

### Filters — изменить данные

```php
// Изменить контент записи
add_filter('the_content', 'add_calculator_to_content');

function add_calculator_to_content($content) {
    if (is_page('calculator')) {
        $content .= '<div id="calculator">...</div>';
    }
    return $content;
}
```

---

## Шорткоды

Шорткод — короткий код для вставки в контент: `[calculator]`

```php
// Регистрация шорткода
add_shortcode('calculator', 'render_calculator');

function render_calculator($atts) {
    // Атрибуты с значениями по умолчанию
    $atts = shortcode_atts(array(
        'type' => 'full',
        'color' => 'blue',
    ), $atts);

    // Генерируем HTML
    ob_start();
    ?>
    <div class="calculator" data-type="<?php echo esc_attr($atts['type']); ?>">
        <h3>Калькулятор перил</h3>
        <!-- Форма калькулятора -->
    </div>
    <?php
    return ob_get_clean();
}
```

Использование: `[calculator type="simple" color="green"]`

---

## Подключение скриптов и стилей

```php
add_action('wp_enqueue_scripts', 'calculator_assets');

function calculator_assets() {
    // Стили
    wp_enqueue_style(
        'calculator-style',
        plugin_dir_url(__FILE__) . 'assets/css/calculator.css',
        array(),
        '1.0'
    );

    // Скрипты
    wp_enqueue_script(
        'calculator-script',
        plugin_dir_url(__FILE__) . 'assets/js/calculator.js',
        array('jquery'),
        '1.0',
        true
    );

    // Передача данных в JS
    wp_localize_script('calculator-script', 'calculatorData', array(
        'ajaxUrl' => admin_url('admin-ajax.php'),
        'nonce' => wp_create_nonce('calculator_nonce'),
    ));
}
```

---

## AJAX в WordPress

### PHP-обработчик

```php
// Для авторизованных пользователей
add_action('wp_ajax_calculate_price', 'ajax_calculate_price');
// Для неавторизованных
add_action('wp_ajax_nopriv_calculate_price', 'ajax_calculate_price');

function ajax_calculate_price() {
    // Проверка nonce
    check_ajax_referer('calculator_nonce', 'nonce');

    // Получение данных
    $length = floatval($_POST['length']);
    $material = sanitize_text_field($_POST['material']);

    // Расчёт
    $prices = array('steel' => 8000, 'glass' => 12000, 'wood' => 5000);
    $total = $length * $prices[$material];

    // Ответ
    wp_send_json_success(array(
        'total' => $total,
        'formatted' => number_format($total, 0, ',', ' ') . ' ₽'
    ));
}
```

### JavaScript

```javascript
jQuery(document).ready(function($) {
    $('#calculate-btn').on('click', function() {
        $.ajax({
            url: calculatorData.ajaxUrl,
            type: 'POST',
            data: {
                action: 'calculate_price',
                nonce: calculatorData.nonce,
                length: $('#length').val(),
                material: $('#material').val()
            },
            success: function(response) {
                if (response.success) {
                    $('#result').text(response.data.formatted);
                }
            }
        });
    });
});
```

---

## Работа с базой данных

```php
global $wpdb;

// Получить данные
$results = $wpdb->get_results(
    "SELECT * FROM {$wpdb->prefix}orders WHERE status = 'new'"
);

// Вставить данные
$wpdb->insert(
    $wpdb->prefix . 'orders',
    array(
        'customer_name' => $name,
        'total' => $total,
        'created_at' => current_time('mysql')
    ),
    array('%s', '%f', '%s')
);

// Обновить
$wpdb->update(
    $wpdb->prefix . 'orders',
    array('status' => 'completed'),
    array('id' => $order_id),
    array('%s'),
    array('%d')
);

// Подготовленный запрос (защита от SQL-инъекций)
$order = $wpdb->get_row(
    $wpdb->prepare(
        "SELECT * FROM {$wpdb->prefix}orders WHERE id = %d",
        $order_id
    )
);
```

---

## Создание таблиц при активации

```php
register_activation_hook(__FILE__, 'create_orders_table');

function create_orders_table() {
    global $wpdb;

    $table_name = $wpdb->prefix . 'calculator_orders';
    $charset_collate = $wpdb->get_charset_collate();

    $sql = "CREATE TABLE $table_name (
        id mediumint(9) NOT NULL AUTO_INCREMENT,
        customer_name varchar(100) NOT NULL,
        customer_email varchar(100) NOT NULL,
        customer_phone varchar(20),
        length float NOT NULL,
        height float NOT NULL,
        material varchar(50) NOT NULL,
        total float NOT NULL,
        status varchar(20) DEFAULT 'new',
        created_at datetime DEFAULT CURRENT_TIMESTAMP,
        PRIMARY KEY  (id)
    ) $charset_collate;";

    require_once(ABSPATH . 'wp-admin/includes/upgrade.php');
    dbDelta($sql);
}
```

---

## Страница настроек плагина

```php
// Добавить пункт меню
add_action('admin_menu', 'calculator_admin_menu');

function calculator_admin_menu() {
    add_menu_page(
        'Калькулятор',           // Заголовок страницы
        'Калькулятор',           // Название в меню
        'manage_options',         // Права доступа
        'calculator-settings',    // Slug
        'calculator_settings_page', // Функция вывода
        'dashicons-calculator',   // Иконка
        30                        // Позиция
    );
}

function calculator_settings_page() {
    ?>
    <div class="wrap">
        <h1>Настройки калькулятора</h1>
        <form method="post" action="options.php">
            <?php
            settings_fields('calculator_options');
            do_settings_sections('calculator-settings');
            submit_button();
            ?>
        </form>
    </div>
    <?php
}

// Регистрация настроек
add_action('admin_init', 'calculator_settings_init');

function calculator_settings_init() {
    register_setting('calculator_options', 'calculator_price_steel');
    register_setting('calculator_options', 'calculator_price_glass');

    add_settings_section(
        'calculator_prices',
        'Цены',
        null,
        'calculator-settings'
    );

    add_settings_field(
        'price_steel',
        'Цена нержавейки (₽/м²)',
        'field_price_steel',
        'calculator-settings',
        'calculator_prices'
    );
}

function field_price_steel() {
    $value = get_option('calculator_price_steel', 8000);
    echo '<input type="number" name="calculator_price_steel" value="' . esc_attr($value) . '">';
}
```

---

## Чеклист

- [ ] Понимаю структуру плагина
- [ ] Умею создавать шорткоды
- [ ] Умею подключать скрипты и стили
- [ ] Понимаю как работает AJAX в WordPress
- [ ] Умею работать с $wpdb

---

**Следующий урок →** [05-wp-custom-theme.md](05-wp-custom-theme.md)
