# Сохранение заказов

## Админ-панель для заказов

```php
// Добавление меню
add_action('admin_menu', function() {
    add_menu_page(
        'Заказы калькулятора',
        'Заказы',
        'manage_options',
        'calculator-orders',
        'render_orders_page',
        'dashicons-clipboard',
        30
    );
});

function render_orders_page() {
    global $wpdb;
    $table = $wpdb->prefix . 'calculator_orders';
    $orders = $wpdb->get_results("SELECT * FROM $table ORDER BY created_at DESC LIMIT 50");
    ?>
    <div class="wrap">
        <h1>Заказы калькулятора</h1>
        <table class="wp-list-table widefat fixed striped">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Дата</th>
                    <th>Клиент</th>
                    <th>Телефон</th>
                    <th>Размеры</th>
                    <th>Сумма</th>
                    <th>Статус</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($orders as $order): ?>
                <tr>
                    <td><?php echo $order->id; ?></td>
                    <td><?php echo date('d.m.Y H:i', strtotime($order->created_at)); ?></td>
                    <td><?php echo esc_html($order->customer_name); ?></td>
                    <td><?php echo esc_html($order->customer_phone); ?></td>
                    <td><?php echo $order->length; ?>м × <?php echo $order->height; ?>м</td>
                    <td><?php echo number_format($order->total, 0, ',', ' '); ?> ₽</td>
                    <td><?php echo esc_html($order->status); ?></td>
                </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    </div>
    <?php
}
```

---

## Экспорт в CSV

```php
add_action('admin_init', function() {
    if (isset($_GET['export_orders']) && current_user_can('manage_options')) {
        global $wpdb;
        $table = $wpdb->prefix . 'calculator_orders';
        $orders = $wpdb->get_results("SELECT * FROM $table ORDER BY created_at DESC");

        header('Content-Type: text/csv; charset=utf-8');
        header('Content-Disposition: attachment; filename=orders.csv');

        $output = fopen('php://output', 'w');
        fprintf($output, chr(0xEF).chr(0xBB).chr(0xBF)); // UTF-8 BOM

        fputcsv($output, ['ID', 'Дата', 'Имя', 'Телефон', 'Email', 'Размеры', 'Материал', 'Сумма', 'Статус']);

        foreach ($orders as $order) {
            fputcsv($output, [
                $order->id,
                $order->created_at,
                $order->customer_name,
                $order->customer_phone,
                $order->customer_email,
                "{$order->length}x{$order->height}",
                $order->material,
                $order->total,
                $order->status
            ]);
        }

        fclose($output);
        exit;
    }
});
```

---

**Блок 06-calculator завершён!**

**Следующий блок →** [../07-integration/](../07-integration/)
