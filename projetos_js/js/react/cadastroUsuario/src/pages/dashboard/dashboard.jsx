import "../../pages/dashboard/dashboard_style.css";
import { useNavigate } from "react-router-dom";
import { toast } from "react-toastify";
import { useState, useEffect } from "react";
import { useLocation } from "react-router-dom";
import { buscarProdutosDashboard } from "./dashboard_repository.js";
import { ImageBaseUrl } from "../../services/restClient.js";
import { CardProdutos } from "./components/CardProdutos.jsx";
import { InputSearch } from "./components/InputSearch.jsx";

function Dashboard() {
  const navigate = useNavigate();
  const location = useLocation();
  const [produtos, setProdutos] = useState([]);

  async function fetchProdutos() {
    try {
      const produtosData = await buscarProdutosDashboard();

      console.log("Produtos encontrados:", produtosData);
      setProdutos(produtosData);
    } catch (error) {
      console.error("Erro ao buscar produtos:", error);
      throw error;
    }
  }

  useEffect(() => {
    if (location.state && location.state.successMessage) {
      toast.success(location.state.successMessage);
    }

    const load = async () => {
      try {
        console.log("Image url: " + ImageBaseUrl);
        await fetchProdutos();
      } catch (err) {
        console.error(err);
      }
    };

    load();
  }, []);

  return (
    <div className="dashboard-container">
      <InputSearch
        name="filtrar-produtos"
        placeholder="Buscar produto...."
        type="text"
        onChange={() =>
          console.log("buscando produto... " + event.target.value)
        }
      />{" "}
      <br />
      <div className="produtos-container">
        {produtos.map((produto) => (
          <CardProdutos
            name={produto.name}
            description={produto.description}
            price={produto.price}
            imageUrl={`${ImageBaseUrl}/${produto.image}`}
          />
        ))}
      </div>
      <button
        style={{ backgroundColor: "red" }}
        onClick={() => {
          localStorage.clear();
          navigate("/");
        }}
      >
        Click
      </button>
    </div>
  );
}

export default Dashboard;
