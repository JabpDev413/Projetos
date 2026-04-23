import { useState } from "react";

function Produtos() {
  const [nome, setNome] = useState("");
  const [lista, setLista] = useState([]);
  const [busca, setBusca] = useState("");

  const adicionar = () => {
    if (!nome) return;

    const novoProduto = {
      id: Date.now(),
      nome: nome
    };

    setLista([...lista, novoProduto]);
    setNome("");
  };

  const remover = (id) => {
    const novaLista = lista.filter((item) => item.id !== id);
    setLista(novaLista);
  };

  const listaFiltrada = lista.filter((item) =>
    item.nome.toLowerCase().includes(busca.toLowerCase())
  );

  return (
    <div>
      <h1>Produtos</h1>

      <input
        placeholder="Nome do produto"
        value={nome}
        onChange={(e) => setNome(e.target.value)}
      />

      <button onClick={adicionar}>
        Adicionar
      </button>

      <br /><br />

      <input
        placeholder="Buscar produto"
        value={busca}
        onChange={(e) => setBusca(e.target.value)}
      />

      {listaFiltrada.length === 0 && (
        <p>Nenhum produto encontrado 😢</p>
      )}

      {listaFiltrada.map((item) => (
        <div key={item.id}>
          <span>{item.nome}</span>

          <button onClick={() => remover(item.id)}>
            ❌
          </button>
        </div>
      ))}
    </div>
  );
}

export default Produtos;