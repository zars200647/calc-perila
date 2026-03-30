# CSS карточки — готовые стили

## Базовая карточка

```css
.card {
    background: white;
    border-radius: 12px;
    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
    overflow: hidden;
}

.card-body {
    padding: 20px;
}

.card-title {
    margin: 0 0 12px;
    font-size: 18px;
    font-weight: 600;
}

.card-text {
    margin: 0;
    color: #6b7280;
    line-height: 1.5;
}
```

```html
<div class="card">
    <div class="card-body">
        <h3 class="card-title">Заголовок</h3>
        <p class="card-text">Описание карточки</p>
    </div>
</div>
```

---

## Карточка с изображением

```css
.card-img {
    width: 100%;
    height: 200px;
    object-fit: cover;
}

.card-img-top {
    border-radius: 12px 12px 0 0;
}
```

```html
<div class="card">
    <img src="image.jpg" alt="" class="card-img card-img-top">
    <div class="card-body">
        <h3 class="card-title">Заголовок</h3>
        <p class="card-text">Описание</p>
    </div>
</div>
```

---

## Карточка товара/материала

```css
.product-card {
    background: white;
    border-radius: 16px;
    box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
    overflow: hidden;
    transition: transform 0.2s, box-shadow 0.2s;
}

.product-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 10px 20px -5px rgba(0, 0, 0, 0.15);
}

.product-card__image {
    width: 100%;
    height: 200px;
    object-fit: cover;
}

.product-card__body {
    padding: 20px;
}

.product-card__title {
    margin: 0 0 8px;
    font-size: 18px;
    font-weight: 600;
    color: #1f2937;
}

.product-card__description {
    margin: 0 0 16px;
    font-size: 14px;
    color: #6b7280;
    line-height: 1.5;
}

.product-card__price {
    font-size: 24px;
    font-weight: 700;
    color: #3b82f6;
}

.product-card__price-unit {
    font-size: 14px;
    font-weight: 400;
    color: #9ca3af;
}

.product-card__footer {
    padding: 16px 20px;
    background: #f9fafb;
    border-top: 1px solid #e5e7eb;
}
```

```html
<div class="product-card">
    <img src="stainless.jpg" alt="Нержавейка" class="product-card__image">
    <div class="product-card__body">
        <h3 class="product-card__title">Нержавеющая сталь AISI 304</h3>
        <p class="product-card__description">
            Премиальный материал с высокой коррозионной стойкостью
        </p>
        <div class="product-card__price">
            3 500 ₽
            <span class="product-card__price-unit">/ м.п.</span>
        </div>
    </div>
    <div class="product-card__footer">
        <button class="btn btn-primary btn-block">Выбрать</button>
    </div>
</div>
```

---

## Карточка с hover эффектом

```css
.hover-card {
    position: relative;
    background: white;
    border-radius: 16px;
    overflow: hidden;
}

.hover-card__image {
    width: 100%;
    height: 250px;
    object-fit: cover;
    transition: transform 0.3s;
}

.hover-card:hover .hover-card__image {
    transform: scale(1.05);
}

.hover-card__overlay {
    position: absolute;
    bottom: 0;
    left: 0;
    right: 0;
    padding: 20px;
    background: linear-gradient(transparent, rgba(0, 0, 0, 0.8));
    color: white;
    transform: translateY(100%);
    transition: transform 0.3s;
}

.hover-card:hover .hover-card__overlay {
    transform: translateY(0);
}

.hover-card__title {
    position: absolute;
    bottom: 20px;
    left: 20px;
    margin: 0;
    color: white;
    text-shadow: 0 2px 4px rgba(0, 0, 0, 0.5);
}
```

---

## Карточка с иконкой (Feature card)

```css
.feature-card {
    padding: 32px;
    background: white;
    border-radius: 16px;
    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
    text-align: center;
}

.feature-card__icon {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 64px;
    height: 64px;
    margin-bottom: 20px;
    background: #eff6ff;
    border-radius: 16px;
    color: #3b82f6;
    font-size: 28px;
}

.feature-card__title {
    margin: 0 0 12px;
    font-size: 20px;
    font-weight: 600;
}

.feature-card__text {
    margin: 0;
    color: #6b7280;
    line-height: 1.6;
}
```

