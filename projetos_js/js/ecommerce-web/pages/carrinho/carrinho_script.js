const carrinho = JSON.parse(localStorage.getItem("carrinho")) ||[];

const listaCarrinho = document.querySelector("#lista-carrinho");

carrinho.forEach((produto) => {
    listaCarrinho.innerHTML +=`
    
        <div class="card-produto">

            <h2>${produto}</h2>

        </div>

    `;
});