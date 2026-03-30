# 2D визуализация (Canvas)

## Что такое Canvas

**Canvas** — HTML-элемент для рисования графики через JavaScript.

```html
<canvas id="preview" width="600" height="400"></canvas>
```

---

## Базовый пример

```javascript
const canvas = document.getElementById('preview');
const ctx = canvas.getContext('2d');

// Очистить
ctx.clearRect(0, 0, canvas.width, canvas.height);

// Прямоугольник
ctx.fillStyle = '#3498db';
ctx.fillRect(50, 50, 200, 100);

// Линия
ctx.beginPath();
ctx.moveTo(50, 200);
ctx.lineTo(250, 200);
ctx.strokeStyle = '#333';
ctx.lineWidth = 2;
ctx.stroke();

// Текст
ctx.font = '16px Arial';
ctx.fillStyle = '#333';
ctx.fillText('Перила', 100, 230);
```

---

## Рисование схемы перил

```javascript
function drawRailing(length, height, posts) {
    const ctx = canvas.getContext('2d');
    const scale = 50; // пикселей на метр

    ctx.clearRect(0, 0, canvas.width, canvas.height);

    const w = length * scale;
    const h = height * scale;
    const startX = 50;
    const startY = canvas.height - 50;

    // Основание
    ctx.beginPath();
    ctx.moveTo(startX, startY);
    ctx.lineTo(startX + w, startY);
    ctx.strokeStyle = '#333';
    ctx.lineWidth = 3;
    ctx.stroke();

    // Стойки
    const postCount = Math.ceil(length / 1.5) + 1;
    const postSpacing = w / (postCount - 1);

    for (let i = 0; i < postCount; i++) {
        const x = startX + i * postSpacing;
        ctx.beginPath();
        ctx.moveTo(x, startY);
        ctx.lineTo(x, startY - h);
        ctx.strokeStyle = '#2c3e50';
        ctx.lineWidth = 4;
        ctx.stroke();
    }

    // Поручень
    ctx.beginPath();
    ctx.moveTo(startX, startY - h);
    ctx.lineTo(startX + w, startY - h);
    ctx.strokeStyle = '#e74c3c';
    ctx.lineWidth = 5;
    ctx.stroke();

    // Размеры
    ctx.font = '14px Arial';
    ctx.fillStyle = '#333';
    ctx.fillText(`${length} м`, startX + w/2 - 20, startY + 25);
    ctx.fillText(`${height} м`, startX - 40, startY - h/2);
}
```

---

## Интеграция с калькулятором

```javascript
// При изменении полей перерисовывать
document.getElementById('length').addEventListener('input', updatePreview);
document.getElementById('height').addEventListener('input', updatePreview);

function updatePreview() {
    const length = parseFloat(document.getElementById('length').value) || 1;
    const height = parseFloat(document.getElementById('height').value) || 1;
    drawRailing(length, height);
}
```

---

**Следующий урок →** [01-svg-graphics.md](01-svg-graphics.md)
