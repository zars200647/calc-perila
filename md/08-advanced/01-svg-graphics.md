# SVG графика

## Что такое SVG

**SVG** (Scalable Vector Graphics) — векторная графика, масштабируется без потери качества.

---

## Пример SVG

```html
<svg width="400" height="200" viewBox="0 0 400 200">
    <!-- Прямоугольник -->
    <rect x="50" y="50" width="200" height="100" fill="#3498db" stroke="#2c3e50" stroke-width="2"/>

    <!-- Линия -->
    <line x1="50" y1="180" x2="250" y2="180" stroke="#333" stroke-width="2"/>

    <!-- Круг -->
    <circle cx="300" cy="100" r="30" fill="#e74c3c"/>

    <!-- Текст -->
    <text x="100" y="110" font-size="16" fill="white">Перила</text>
</svg>
```

---

## Динамическое создание SVG

```javascript
function createRailingSVG(length, height) {
    const scale = 50;
    const w = length * scale;
    const h = height * scale;

    return `
        <svg width="${w + 100}" height="${h + 100}" viewBox="0 0 ${w + 100} ${h + 100}">
            <!-- Стойки -->
            ${generatePosts(length, h, scale)}

            <!-- Поручень -->
            <line x1="50" y1="${h + 50}" x2="${w + 50}" y2="${h + 50}"
                  stroke="#c0392b" stroke-width="6" stroke-linecap="round"/>

            <!-- Основание -->
            <line x1="50" y1="50" x2="${w + 50}" y2="50"
                  stroke="#7f8c8d" stroke-width="4"/>
        </svg>
    `;
}

function generatePosts(length, height, scale) {
    const posts = [];
    const count = Math.ceil(length / 1.5) + 1;
    const spacing = (length * scale) / (count - 1);

    for (let i = 0; i < count; i++) {
        const x = 50 + i * spacing;
        posts.push(`<line x1="${x}" y1="50" x2="${x}" y2="${height + 50}"
                          stroke="#2c3e50" stroke-width="4"/>`);
    }

    return posts.join('');
}

// Использование
document.getElementById('preview').innerHTML = createRailingSVG(5, 1.2);
```

---

## SVG vs Canvas

| SVG | Canvas |
|-----|--------|
| Векторная | Растровая |
| DOM-элементы | Пиксели |
| Можно стилизовать CSS | Только JS |
| Лучше для схем | Лучше для игр |

---

**Следующий урок →** [02-3d-threejs.md](02-3d-threejs.md)
