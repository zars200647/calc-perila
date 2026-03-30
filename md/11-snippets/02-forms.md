# Стилизация форм — готовые стили

## Базовые стили полей

```css
/* Сброс стилей */
input,
select,
textarea {
    font-family: inherit;
    font-size: inherit;
}

/* Базовый input */
.form-input {
    width: 100%;
    padding: 12px 16px;
    font-size: 16px;
    line-height: 1.5;
    color: #1f2937;
    background: white;
    border: 1px solid #d1d5db;
    border-radius: 8px;
    transition: border-color 0.2s, box-shadow 0.2s;
}

.form-input:focus {
    outline: none;
    border-color: #3b82f6;
    box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
}

.form-input::placeholder {
    color: #9ca3af;
}

.form-input:disabled {
    background: #f3f4f6;
    cursor: not-allowed;
}
```

---

## Label

```css
.form-label {
    display: block;
    margin-bottom: 6px;
    font-size: 14px;
    font-weight: 500;
    color: #374151;
}

.form-label--required::after {
    content: " *";
    color: #ef4444;
}
```

```html
<label class="form-label form-label--required">Имя</label>
<input type="text" class="form-input" required>
```

---

## Группа полей

```css
.form-group {
    margin-bottom: 20px;
}

.form-row {
    display: flex;
    gap: 16px;
}

.form-row .form-group {
    flex: 1;
}

@media (max-width: 640px) {
    .form-row {
        flex-direction: column;
    }
}
```

---

## Select

```css
.form-select {
    width: 100%;
    padding: 12px 40px 12px 16px;
    font-size: 16px;
    color: #1f2937;
    background: white url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' fill='none' viewBox='0 0 20 20'%3E%3Cpath stroke='%236b7280' stroke-linecap='round' stroke-linejoin='round' stroke-width='1.5' d='M6 8l4 4 4-4'/%3E%3C/svg%3E") no-repeat right 12px center;
    background-size: 20px;
    border: 1px solid #d1d5db;
    border-radius: 8px;
    appearance: none;
    cursor: pointer;
    transition: border-color 0.2s, box-shadow 0.2s;
}

.form-select:focus {
    outline: none;
    border-color: #3b82f6;
    box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
}
```

---

## Textarea

```css
.form-textarea {
    width: 100%;
    min-height: 120px;
    padding: 12px 16px;
    font-size: 16px;
    line-height: 1.5;
    color: #1f2937;
    background: white;
    border: 1px solid #d1d5db;
    border-radius: 8px;
    resize: vertical;
    transition: border-color 0.2s, box-shadow 0.2s;
}

.form-textarea:focus {
    outline: none;
    border-color: #3b82f6;
    box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
}
```

---

## Checkbox

```css
.form-checkbox {
    display: flex;
    align-items: flex-start;
    gap: 12px;
    cursor: pointer;
}

.form-checkbox input {
    width: 20px;
    height: 20px;
    margin: 2px 0 0 0;
    accent-color: #3b82f6;
    cursor: pointer;
}

.form-checkbox span {
    font-size: 14px;
    color: #374151;
    line-height: 1.5;
}

/* Кастомный checkbox */
.custom-checkbox {
    position: relative;
    display: flex;
    align-items: center;
    gap: 12px;
    cursor: pointer;
}

.custom-checkbox input {
    position: absolute;
    opacity: 0;
    cursor: pointer;
}

.custom-checkbox__box {
    width: 20px;
    height: 20px;
    background: white;
    border: 2px solid #d1d5db;
    border-radius: 4px;
    transition: all 0.2s;
}

.custom-checkbox input:checked + .custom-checkbox__box {
    background: #3b82f6;
    border-color: #3b82f6;
}

.custom-checkbox__box::after {
    content: "";
    position: absolute;
    display: none;
    left: 7px;
    top: 3px;
    width: 5px;
    height: 10px;
    border: solid white;
    border-width: 0 2px 2px 0;
    transform: rotate(45deg);
}

.custom-checkbox input:checked + .custom-checkbox__box::after {
    display: block;
}
```

---

## Radio

```css
.form-radio-group {
    display: flex;
    flex-direction: column;
    gap: 12px;
}

.form-radio {
    display: flex;
    align-items: center;
    gap: 12px;
    cursor: pointer;
}

.form-radio input {
    width: 20px;
    height: 20px;
    accent-color: #3b82f6;
    cursor: pointer;
}

/* Кастомный radio как кнопки */
.radio-buttons {
    display: flex;
    gap: 8px;
}

.radio-button {
    flex: 1;
}

.radio-button input {
    position: absolute;
    opacity: 0;
}

.radio-button label {
    display: block;
    padding: 12px 16px;
    text-align: center;
    background: white;
    border: 2px solid #d1d5db;
    border-radius: 8px;
    cursor: pointer;
    transition: all 0.2s;
}

.radio-button input:checked + label {
    background: #eff6ff;
    border-color: #3b82f6;
    color: #3b82f6;
}
```

