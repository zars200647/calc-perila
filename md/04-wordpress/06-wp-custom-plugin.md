# Создание плагина калькулятора

## Структура плагина

```
calculator-plugin/
├── calculator-plugin.php      # Главный файл
├── includes/
│   ├── class-calculator.php   # Основной класс
│   └── class-ajax.php         # AJAX-обработчики
├── assets/
│   ├── css/calculator.css
│   └── js/calculator.js
└── templates/
    └── calculator-form.php    # Шаблон формы
```

---

## calculator-plugin.php

```php
<?php
/*
Plugin Name: Calculator Plugin
Description: Калькулятор перил и ограждений
Version: 1.0
Author: Developer
Text Domain: calculator-plugin
*/

if (!defined('ABSPATH')) exit;

define('CALC_PLUGIN_PATH', plugin_dir_path(__FILE__));
define('CALC_PLUGIN_URL', plugin_dir_url(__FILE__));

// Подключение файлов
require_once CALC_PLUGIN_PATH . 'includes/class-calculator.php';
require_once CALC_PLUGIN_PATH . 'includes/class-ajax.php';

// Инициализация
function calculator_init() {
    $calculator = new Calculator();
    $calculator->init();

    $ajax = new Calculator_Ajax();
    $ajax->init();
}
add_action('plugins_loaded', 'calculator_init');

// Создание таблицы при активации
register_activation_hook(__FILE__, 'calculator_activate');

function calculator_activate() {
    global $wpdb;

    $table = $wpdb->prefix . 'calculator_orders';
    $charset = $wpdb->get_charset_collate();

    $sql = "CREATE TABLE IF NOT EXISTS $table (
        id INT AUTO_INCREMENT PRIMARY KEY,
        customer_name VARCHAR(100),
        customer_phone VARCHAR(20),
        customer_email VARCHAR(100),
        length FLOAT,
        height FLOAT,
        material VARCHAR(50),
        type VARCHAR(50),
        total FLOAT,
        status VARCHAR(20) DEFAULT 'new',
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP
    ) $charset;";

    require_once ABSPATH . 'wp-admin/includes/upgrade.php';
    dbDelta($sql);
}
```

---

## includes/class-calculator.php

```php
<?php

class Calculator {

    private $prices = array(
        'steel' => 8000,
        'glass' => 12000,
        'wood' => 5000,
    );

    private $coefficients = array(
        'balcony' => 1.0,
        'stairs' => 1.3,
    );

    public function init() {
        add_shortcode('calculator', array($this, 'render_shortcode'));
        add_action('wp_enqueue_scripts', array($this, 'enqueue_assets'));
    }

    public function enqueue_assets() {
        wp_enqueue_style('calculator-css', CALC_PLUGIN_URL . 'assets/css/calculator.css', array(), '1.0');
        wp_enqueue_script('calculator-js', CALC_PLUGIN_URL . 'assets/js/calculator.js', array('jquery'), '1.0', true);

        wp_localize_script('calculator-js', 'calcData', array(
            'ajaxUrl' => admin_url('admin-ajax.php'),
            'nonce' => wp_create_nonce('calculator_nonce'),
            'prices' => $this->prices,
            'coefficients' => $this->coefficients,
        ));
    }

    public function render_shortcode($atts) {
        ob_start();
        include CALC_PLUGIN_PATH . 'templates/calculator-form.php';
        return ob_get_clean();
    }

    public function calculate($length, $height, $material, $type) {
        $area = $length * $height;
        $price = $this->prices[$material] ?? 8000;
        $coef = $this->coefficients[$type] ?? 1.0;

        return round($area * $price * $coef);
    }
}
```

---

## includes/class-ajax.php

```php
<?php

class Calculator_Ajax {

    public function init() {
        add_action('wp_ajax_calculate_price', array($this, 'calculate'));
        add_action('wp_ajax_nopriv_calculate_price', array($this, 'calculate'));

        add_action('wp_ajax_submit_order', array($this, 'submit_order'));
        add_action('wp_ajax_nopriv_submit_order', array($this, 'submit_order'));
    }

    public function calculate() {
        check_ajax_referer('calculator_nonce', 'nonce');

        $length = floatval($_POST['length']);
        $height = floatval($_POST['height']);
        $material = sanitize_text_field($_POST['material']);
        $type = sanitize_text_field($_POST['type']);

        $calculator = new Calculator();
        $total = $calculator->calculate($length, $height, $material, $type);

        wp_send_json_success(array(
            'total' => $total,
            'formatted' => number_format($total, 0, ',', ' ') . ' ₽',
            'area' => $length * $height,
        ));
    }

    public function submit_order() {
        check_ajax_referer('calculator_nonce', 'nonce');

        global $wpdb;

        $data = array(
            'customer_name' => sanitize_text_field($_POST['name']),
            'customer_phone' => sanitize_text_field($_POST['phone']),
            'customer_email' => sanitize_email($_POST['email']),
            'length' => floatval($_POST['length']),
            'height' => floatval($_POST['height']),
            'material' => sanitize_text_field($_POST['material']),
            'type' => sanitize_text_field($_POST['type']),
            'total' => floatval($_POST['total']),
        );

        $result = $wpdb->insert($wpdb->prefix . 'calculator_orders', $data);

        if ($result) {
            // Отправка email
            $this->send_notification($data);
            wp_send_json_success(array('message' => 'Заявка отправлена!'));
        } else {
            wp_send_json_error(array('message' => 'Ошибка сохранения'));
        }
    }

    private function send_notification($data) {
        $to = get_option('admin_email');
        $subject = 'Новая заявка на расчёт перил';
        $message = "Имя: {$data['customer_name']}\n";
        $message .= "Телефон: {$data['customer_phone']}\n";
        $message .= "Email: {$data['customer_email']}\n";
        $message .= "Размеры: {$data['length']}м × {$data['height']}м\n";
        $message .= "Материал: {$data['material']}\n";
        $message .= "Итого: {$data['total']} ₽\n";

        wp_mail($to, $subject, $message);
    }
}
```

