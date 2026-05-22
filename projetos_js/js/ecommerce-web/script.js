const BASE_URL = "http://172.16.251.22:9090/api";
const token = localStorage.getItem("token");
if (!token) {
    window.location.href = "./pages/login/login.html";
}




let carrinho = [];
let carrinhoSalvo = localStorage.getItem("carrinho");
if (carrinhoSalvo) {
    carrinho = JSON.parse(carrinhoSalvo);
}
let quantidadeCarrinho = document.querySelector("#quantidade-carrinho");

quantidadeCarrinho.innerText = carrinho.length;



const areaProdutos = document.querySelector(".produtos");
let todosProdutos = [];


async function buscarProdutos() {
    mostrarLoading();
    try {
        const response = await fetch(
            `${BASE_URL}/customer/findProductsToCustomer`,
            {
                method: "GET",

                headers: {
                    "Content-Type": "application/json",

                    "Authorization": `Bearer ${token}`
                }
            }
        );
        const produtos = await response.json();
        todosProdutos = produtos;
        renderizarProduto(produtos);
    } catch (error) {
        console.log(error);

        alert("Erro ao buscar produtos");
    }
}



function renderizarProduto(produtos) {
    areaProdutos.innerHTML = "";
    if (produtos.length === 0) {
            document.getElementById("div-vazio").style = "display: block;"
            return;
        }
        document.getElementById("div-vazio").style = "display: none;"

    produtos.forEach((produto) => {
        // onclick='abrirModal(${JSON.stringify(produto)})'

        areaProdutos.innerHTML += `
        
            <div 
                class="card-produtos"
                onclick='navProduto(${produto.id})'>

                <img src="http://172.16.251.22:9090/api/uploads/${produto.image}">

                <h2>${produto.name}</h2>

                ${
                    produto.promocao
                    ?
                    `
                        <p style="text-decoration: line-through; color: red;">
                            R$ ${produto.preco}
                        </p>

                        <p class="preco">
                            R$ ${produto.precoPromocao}
                        </p>
                    `
                    :
                    `
                        <p class="preco">
                            R$ ${produto.preco}
                        </p>
                    `
                }

                <button onclick="adicionarCarrinho(${produto.id})">
                    Comprar
                </button>

            </div>

        `;
    });
}

function adicionarCarrinho(produto) {
    carrinho.push(produto);
    quantidadeCarrinho = document.querySelector("#quantidade-carrinho");
    quantidadeCarrinho.innerText = carrinho.length;
    localStorage.setItem("carrinho", JSON.stringify(carrinho));
    localStorage.setItem("quantidadeCarrinho", quantidadeCarrinho);
    mostrarToast("Produto adicionado ao carrinho!");
}

function logout() {

    localStorage.removeItem("token");

    localStorage.removeItem("usuario");

    window.location.href = "./pages/login/login.html";

}

const campoBusca = document.querySelector("#campo-busca");
campoBusca.addEventListener("input", (event) => {
    const valorBusca = event.target.value.toLowerCase();
    const produtosFiltrados = todosProdutos.filter((produto)=>{
        return produto.name.toLowerCase().includes(valorBusca);
    });
    renderizarProduto(produtosFiltrados);
});

function abrirModal(produto) {

    const modal = document.querySelector("#modal-produto");

    document.querySelector("#modal-imagem").src =
        `http://172.16.251.22:9090/api/uploads/${produto.image}`;

    document.querySelector("#modal-nome").innerText =
        produto.name;

    document.querySelector("#modal-descricao").innerText =
        produto.description;

    const precoFinal = produto.promocao
        ? produto.precoPromocao
        : produto.preco;

    document.querySelector("#modal-preco").innerText =
        `R$ ${precoFinal}`;

    document.querySelector("#modal-botao").onclick = () => {
        adicionarCarrinho(produto);
    };

    modal.style.display = "flex";

}

function fecharModal() {

    const modal = document.querySelector("#modal-produto");

    modal.style.display = "none";
    window.addEventListener("click", (event) => {

    const modal = document.querySelector("#modal-produto");

    if (event.target === modal) {

        fecharModal();

    }

});

}



//!---------------CATEGORIAS-----------------------------------------------------------------------------------------------------
const areaCategorias = document.querySelector(".categorias");
let categoriaSelecionada = null;

async function buscarCategorias() {
    try {
        const response = await fetch(
            `${BASE_URL}/app/findAllCategorys`,
            {
                method: "GET",

                headers: {
                    "Content-Type": "application/json",

                    "Authorization": `Bearer ${token}`
                }
            }
        );
        const categorias = await response.json();
        renderizarCategorias(categorias);
    } catch (error) {
        console.log(error);
    }
};

function renderizarCategorias(categorias) {
    areaCategorias.innerHTML = "";

    areaCategorias.innerHTML = `
        <button 
            class="botao-categoria ativo"
            onclick="filtrarCategoria(null, this)"
        >
            Todas
        </button>
    `;

    categorias.forEach((categoria)=>{

        areaCategorias.innerHTML += `
        
            <button
                class="botao-categoria"
                onclick="filtrarCategoria(${categoria.id}, this)"
            >
                ${categoria.nome}
            </button>

        `;
    });
}


function filtrarCategoria(categoriaId, botao){

    document
        .querySelectorAll(".botao-categoria")
        .forEach((btn)=>{
            btn.classList.remove("ativo");
        });

    botao.classList.add("ativo");

    if(categoriaId === null){

        renderizarProduto(todosProdutos);

        return;
    }

    const produtosFiltrados = todosProdutos.filter((produto)=>{

        return produto.category === categoriaId;

    });

    renderizarProduto(produtosFiltrados);
}


function navProduto(id) {

    window.location.href = `./pages/produto/produto.html?id=${id}`;

}


function mostrarLoading() {

    areaProdutos.innerHTML = "";

    for (let i = 0; i < 6; i++) {

        areaProdutos.innerHTML += `
        
            <div class="card-produto skeleton-card">

                <div class="skeleton skeleton-imagem"></div>

                <div class="skeleton skeleton-texto"></div>

                <div class="skeleton skeleton-texto-pequeno"></div>

                <div class="skeleton skeleton-botao"></div>

            </div>

        `;
    }

}


function mostrarToast(mensagem) {

    const toast = document.querySelector("#toast");

    toast.innerText = mensagem;

    toast.classList.add("ativo");

    setTimeout(() => {

        toast.classList.remove("ativo");

    }, 3000);

}



buscarCategorias();
buscarProdutos();