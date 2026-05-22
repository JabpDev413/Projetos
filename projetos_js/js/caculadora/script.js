function somar() {
    var num1 = document.getElementById("1").value;
    var num2 = document.getElementById("2").value;

    var result = parseInt(num1) + parseInt(num2);
    document.getElementById("result").innerHTML= "Resultado: " + result;
    
}

function restar() {
    var num1 = document.getElementById("1").value;
    var num2 = document.getElementById("2").value;

    var result = parseInt(num1) - parseInt(num2);
    document.getElementById("result").innerHTML= "Resultado: " + result;
    
}

function dividir() {
    var num1 = document.getElementById("1").value;
    var num2 = document.getElementById("2").value;
    if (num1 == 0 || num2 == 0) {
        confirm("Error");
        document.getElementById("1").setAttribute=0;
        return;
    }

    var result = parseInt(num1) / parseInt(num2);
    document.getElementById("result").innerHTML= "Resultado: " + result;
    
}

function multiplicar() {
    var num1 = document.getElementById("1").value;
    var num2 = document.getElementById("2").value;

    var result = parseInt(num1) * parseInt(num2);
    document.getElementById("result").innerHTML= "Resultado: " + result;
    
}