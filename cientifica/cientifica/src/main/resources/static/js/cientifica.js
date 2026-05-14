console.log("Hola Mundo");

// FUNCION QUE AGREGA DIGITOS AL DISPLAY
function setDigito(digito){
    let display = document.getElementById('display');
    if (display.value === '0') {
        display.value = digito;
    } else {
        display.value = display.value + digito;
    }
}

function setOperador(operador){
    let display = document.getElementById('display');

    // Agregado: Lógica de prompt para potencia (X^Y) usando Math.pow
    if (operador === 'pow') {
        let base = display.value;
        let exponente = prompt("Ingrese el exponente (Y):");
        if (exponente !== null && exponente !== "") {
            display.value = "Math.pow(" + base + "," + exponente + ")";
        }
    } else {
        display.value = display.value + operador;
    }
}

function borrar(){
    let display = document.getElementById('display');
    display.value = '0';
}

function obtenerResultado(){
    let display = document.getElementById('display');
    try {
        let expresion = display.value;

        // Manejo automático de cierre de paréntesis para funciones científicas
        let abiertos = (expresion.match(/\(/g) || []).length;
        let cerrados = (expresion.match(/\)/g) || []).length;

        for(let i = 0; i < (abiertos - cerrados); i++) {
            expresion += ")";
        }

        // Agregado: eval para procesar la cadena y mostrar el resultado en pantalla
        display.value = eval(expresion);

    } catch (e) {
        display.value = "Error";
    }
}