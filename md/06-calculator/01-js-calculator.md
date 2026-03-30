# JavaScript калькулятора

## Полный код

```javascript
class Calculator {
    constructor() {
        this.prices = {
            steel: 8000,
            glass: 12000,
            wood: 5000
        };

        this.coefficients = {
            balcony: 1.0,
            stairs: 1.3
        };

        this.init();
    }

    init() {
        // Элементы
        this.lengthInput = document.getElementById('length');
        this.heightInput = document.getElementById('height');
        this.materialSelect = document.getElementById('material');
        this.typeRadios = document.querySelectorAll('input[name="type"]');
        this.areaSpan = document.getElementById('area');
        this.totalSpan = document.getElementById('total');
        this.form = document.getElementById('calc-form');

        // Слушатели
        this.lengthInput.addEventListener('input', () => this.calculate());
        this.heightInput.addEventListener('input', () => this.calculate());
        this.materialSelect.addEventListener('change', () => this.calculate());
        this.typeRadios.forEach(radio => {
            radio.addEventListener('change', () => this.calculate());
        });

        this.form.addEventListener('submit', (e) => this.handleSubmit(e));

        // Начальный расчёт
        this.calculate();
    }

    calculate() {
        const length = parseFloat(this.lengthInput.value) || 0;
        const height = parseFloat(this.heightInput.value) || 0;
        const material = this.materialSelect.value;
        const type = document.querySelector('input[name="type"]:checked')?.value || 'balcony';

        const area = length * height;
        const pricePerSqm = this.prices[material] || 8000;
        const coefficient = this.coefficients[type] || 1;
        const total = Math.round(area * pricePerSqm * coefficient);

        this.areaSpan.textContent = area.toFixed(2) + ' м²';
        this.totalSpan.textContent = this.formatPrice(total);

        return { area, total };
    }

    formatPrice(num) {
        return num.toLocaleString('ru-RU') + ' ₽';
    }

    handleSubmit(e) {
        e.preventDefault();

        const { total } = this.calculate();

        const data = {
            name: document.getElementById('name').value,
            phone: document.getElementById('phone').value,
            email: document.getElementById('email').value,
            length: this.lengthInput.value,
            height: this.heightInput.value,
            material: this.materialSelect.value,
            type: document.querySelector('input[name="type"]:checked').value,
            total: total
        };

        this.sendOrder(data);
    }

    async sendOrder(data) {
        const btn = document.getElementById('submit-btn');
        btn.disabled = true;
        btn.textContent = 'Отправка...';

        try {
            const response = await fetch(calcData.ajaxUrl, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: new URLSearchParams({
                    action: 'submit_order',
                    nonce: calcData.nonce,
                    ...data
                })
            });

            const result = await response.json();

            if (result.success) {
                document.getElementById('calc-form').style.display = 'none';
                document.getElementById('success').style.display = 'block';
            } else {
                alert('Ошибка: ' + result.data.message);
            }
        } catch (error) {
            alert('Ошибка сети');
        } finally {
            btn.disabled = false;
            btn.textContent = 'Отправить заявку';
        }
    }
}

// Инициализация
document.addEventListener('DOMContentLoaded', () => {
    new Calculator();
});
```

---

**Следующий урок →** [02-php-backend.md](02-php-backend.md)
