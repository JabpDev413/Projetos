const BASE_URL = "http://172.16.251.22:9090/api";

const token = localStorage.getItem("token");

const params = new URLSearchParams(window.location.search);

const id = params.get("id");



async function buscarProduto() {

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

        const produto = produtos.find((p) => p.id == id);

        renderizarProduto(produto);

    } catch (error) {

        console.log(error);

    }

}


function renderizarProduto(produto) {

    document.querySelector("#produto-imagem").src =
        `http://172.16.251.22:9090/api/uploads/${produto.image}`;

    document.querySelector("#produto-nome").innerText =
        produto.name;

    document.querySelector("#produto-descricao").innerText =
        produto.description;

    const precoFinal = produto.promocao
        ? produto.precoPromocao
        : produto.preco;

    document.querySelector("#produto-preco").innerText =
        `R$ ${precoFinal}`;

    document.querySelector("#botao-comprar").onclick = () => {

        adicionarCarrinho(produto);

    };

}



buscarProduto();