const age = document.getElementById('age');
const result = document.getElementById('result');
const calculate = document.getElementById('heartcalculatebtn');
const zone = document.getElementById('zone');

const zones = {
    zone1: [0.5, 0.6],
    zone2: [0.6, 0.7],
    zone3: [0.7, 0.8],
    zone4: [0.8, 0.9],
    zone5: [0.9, 1.0],
};

calculate.addEventListener('click', function () {
    const text = age.value.trim();

    if (text === '') {
        result.textContent = 'Enter Your Age First !';
        return;
    }

    if (Number.isNaN(Number(text))) {
        alert("Number Only Bro")
        result.textContent = 'Son😭';
        return;
    }

    const heartMax = 220 - Number(text);
    const [min, max] = zones[zone.value];
    result.textContent = `${Math.round(heartMax * min)} - ${Math.round(heartMax * max)}`;
});