---

## Range slider

```css
.form-range {
    width: 100%;
    height: 8px;
    background: #e5e7eb;
    border-radius: 4px;
    appearance: none;
    cursor: pointer;
}

.form-range::-webkit-slider-thumb {
    width: 24px;
    height: 24px;
    background: #3b82f6;
    border: none;
    border-radius: 50%;
    appearance: none;
    cursor: pointer;
    transition: transform 0.2s;
}

.form-range::-webkit-slider-thumb:hover {
    transform: scale(1.1);
}

/* С отображением значения */
.range-wrapper {
    position: relative;
}

.range-value {
    position: absolute;
    top: -30px;
    left: 50%;
    transform: translateX(-50%);
    padding: 4px 8px;
    background: #1f2937;
    color: white;
    font-size: 12px;
    border-radius: 4px;
}
```

---

## Number input с кнопками

```css
.number-input {
    display: flex;
    align-items: center;
}

.number-input__btn {
    width: 40px;
    height: 40px;
    background: #f3f4f6;
    border: 1px solid #d1d5db;
    font-size: 18px;
    cursor: pointer;
    transition: background 0.2s;
}

.number-input__btn:hover {
    background: #e5e7eb;
}

.number-input__btn:first-child {
    border-radius: 8px 0 0 8px;
}

.number-input__btn:last-child {
    border-radius: 0 8px 8px 0;
}

.number-input__field {
    width: 80px;
    height: 40px;
    padding: 0;
    text-align: center;
    border: 1px solid #d1d5db;
    border-left: none;
    border-right: none;
}

.number-input__field:focus {
    outline: none;
}
```

```html
<div class="number-input">
    <button type="button" class="number-input__btn">−</button>
    <input type="number" class="number-input__field" value="5" min="1" max="50">
    <button type="button" class="number-input__btn">+</button>
</div>
```

---

## Валидация

```css
/* Ошибка */
.form-input.is-error,
.form-input:invalid:not(:focus):not(:placeholder-shown) {
    border-color: #ef4444;
}

.form-input.is-error:focus {
    box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.1);
}

/* Успех */
.form-input.is-success,
.form-input:valid:not(:placeholder-shown) {
    border-color: #22c55e;
}

/* Сообщение об ошибке */
.form-error {
    margin-top: 6px;
    font-size: 13px;
    color: #ef4444;
}

.form-hint {
    margin-top: 6px;
    font-size: 13px;
    color: #6b7280;
}
```

```html
<div class="form-group">
    <label class="form-label">Email</label>
    <input type="email" class="form-input is-error">
    <p class="form-error">Введите корректный email</p>
</div>
```

---

## Полная форма калькулятора

```html
<form class="calc-form">
    <div class="form-row">
        <div class="form-group">
            <label class="form-label form-label--required">Длина (м)</label>
            <input type="number" class="form-input" name="length"
                   min="0.5" max="50" step="0.1" value="5" required>
        </div>
        <div class="form-group">
            <label class="form-label form-label--required">Высота (м)</label>
            <input type="number" class="form-input" name="height"
                   min="0.5" max="3" step="0.1" value="1.2" required>
        </div>
    </div>

    <div class="form-group">
        <label class="form-label">Материал</label>
        <select class="form-select" name="material">
            <option value="stainless">Нержавейка AISI 304</option>
            <option value="black">Чёрный металл</option>
            <option value="aluminum">Алюминий</option>
        </select>
    </div>

    <div class="form-group">
        <label class="form-label">Тип заполнения</label>
        <div class="radio-buttons">
            <div class="radio-button">
                <input type="radio" name="filling" id="glass" value="glass" checked>
                <label for="glass">Стекло</label>
            </div>
            <div class="radio-button">
                <input type="radio" name="filling" id="rods" value="rods">
                <label for="rods">Ригели</label>
            </div>
            <div class="radio-button">
                <input type="radio" name="filling" id="cable" value="cable">
                <label for="cable">Тросы</label>
            </div>
        </div>
    </div>

    <div class="form-group">
        <label class="form-label">Количество поворотов</label>
        <div class="number-input">
            <button type="button" class="number-input__btn" data-action="decrease">−</button>
            <input type="number" class="number-input__field" name="turns" value="0" min="0" max="10">
            <button type="button" class="number-input__btn" data-action="increase">+</button>
        </div>
    </div>

    <div class="form-group">
        <label class="form-checkbox">
            <input type="checkbox" name="mounting">
            <span>Включить монтаж (+30%)</span>
        </label>
    </div>

    <button type="submit" class="btn btn-primary btn-block">
        Рассчитать стоимость
    </button>
</form>
```
