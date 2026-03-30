# HTML структура калькулятора

## Полный HTML

```html
<div class="calculator" id="calculator">
    <h2 class="calculator__title">Калькулятор перил</h2>

    <form class="calculator__form" id="calc-form">
        <!-- Размеры -->
        <div class="calculator__row">
            <div class="form-group">
                <label for="length">Длина (м)</label>
                <input type="number" id="length" name="length"
                       min="0.1" max="100" step="0.1" value="1" required>
            </div>
            <div class="form-group">
                <label for="height">Высота (м)</label>
                <input type="number" id="height" name="height"
                       min="0.5" max="5" step="0.1" value="1" required>
            </div>
        </div>

        <!-- Материал -->
        <div class="form-group">
            <label for="material">Материал</label>
            <select id="material" name="material" required>
                <option value="steel" data-price="8000">
                    Нержавеющая сталь — 8 000 ₽/м²
                </option>
                <option value="glass" data-price="12000">
                    Закалённое стекло — 12 000 ₽/м²
                </option>
                <option value="wood" data-price="5000">
                    Дерево — 5 000 ₽/м²
                </option>
            </select>
        </div>

        <!-- Тип -->
        <div class="form-group">
            <label>Тип ограждения</label>
            <div class="radio-group">
                <label class="radio">
                    <input type="radio" name="type" value="balcony" checked>
                    <span>Балкон / Терраса</span>
                </label>
                <label class="radio">
                    <input type="radio" name="type" value="stairs">
                    <span>Лестница (+30%)</span>
                </label>
            </div>
        </div>

        <!-- Результат -->
        <div class="calculator__result" id="result">
            <div class="result__row">
                <span>Площадь:</span>
                <span id="area">1 м²</span>
            </div>
            <div class="result__row result__total">
                <span>Итого:</span>
                <span id="total">8 000 ₽</span>
            </div>
        </div>

        <hr class="calculator__divider">

        <!-- Форма заявки -->
        <h3 class="calculator__subtitle">Оставить заявку</h3>

        <div class="form-group">
            <label for="name">Ваше имя</label>
            <input type="text" id="name" name="name"
                   placeholder="Иван Иванов" required>
        </div>

        <div class="form-group">
            <label for="phone">Телефон</label>
            <input type="tel" id="phone" name="phone"
                   placeholder="+7 (___) ___-__-__" required>
        </div>

        <div class="form-group">
            <label for="email">Email (необязательно)</label>
            <input type="email" id="email" name="email"
                   placeholder="email@example.com">
        </div>

        <button type="submit" class="btn btn--primary" id="submit-btn">
            Отправить заявку
        </button>
    </form>

    <!-- Сообщение об успехе -->
    <div class="calculator__success" id="success" style="display:none;">
        <div class="success__icon">✓</div>
        <h3>Заявка отправлена!</h3>
        <p>Мы свяжемся с вами в ближайшее время.</p>
        <button type="button" class="btn" id="reset-btn">
            Новый расчёт
        </button>
    </div>
</div>
```

---

## Семантика

- `form` для формы
- `label` связаны с `input` через `for/id`
- `required` для обязательных полей
- `min/max/step` для валидации чисел
- `placeholder` как подсказка

---

**Следующий урок →** [02-css-calc.md](02-css-calc.md)
