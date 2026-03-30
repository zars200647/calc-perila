# Работа с базой данных

## Создание таблицы

```php
function create_orders_table() {
    global $wpdb;

    $table = $wpdb->prefix . 'calculator_orders';
    $charset = $wpdb->get_charset_collate();

    $sql = "CREATE TABLE $table (
        id INT AUTO_INCREMENT PRIMARY KEY,
        customer_name VARCHAR(100) NOT NULL,
        customer_phone VARCHAR(20) NOT NULL,
        customer_email VARCHAR(100),
        length FLOAT NOT NULL,
        height FLOAT NOT NULL,
        material VARCHAR(50) NOT NULL,
        type VARCHAR(50) NOT NULL,
        total FLOAT NOT NULL,
        status VARCHAR(20) DEFAULT 'new',
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
        updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    ) $charset;";

    require_once(ABSPATH . 'wp-admin/includes/upgrade.php');
    dbDelta($sql);
}

register_activation_hook(__FILE__, 'create_orders_table');
```

---

## CRUD операции

```php
global $wpdb;
$table = $wpdb->prefix . 'calculator_orders';

// CREATE
$wpdb->insert($table, [
    'customer_name' => 'Иван',
    'customer_phone' => '+7999...',
    'total' => 45000
]);
$id = $wpdb->insert_id;

// READ
$order = $wpdb->get_row(
    $wpdb->prepare("SELECT * FROM $table WHERE id = %d", $id)
);

$orders = $wpdb->get_results(
    "SELECT * FROM $table WHERE status = 'new' ORDER BY created_at DESC"
);

// UPDATE
$wpdb->update($table,
    ['status' => 'completed'],
    ['id' => $id]
);

// DELETE
$wpdb->delete($table, ['id' => $id]);
```

---

## Подготовленные запросы (защита от SQL-инъекций)

```php
$wpdb->prepare(
    "SELECT * FROM $table WHERE customer_name = %s AND total > %d",
    $name,
    $min_total
);

// %s - строка
// %d - целое число
// %f - дробное число
```

---

**Следующий урок →** [05-save-orders.md](05-save-orders.md)