```html
<div class="feature-card">
    <div class="feature-card__icon">
        <i class="fas fa-shield-alt"></i>
    </div>
    <h3 class="feature-card__title">Гарантия качества</h3>
    <p class="feature-card__text">
        2 года гарантии на все изделия
    </p>
</div>
```

---

## Карточка-статистика

```css
.stat-card {
    padding: 24px;
    background: white;
    border-radius: 12px;
    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}

.stat-card__label {
    margin: 0 0 8px;
    font-size: 14px;
    color: #6b7280;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.stat-card__value {
    margin: 0;
    font-size: 36px;
    font-weight: 700;
    color: #1f2937;
}

.stat-card__change {
    display: inline-flex;
    align-items: center;
    gap: 4px;
    margin-top: 8px;
    font-size: 14px;
}

.stat-card__change--up {
    color: #22c55e;
}

.stat-card__change--down {
    color: #ef4444;
}
```

```html
<div class="stat-card">
    <p class="stat-card__label">Итого</p>
    <p class="stat-card__value">58 250 ₽</p>
    <span class="stat-card__change stat-card__change--up">
        <i class="fas fa-arrow-up"></i>
        +12% от средней
    </span>
</div>
```

---

## Карточка результата расчёта

```css
.result-card {
    background: linear-gradient(135deg, #1e40af 0%, #3b82f6 100%);
    border-radius: 16px;
    padding: 32px;
    color: white;
}

.result-card__header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 24px;
    padding-bottom: 16px;
    border-bottom: 1px solid rgba(255, 255, 255, 0.2);
}

.result-card__title {
    margin: 0;
    font-size: 18px;
    font-weight: 500;
    opacity: 0.9;
}

.result-card__row {
    display: flex;
    justify-content: space-between;
    padding: 12px 0;
    border-bottom: 1px solid rgba(255, 255, 255, 0.1);
}

.result-card__row:last-child {
    border-bottom: none;
}

.result-card__label {
    opacity: 0.8;
}

.result-card__value {
    font-weight: 600;
}

.result-card__total {
    margin-top: 24px;
    padding-top: 16px;
    border-top: 2px solid rgba(255, 255, 255, 0.3);
    text-align: right;
}

.result-card__total-label {
    font-size: 14px;
    opacity: 0.8;
}

.result-card__total-value {
    font-size: 36px;
    font-weight: 700;
}
```

```html
<div class="result-card">
    <div class="result-card__header">
        <h3 class="result-card__title">Расчёт стоимости</h3>
        <span>5 м × 1.2 м</span>
    </div>

    <div class="result-card__row">
        <span class="result-card__label">Стойки (5 шт)</span>
        <span class="result-card__value">10 000 ₽</span>
    </div>
    <div class="result-card__row">
        <span class="result-card__label">Поручень (5 м)</span>
        <span class="result-card__value">17 500 ₽</span>
    </div>
    <div class="result-card__row">
        <span class="result-card__label">Заполнение (5.5 м²)</span>
        <span class="result-card__value">24 750 ₽</span>
    </div>
    <div class="result-card__row">
        <span class="result-card__label">Повороты (2 шт)</span>
        <span class="result-card__value">6 000 ₽</span>
    </div>

    <div class="result-card__total">
        <div class="result-card__total-label">Итого</div>
        <div class="result-card__total-value">58 250 ₽</div>
    </div>
</div>
```

---

## Сетка карточек

```css
.cards-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 24px;
}

/* Или Flexbox */
.cards-flex {
    display: flex;
    flex-wrap: wrap;
    gap: 24px;
}

.cards-flex .card {
    flex: 1 1 280px;
    max-width: 400px;
}
```

```html
<div class="cards-grid">
    <div class="card">...</div>
    <div class="card">...</div>
    <div class="card">...</div>
</div>
```
