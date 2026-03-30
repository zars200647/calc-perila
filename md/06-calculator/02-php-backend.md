# PHP бэкенд

## Обработка заявки

```php
<?php

class Order_Handler {

    public function __construct() {
        add_action('wp_ajax_submit_order', [$this, 'handle']);
        add_action('wp_ajax_nopriv_submit_order', [$this, 'handle']);
    }

    public function handle() {
        // Проверка nonce
        if (!wp_verify_nonce($_POST['nonce'], 'calculator_nonce')) {
            wp_send_json_error(['message' => 'Ошибка безопасности']);
        }

        // Валидация
        $name = sanitize_text_field($_POST['name']);
        $phone = sanitize_text_field($_POST['phone']);
        $email = sanitize_email($_POST['email']);

        if (empty($name) || empty($phone)) {
            wp_send_json_error(['message' => 'Заполните обязательные поля']);
        }

        // Сохранение в БД
        $order_id = $this->save_order($_POST);

        if (!$order_id) {
            wp_send_json_error(['message' => 'Ошибка сохранения']);
        }

        // Отправка уведомлений
        $this->send_admin_notification($order_id, $_POST);
        $this->send_client_notification($_POST);

        wp_send_json_success([
            'message' => 'Заявка принята',
            'order_id' => $order_id
        ]);
    }

    private function save_order($data) {
        global $wpdb;

        $result = $wpdb->insert(
            $wpdb->prefix . 'calculator_orders',
            [
                'customer_name' => sanitize_text_field($data['name']),
                'customer_phone' => sanitize_text_field($data['phone']),
                'customer_email' => sanitize_email($data['email']),
                'length' => floatval($data['length']),
                'height' => floatval($data['height']),
                'material' => sanitize_text_field($data['material']),
                'type' => sanitize_text_field($data['type']),
                'total' => floatval($data['total']),
                'status' => 'new'
            ]
        );

        return $result ? $wpdb->insert_id : false;
    }

    private function send_admin_notification($order_id, $data) {
        $to = get_option('admin_email');
        $subject = 'Новая заявка #' . $order_id;

        $message = "Новая заявка на расчёт перил\n\n";
        $message .= "Клиент: {$data['name']}\n";
        $message .= "Телефон: {$data['phone']}\n";
        $message .= "Email: {$data['email']}\n";
        $message .= "Размеры: {$data['length']}м × {$data['height']}м\n";
        $message .= "Материал: {$data['material']}\n";
        $message .= "Сумма: {$data['total']} ₽\n";

        wp_mail($to, $subject, $message);
    }

    private function send_client_notification($data) {
        if (empty($data['email'])) return;

        $to = sanitize_email($data['email']);
        $subject = 'Ваша заявка принята';

        $message = "Здравствуйте, {$data['name']}!\n\n";
        $message .= "Ваша заявка на расчёт перил принята.\n";
        $message .= "Сумма: {$data['total']} ₽\n\n";
        $message .= "Мы свяжемся с вами в ближайшее время.";

        wp_mail($to, $subject, $message);
    }
}

new Order_Handler();
```

---

**Следующий урок →** [03-ajax.md](03-ajax.md)
