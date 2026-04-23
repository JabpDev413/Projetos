const buscarDados = async () => {
  const resposta = await fetch("https://jsonplaceholder.typicode.com/users");
  const dados = await resposta.json();

  console.log(dados);
};

buscarDados();