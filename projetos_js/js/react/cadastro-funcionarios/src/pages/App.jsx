import { useEffect } from "react";
import { useNavigate } from "react-router-dom";

import "../pages/App.css";

export function App() {
  const navigate = useNavigate();
  const usuario = sessionStorage.getItem("usuario");

  async function validarusuario() {
    !usuario ? navigate("/login") : navigate("/home");
  }

  useEffect(() => {
    const timer = setTimeout(() => {
      validarusuario();
    }, 5000);

    return () => clearTimeout(timer);
  }, []);

  return (
    <>
      <div className="splash-container">
        <div className="splash-content">
          <h1 className="splash-logo">Cadastro de funcionarios</h1>
          {/* Adicione a classe do Spinner para a animação rodar */}
          <div className="loading-spinner"></div>
          <p className="splash-text">Iniciando sistema de cadastro...</p>
        </div>
      </div>
    </>
  );
}
