var visi = false;

function whats() {
    if (visi) {
        document.getElementById("geral_div").style = "display: none;";
        visi = false;
    }else{
        document.getElementById("geral_div").style = "display: block;";
        visi = true;
    }

}