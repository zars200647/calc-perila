# Стили калькулятора

## CSS

```css
/* Калькулятор - контейнер */
.calculator {
    background: #fff;
    border-radius: 12px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.1);
    padding: 30px;
    max-width: 500px;
    margin: 40px auto;
}

.calculator__title {
    text-align: center;
    margin-bottom: 25px;
    color: #2c3e50;
}

.calculator__subtitle {
    margin: 20px 0 15px;
    color: #2c3e50;
}

.calculator__divider {
    border: none;
    border-top: 1px solid #eee;
    margin: 25px 0;
}

/* Строка с двумя полями */
.calculator__row {
    display: flex;
    gap: 15px;
}

.calculator__row .form-group {
    flex: 1;
}

/* Группа формы */
.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    margin-bottom: 6px;
    font-weight: 600;
    color: #555;
}

/* Поля ввода */
.form-group input,
.form-group select {
    width: 100%;
    padding: 12px 15px;
    border: 2px solid #e0e0e0;
    border-radius: 8px;
    font-size: 16px;
    transition: border-color 0.3s, box-shadow 0.3s;
}

.form-group input:focus,
.form-group select:focus {
    outline: none;
    border-color: #3498db;
    box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
}

.form-group input:invalid:not(:focus):not(:placeholder-shown) {
    border-color: #e74c3c;
}

/* Radio кнопки */
.radio-group {
    display: flex;
    gap: 20px;
}

.radio {
    display: flex;
    align-items: center;
    cursor: pointer;
}

.radio input {
    width: auto;
    margin-right: 8px;
}

/* Результат */
.calculator__result {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    border-radius: 10px;
    padding: 20px;
    color: white;
}

.result__row {
    display: flex;
    justify-content: space-between;
    margin-bottom: 8px;
}

.result__total {
    font-size: 24px;
    font-weight: bold;
    margin-bottom: 0;
    padding-top: 10px;
    border-top: 1px solid rgba(255,255,255,0.3);
}

/* Кнопки */
.btn {
    display: block;
    width: 100%;
    padding: 15px;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s;
}

.btn--primary {
    background: #3498db;
    color: white;
}

.btn--primary:hover {
    background: #2980b9;
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(52, 152, 219, 0.4);
}

.btn--primary:active {
    transform: translateY(0);
}

.btn:disabled {
    opacity: 0.7;
    cursor: not-allowed;
}

/* Успешная отправка */
.calculator__success {
    text-align: center;
    padding: 40px 20px;
}

.success__icon {
    width: 60px;
    height: 60px;
    background: #2ecc71;
    border-radius: 50%;
    color: white;
    font-size: 30px;
    line-height: 60px;
    margin: 0 auto 20px;
}

/* Адаптив */
@media (max-width: 480px) {
    .calculator {
        margin: 20px;
        padding: 20px;
    }

    .calculator__row {
        flex-direction: column;
        gap: 0;
    }

    .radio-group {
        flex-direction: column;
        gap: 10px;
    }
}
```

---

**Следующий урок →** [03-responsive.md](03-responsive.md)
