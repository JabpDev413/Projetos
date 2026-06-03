// CSS

import "./Home.css";
import { ContainerSobre } from "../../pages/home/components/ContainerSobre.jsx";
import { ContainerCadastrar } from "./components/ContainerCadastrar.jsx";

// Import React
import { useEffect, useState } from "react";
import { toast } from "react-toastify";

import { RiDeleteBin5Line } from "react-icons/ri";
import { MdOutlineModeEditOutline } from "react-icons/md";

export function Home() {
  const funcionarioList = [
    {
      id: 1,
      nome: "Jorge",
      email: "jorge@gmail.com",
      cargo: "Admin",
    },
    {
      id: 2,
      nome: "Arthur",
      email: "arthur@gmail.com",
      cargo: "Suporte",
    },
    {
      id: 3,
      nome: "Isa",
      email: "isa@gmail.com",
      cargo: "RH",
    },
  ];

  const [isSobreOpen, setIsSobreOpen] = useState(false);
  const [isCadastrar, setIsCadastrar] = useState(false);
  const [abaAtiva, setAbaAtiva] = useState("home");
  const [isHome, setIsHome] = useState(false);
  const [funcionario, setFuncionario] = useState(funcionarioList);
  const [funcionarioEmEdicao, setFuncionarioEmEdicao] = useState(null);

  function sobre(value) {
    setIsSobreOpen(value);
    setIsHome(!value);
  }

  function fecharCadastro(value) {
    setIsCadastrar(value);
    setIsHome(!value);
  }

  const handleCadastrar = (novoFuncionario) => {
    const emailJaExiste = funcionario.some(
      (func) =>
        func.email.toLowerCase() === novoFuncionario.email.toLowerCase(),
    );

    if (emailJaExiste) return null;

    const maiorId = funcionario.reduce(
      (max, func) => (func.id > max ? func.id : max),
      0,
    );
    if (novoFuncionario === null) {
      toast.error("Informe todos os campos");
      return;
    }

    const funcionarioCompleto = { ...novoFuncionario, id: maiorId + 1 };
    setFuncionario([...funcionario, funcionarioCompleto]);

    return funcionarioCompleto;
  };

  function deletar(id) {
    const listaAtualizada = funcionario.filter((func) => func.id !== id);
    setFuncionario(listaAtualizada);
  }

  function prepararEdicao(funcio) {
    setFuncionarioEmEdicao(funcio); // Guarda os dados do funcionário selecionado
    setIsCadastrar(true); // Abre o container (reutilizando a tela)
    setIsHome(false);
  }

  const handleSalvar = (dadosFuncionario) => {
    // Se veio nulo, exibe erro
    if (!dadosFuncionario) {
      toast.error("Informe todos os campos");
      return;
    }

    // Se tiver 'funcionarioEmEdicao', significa que é uma ATUALIZAÇÃO
    if (funcionarioEmEdicao) {
      const listaAtualizada = funcionario.map((func) =>
        func.id === funcionarioEmEdicao.id
          ? { ...func, ...dadosFuncionario }
          : func,
      );
      setFuncionario(listaAtualizada);
      setFuncionarioEmEdicao(null); // Limpa o estado após salvar
      return;
    }

    // --- Caso contrário, segue a sua lógica original de CADASTRO ---
    const emailJaExiste = funcionario.some(
      (func) =>
        func.email.toLowerCase() === dadosFuncionario.email.toLowerCase(),
    );

    if (emailJaExiste) {
      toast.error("Este e-mail já está cadastrado.");
      return;
    }

    const maiorId = funcionario.reduce(
      (max, func) => (func.id > max ? func.id : max),
      0,
    );
    const funcionarioCompleto = { ...dadosFuncionario, id: maiorId + 1 };

    setFuncionario([...funcionario, funcionarioCompleto]);
  };

  useEffect(() => {}, []);

  return (
    <div className="Home">
      <nav className="nav-menu">
        <p
          className={`${abaAtiva === "home" ? "ativa" : "nav-item"}`}
          onClick={() => setIsHome(!isHome)}
        >
          Home
        </p>
        <p
          className={`${abaAtiva === "sobre" ? "ativa" : "nav-item"}`}
          onClick={() => sobre(!isSobreOpen)}
        >
          Sobre
        </p>
        <p
          className={`${abaAtiva === "cadastro" ? "ativa" : "nav-item"}`}
          onClick={() => fecharCadastro(!isCadastrar)}
        >
          Cadastrar funcionario
        </p>
      </nav>
      {funcionario.map((funcio) => (
        <div key={funcio.id} className="div-list">
          <div className="div-list-item">
            <MdOutlineModeEditOutline
              id="ico-edit"
              onClick={() => prepararEdicao(funcio)}
            />
            <RiDeleteBin5Line
              id="ico-delete"
              onClick={() => deletar(funcio.id)}
            />
            <p> {funcio.nome} </p>
            <p> {funcio.email} </p>
            <p> {funcio.cargo} </p>
          </div>
        </div>
      ))}
      {isSobreOpen && (
        <ContainerSobre
          className="div-dev"
          sobre={() => sobre(!isSobreOpen)}
        ></ContainerSobre>
      )}

      {/* {isCadastrar && (
        <ContainerCadastrar
          className="div-cadastro"
          fecharCadastro={() => fecharCadastro(!isCadastrar)}
          handleSumited={handleCadastrar}
        ></ContainerCadastrar>
      )} */}
      {isCadastrar && (
        <ContainerCadastrar
          className="div-cadastro"
          fecharCadastro={() => {
            fecharCadastro(!isCadastrar);
            setFuncionarioEmEdicao(null); // Limpa o estado se fechar sem salvar
          }}
          handleSumited={handleSalvar} // Passa a função atualizada
          funcionarioParaEditar={funcionarioEmEdicao} // <-- PASSA ESSA NOVA PROP
        />
      )}
    </div>
  );
}
