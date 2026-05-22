const token = localStorage.getItem("token");
// if (!token) {
//     window.location.href="login.html";
// }


async function fazerLogin() {
    const email = document.querySelector("#email").value;
    const password = document.querySelector("#password").value;

    try {
        const response = await fetch("http://172.16.251.22:9090/api/auth/login",{
            method: "POST",
            headers:{
                "Content-Type": "application/json"
            },
            body: JSON.stringify({
                email, password
            })
        },);
        const data = await response.json();
        localStorage.setItem("token", data.token);
        localStorage.setItem("usuario", JSON.stringify(data));
        alert("Login realizado com sucesso");
        window.location.href = "../../index.html";

        
    } catch (error) {
        console.log(error);
        alert("erro ao realizar login");
    }
}