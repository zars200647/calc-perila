# Задание: AJAX отправка заказа

## Цель
Реализовать отправку данных заказа на сервер через AJAX.

---

## Требования

### Frontend (JavaScript)
- [ ] Сбор данных формы
- [ ] Валидация перед отправкой
- [ ] AJAX-запрос на сервер
- [ ] Обработка ответа (успех/ошибка)
- [ ] Визуальная обратная связь (лоадер, сообщения)

### Backend (PHP)
- [ ] Приём POST-запроса
- [ ] Проверка nonce (WordPress)
- [ ] Валидация данных
- [ ] Сохранение в БД
- [ ] Отправка email
- [ ] JSON-ответ

---

## Пошаговый план

### Шаг 1: HTML формы заказа
```html
<form id="order-form">
    <input type="text" name="client_name" placeholder="Ваше имя" required>
    <input type="tel" name="client_phone" placeholder="Телефон" required>
    <input type="email" name="client_email" placeholder="Email">
    <textarea name="comment" placeholder="Комментарий"></textarea>

    <!-- Скрытые поля с расчётом -->
    <input type="hidden" name="calc_data" id="calc-data">

    <button type="submit">Отправить заказ</button>
</form>

<div id="order-status"></div>
```

### Шаг 2: JavaScript отправки
```javascript
document.getElementById('order-form').addEventListener('submit', function(e) {
    e.preventDefault();

    const form = this;
    const statusEl = document.getElementById('order-status');
    const submitBtn = form.querySelector('button[type="submit"]');

    // Собираем данные расчёта
    document.getElementById('calc-data').value = JSON.stringify(calculate());

    // Показываем лоадер
    submitBtn.disabled = true;
    submitBtn.textContent = 'Отправка...';
    statusEl.innerHTML = '';

    // Отправляем
    fetch(ajaxUrl, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: new URLSearchParams({
            action: 'submit_order',
            nonce: orderNonce,
            ...Object.fromEntries(new FormData(form))
        })
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            statusEl.innerHTML = '<p class="success">Заказ отправлен! Номер: ' + data.order_id + '</p>';
            form.reset();
        } else {
            statusEl.innerHTML = '<p class="error">' + data.message + '</p>';
        }
    })
    .catch(error => {
        statusEl.innerHTML = '<p class="error">Ошибка сети. Попробуйте позже.</p>';
    })
    .finally(() => {
        submitBtn.disabled = false;
        submitBtn.textContent = 'Отправить заказ';
    });
});
```

### Шаг 3: PHP обработчик (WordPress)
```php
add_action('wp_ajax_submit_order', 'handle_order_submit');
add_action('wp_ajax_nopriv_submit_order', 'handle_order_submit');

function handle_order_submit() {
    // Проверка nonce
    if (!wp_verify_nonce($_POST['nonce'], 'order_nonce')) {
        wp_send_json(['success' => false, 'message' => 'Ошибка безопасности']);
    }

    // Валидация
    $name = sanitize_text_field($_POST['client_name'] ?? '');
    $phone = sanitize_text_field($_POST['client_phone'] ?? '');
    $email = sanitize_email($_POST['client_email'] ?? '');

    if (empty($name) || empty($phone)) {
        wp_send_json(['success' => false, 'message' => 'Заполните обязательные поля']);
    }

    // Сохранение (см. урок 05-save-orders.md)
    $order_id = save_order_to_db($name, $phone, $email, $_POST['calc_data'], $_POST['comment']);

    // Email уведомление
    send_order_notification($order_id);

    wp_send_json([
        'success' => true,
        'order_id' => $order_id,
        'message' => 'Заказ успешно отправлен'
    ]);
}
```

### Шаг 4: Валидация телефона
```javascript
function validatePhone(phone) {
    // Удаляем всё кроме цифр
    const digits = phone.replace(/\D/g, '');
    // Проверяем длину (10-11 цифр для России)
    return digits.length >= 10 && digits.length <= 11;
}

// Использование
if (!validatePhone(form.client_phone.value)) {
    statusEl.innerHTML = '<p class="error">Введите корректный номер телефона</p>';
    return;
}
```

---

## Критерии выполнения

| Критерий | Выполнено |
|----------|-----------|
| Форма отправляется без перезагрузки страницы | ⬜ |
| Показывается индикатор загрузки | ⬜ |
| Валидация на клиенте работает | ⬜ |
| PHP проверяет nonce | ⬜ |
| Данные сохраняются в БД | ⬜ |
| Приходит email уведомление | ⬜ |
| Показывается сообщение об успехе с номером заказа | ⬜ |
| Ошибки отображаются пользователю | ⬜ |

---

## Тестирование

### Тест 1: Успешная отправка
1. Заполни все поля корректно
2. Нажми "Отправить"
3. Должен появиться номер заказа
4. Проверь БД — запись должна быть
5. Проверь почту — письмо должно прийти

### Тест 2: Пустые поля
1. Оставь имя или телефон пустым
2. Нажми "Отправить"
3. Должна появиться ошибка валидации

### Тест 3: Ошибка сети
1. Отключи интернет или останови сервер
2. Попробуй отправить
3. Должно появиться сообщение об ошибке сети

---

**После выполнения →** Переходи к [../../07-integration/00-reverse-proxy.md](../../07-integration/00-reverse-proxy.md)
