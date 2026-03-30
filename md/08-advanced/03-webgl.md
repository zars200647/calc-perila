# WebGL основы

## Что такое WebGL

**WebGL** — API для 3D-графики в браузере. Three.js использует WebGL под капотом.

---

## Проверка поддержки

```javascript
function webglSupported() {
    try {
        const canvas = document.createElement('canvas');
        return !!(window.WebGLRenderingContext &&
            (canvas.getContext('webgl') || canvas.getContext('experimental-webgl')));
    } catch (e) {
        return false;
    }
}

if (!webglSupported()) {
    document.getElementById('3d-preview').innerHTML =
        '<p>Ваш браузер не поддерживает 3D-графику</p>';
}
```

---

## Когда изучать WebGL

WebGL — низкоуровневый API. Для большинства задач достаточно Three.js.

Изучай WebGL если:
- Нужна максимальная производительность
- Хочешь понять как работает 3D-графика
- Нужны кастомные шейдеры

---

**Следующий урок →** [04-optimization.md](04-optimization.md)
