# 3D визуализация с Three.js

## Что такое Three.js

**Three.js** — библиотека для создания 3D-графики в браузере.

---

## Подключение

```html
<script src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js"></script>
```

---

## Базовая сцена

```javascript
// Сцена
const scene = new THREE.Scene();
scene.background = new THREE.Color(0xf0f0f0);

// Камера
const camera = new THREE.PerspectiveCamera(75, window.innerWidth / 400, 0.1, 1000);
camera.position.set(5, 3, 5);
camera.lookAt(0, 0, 0);

// Рендерер
const renderer = new THREE.WebGLRenderer({ antialias: true });
renderer.setSize(window.innerWidth, 400);
document.getElementById('3d-preview').appendChild(renderer.domElement);

// Освещение
const light = new THREE.DirectionalLight(0xffffff, 1);
light.position.set(5, 10, 5);
scene.add(light);

const ambient = new THREE.AmbientLight(0x404040);
scene.add(ambient);

// Рендер
function animate() {
    requestAnimationFrame(animate);
    renderer.render(scene, camera);
}
animate();
```

---

## 3D модель перил

```javascript
function createRailing3D(length, height) {
    const group = new THREE.Group();

    // Материалы
    const postMaterial = new THREE.MeshStandardMaterial({ color: 0x2c3e50 });
    const railMaterial = new THREE.MeshStandardMaterial({ color: 0xc0392b });

    // Стойки
    const postCount = Math.ceil(length / 1.5) + 1;
    const postSpacing = length / (postCount - 1);
    const postGeometry = new THREE.CylinderGeometry(0.03, 0.03, height, 16);

    for (let i = 0; i < postCount; i++) {
        const post = new THREE.Mesh(postGeometry, postMaterial);
        post.position.set(i * postSpacing - length / 2, height / 2, 0);
        group.add(post);
    }

    // Поручень
    const railGeometry = new THREE.CylinderGeometry(0.04, 0.04, length, 16);
    const rail = new THREE.Mesh(railGeometry, railMaterial);
    rail.rotation.z = Math.PI / 2;
    rail.position.set(0, height, 0);
    group.add(rail);

    return group;
}

// Добавить на сцену
const railing = createRailing3D(5, 1.2);
scene.add(railing);
```

---

## Управление камерой

```javascript
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';

const controls = new OrbitControls(camera, renderer.domElement);
controls.enableDamping = true;
controls.dampingFactor = 0.05;

function animate() {
    requestAnimationFrame(animate);
    controls.update();
    renderer.render(scene, camera);
}
```

---

## Обновление при изменении параметров

```javascript
let currentRailing = null;

function updateRailing3D() {
    if (currentRailing) {
        scene.remove(currentRailing);
    }

    const length = parseFloat(document.getElementById('length').value) || 1;
    const height = parseFloat(document.getElementById('height').value) || 1;

    currentRailing = createRailing3D(length, height);
    scene.add(currentRailing);
}
```

---

**Следующий урок →** [03-webgl.md](03-webgl.md)
