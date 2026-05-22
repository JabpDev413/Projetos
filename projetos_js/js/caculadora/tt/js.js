
// var resposta = confirm('Eres gay?');
// if (confirm(resposta)) {
//     document.write("Lo sabia");
// }else{
//     document.write(confirm("No mientas"));
// }

function enviar() {
    var valor = document.getElementById("texto").value;
    document.write("Sua idade é " + valor);
}

function mudarCor() {
    document.getElementById("cor").style="color:red";
    document.getElementById("cor").innerHTML="Mudar texto";
    document.getElementById("cor").style="font-family";
    
}