const form = document.getElementById('calc-form');
const lengthInput = document.getElementById('length');
const heightInput = document.getElementById('height');
const materialInput = document.getElementById('material');
const result = document.getElementById('result');
const materialPrices ={
    steel:1000,
    wood:600,
    glass:1500,
    concrete:800
};
const typeCoefficients = {
    balcony: 1.0,
    stairs: 1.3,
};
function calculate() {
    const length = parseFloat(lengthInput.value);
    const height = parseFloat(heightInput.value);
    const material = materialInput.value;
    const typeRadio = document.querySelector('input[name="type"]:checked');
    if (isNaN(length) || isNaN(height)) {
        result.textContent = "Пожалуйста, введите корректные числа!";
        return;
    }
    const area = length * height;
    const pricePerMeter = materialPrices[material];
    const coefficient = typeCoefficients[typeRadio.value];
    const totalPrice = Math.round(area * pricePerMeter * coefficient);
    result.textContent = `Итоговая стоимость: ${totalPrice.toLocaleString('ru-Ru')}₽`;
    saveToStorage()
}
form.addEventListener('submit',function (event) {
    event.preventDefault();
    calculate();
});
lengthInput.addEventListener('input', calculate);
heightInput.addEventListener('input', calculate);
materialInput.addEventListener('change', calculate);
document.querySelectorAll('input[name="type"]').forEach(radio => {
    radio.addEventListener('change', calculate);
})
function saveToStorage() {
    const data = {
        length: lengthInput.value,
        height: heightInput.value,
        material: materialInput.value,
        type: document.querySelector('input[name="type"]:checked').value
    }
    localStorage.setItem('perilaCalcData',JSON.stringify(data));

}
function loadFromStorage() {
    const saved = localStorage.getItem('perilaCalcData');
    if (saved) {
        const data = JSON.parse(saved);
        lengthInput.value = data.length || '';
        heightInput.value = data.height || '';
        materialInput.value = data.material|| '';
        const radioToSelect = document.querySelector(`input[name="type"][value="${data.type}"]`);
        if (radioToSelect) radioToSelect.checked = true;
        calculate()
    }



}
loadFromStorage()