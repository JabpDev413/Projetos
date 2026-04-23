import { useState } from "react";

function App() {

  const [nome,setNome] = useState("");
  const [lista, setLista] = useState([]);
  const [nomeFiltro, setNomeFiltro] = useState("");
  const [listaFiltro, setListaFiltro]  = useState([]);

  const adicionar = () => {
    if (nome === "") return;

    setLista([...lista, nome]);
    setNome("");
  };

  const remover = (nome) =>{
    if (nome === "")return;

    const novaLista = lista.filter(item => nome !== item);
    setLista(novaLista);

  };

  return (
    <div style={{ display: 'flex', flexDirection: 'column' , width: 150, alignItems: "center", padding: 25}}>
      <h1>{lista.length !== 0 ? "Lista de nomes" : "Lista vazia"}  </h1>
      <input type="text" value={nome} onChange={(e) => setNome(e.target.value)} />
      <button onClick={adicionar}>Adicionar</button>
      {lista.map((item,index)=>(
        <p onClick={ () => remover(item)} key={index}> {item}</p>
      ))}
      <div> </div>
      <div>
        <input type="text" value={nomeFiltro} onChange={(e) => setNomeFiltro(lista.filter(item => nome !== item))}/>
      {<p> {nomeFiltro} </p>}
      </div>
    </div>
    
  );
  
}
export default App;







//!--------------------------------------- >
// const [contador, setContador]  = useState(0);

//   return (
//     <div>
//       <h1 style={contador < 0 ? {color: "red"} : contador > 0 ? {color: "blue"} : {color: "white"} }>
//         {contador < 0 ? "Contador negativo: " : contador > 0 ? "Contador positivo: " : ""} {contador}
//       </h1>
//       <button onClick={() => setContador(contador +1)}>
// Autmentar
//       </button>
//       <button onClick={() => setContador(contador -1)}>
// Diminuir
//       </button>
//        <button onClick={() => setContador(0)}>
// Resetar
//     </button>
    
//     </div>
//   );


//! < -------------------------------------------- >
// const[nome, setNome] =useState("");

//   return (
//     <div>Digite  seu nome
//       <input 
//       type="text" 
//       placeholder="Digite aqui..."
//       value={nome}
//       onChange={(e) => setNome(e.target.value)}
//       />
//       <p>Voce digito: {nome} </p>

//     </div>
//   ); 