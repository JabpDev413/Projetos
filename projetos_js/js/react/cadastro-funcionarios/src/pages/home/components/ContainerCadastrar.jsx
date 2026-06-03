import { useState, useEffect } from "react"; // 1. Adicionado o useEffect aqui
import "../../home/Home.css";
import { IoClose } from "react-icons/io5";

export function ContainerCadastrar({
  fecharCadastro,
  handleSumited,
  className,
  funcionarioParaEditar, // 2. Nova prop recebida do componente pai
}) {
  const [nome, setNome] = useState("");
  const [email, setEmail] = useState("");
  const [cargo, setCargo] = useState("");

  // 3. Monitora se há um funcionário para editar. Se houver, preenche o form!
  useEffect(() => {
    if (funcionarioParaEditar) {
      setNome(funcionarioParaEditar.nome);
      setEmail(funcionarioParaEditar.email);
      setCargo(funcionarioParaEditar.cargo);
    } else {
      // Se não houver, garante que o formulário comece limpo (novo cadastro)
      setNome("");
      setEmail("");
      setCargo("");
    }
  }, []);

  const lidarComEnvio = (evento) => {
    evento.preventDefault();

    // Cria o objeto com os dados digitados
    const dadosDoForm = { nome, email, cargo };

    // Executa a função que veio lá do componente pai!
    const resultado = handleSumited(dadosDoForm);

    if (resultado === null) {
      alert("Erro: E-mail já cadastrado!");
    } else {
      // 4. Mensagem dinâmica para Cadastro ou Edição
      if (funcionarioParaEditar) {
        alert(`Funcionário atualizado com sucesso!`);
      } else {
        alert(`Funcionário ${resultado.nome} cadastrado com sucesso!`);
      }

      // Limpa os campos do formulário e fecha a tela
      setNome("");
      setEmail("");
      setCargo("");
      fecharCadastro();
    }
  };

  return (
    <>
      <div className="overlay-cadastrar">
        <div className="container-cadastrar">
          <div className={className}>
            <form action="" onSubmit={lidarComEnvio} className="form">
              <IoClose className="btn-close" onClick={fecharCadastro} />
              <div>
                {/* Título dinâmico opcional para ajudar o usuário */}
                <h3 style={{ color: "#fff", marginBottom: "15px" }}>
                  {funcionarioParaEditar
                    ? "Editar Funcionário"
                    : "Cadastrar Funcionário"}
                </h3>

                <input
                  id="input-nome"
                  type="text" // Corrigido de "name" para "text" que é o padrão HTML
                  placeholder="Informe o nome do funcionario"
                  value={nome}
                  onChange={(e) => setNome(e.target.value)}
                  required
                />
                <br />
                <input
                  id="input-email"
                  type="email" // Alterado para "email" (estava escrito senha no placeholder, mas a variável é email)
                  placeholder="Informe o e-mail do funcionario"
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  required
                />
                <br />
                <input
                  id="input-cargo"
                  type="text"
                  placeholder="Informe o cargo do funcionario"
                  value={cargo}
                  onChange={(e) => setCargo(e.target.value)}
                  required
                />
                <br />

                {/* 5. Texto do botão dinâmico */}
                <button id="button-cadastro" type="submit">
                  {funcionarioParaEditar ? "Salvar Alterações" : "Cadastrar"}
                </button>
                <br />
              </div>
            </form>
          </div>
        </div>
      </div>
    </>
  );
}
