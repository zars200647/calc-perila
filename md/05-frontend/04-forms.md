# Работа с формами

## Атрибуты валидации

```html
<input type="text" required>                    <!-- Обязательное -->
<input type="number" min="1" max="100">         <!-- Диапазон -->
<input type="text" minlength="2" maxlength="50"> <!-- Длина -->
<input type="email">                            <!-- Email формат -->
<input type="tel" pattern="[0-9+\-\s()]+">      <!-- Паттерн -->
```

---

## Стили состояний

```css
input:valid {
    border-color: #2ecc71;
}

input:invalid:not(:placeholder-shown) {
    border-color: #e74c3c;
}

input:focus {
    outline: none;
    border-color: #3498db;
}

input:disabled {
    background: #f5f5f5;
    cursor: not-allowed;
}
```

---

## Маска ввода телефона

```javascript
const phoneInput = document.getElementById('phone');

phoneInput.addEventListener('input', function(e) {
    let value = e.target.value.replace(/\D/g, '');
    let formatted = '';

    if (value.length > 0) {
        formatted = '+7 ';
    }
    if (value.length > 1) {
        formatted += '(' + value.substring(1, 4);
    }
    if (value.length > 4) {
        formatted += ') ' + value.substring(4, 7);
    }
    if (value.length > 7) {
        formatted += '-' + value.substring(7, 9);
    }
    if (value.length > 9) {
        formatted += '-' + value.substring(9, 11);
    }

    e.target.value = formatted;
});
```

---

## Prevent default

```javascript
form.addEventListener('submit', function(e) {
    e.preventDefault(); // Отменить стандартную отправку

    // Своя логика отправки
    sendFormData();
});
```

---

**Блок 05-frontend завершён!**

**Следующий блок →** [../06-calculator/](../06-calculator/)