---

## templates/calculator-form.php

```php
<div class="calculator" id="calculator">
    <form id="calc-form">
        <div class="form-group">
            <label for="length">Длина (м)</label>
            <input type="number" id="length" name="length" min="0.1" step="0.1" value="1" required>
        </div>

        <div class="form-group">
            <label for="height">Высота (м)</label>
            <input type="number" id="height" name="height" min="0.5" step="0.1" value="1" required>
        </div>

        <div class="form-group">
            <label for="material">Материал</label>
            <select id="material" name="material">
                <option value="steel">Нержавеющая сталь — 8 000 ₽/м²</option>
                <option value="glass">Стекло — 12 000 ₽/м²</option>
                <option value="wood">Дерево — 5 000 ₽/м²</option>
            </select>
        </div>

        <div class="form-group">
            <label>Тип ограждения</label>
            <div class="radio-group">
                <label><input type="radio" name="type" value="balcony" checked> Балкон</label>
                <label><input type="radio" name="type" value="stairs"> Лестница (+30%)</label>
            </div>
        </div>

        <div class="result" id="result">
            <span class="label">Стоимость:</span>
            <span class="value" id="total">0 ₽</span>
        </div>

        <hr>

        <h3>Оставить заявку</h3>

        <div class="form-group">
            <label for="name">Ваше имя</label>
            <input type="text" id="name" name="name" required>
        </div>

        <div class="form-group">
            <label for="phone">Телефон</label>
            <input type="tel" id="phone" name="phone" required>
        </div>

        <div class="form-group">
            <label for="email">Email</label>
            <input type="email" id="email" name="email">
        </div>

        <button type="submit" class="btn-calculate">Отправить заявку</button>
    </form>

    <div id="success-message" style="display:none;">
        <p>Спасибо! Ваша заявка принята. Мы свяжемся с вами в ближайшее время.</p>
    </div>
</div>
```

---

## assets/js/calculator.js

```javascript
jQuery(document).ready(function($) {

    function calculate() {
        var length = parseFloat($('#length').val()) || 0;
        var height = parseFloat($('#height').val()) || 0;
        var material = $('#material').val();
        var type = $('input[name="type"]:checked').val();

        var area = length * height;
        var price = calcData.prices[material] || 8000;
        var coef = calcData.coefficients[type] || 1;
        var total = Math.round(area * price * coef);

        $('#total').text(total.toLocaleString('ru-RU') + ' ₽');
    }

    // Расчёт при изменении полей
    $('#length, #height, #material').on('input change', calculate);
    $('input[name="type"]').on('change', calculate);

    // Начальный расчёт
    calculate();

    // Отправка формы
    $('#calc-form').on('submit', function(e) {
        e.preventDefault();

        var formData = {
            action: 'submit_order',
            nonce: calcData.nonce,
            name: $('#name').val(),
            phone: $('#phone').val(),
            email: $('#email').val(),
            length: $('#length').val(),
            height: $('#height').val(),
            material: $('#material').val(),
            type: $('input[name="type"]:checked').val(),
            total: parseFloat($('#total').text().replace(/\s/g, ''))
        };

        $.post(calcData.ajaxUrl, formData, function(response) {
            if (response.success) {
                $('#calc-form').hide();
                $('#success-message').show();
            } else {
                alert(response.data.message);
            }
        });
    });
});
```

---

## Активация плагина

1. Помести папку `calculator-plugin` в `wp-content/plugins/`
2. Админка → Плагины → Активируй "Calculator Plugin"
3. Создай страницу "Калькулятор" с шаблоном "Калькулятор"
4. Или вставь шорткод `[calculator]` на любую страницу

---

**Блок 04-wordpress завершён!**

**Следующий блок →** [../05-frontend/](../05-frontend/)
