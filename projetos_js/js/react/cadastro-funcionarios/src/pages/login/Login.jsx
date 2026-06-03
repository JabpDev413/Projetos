import "./Login.css";

import { useNavigate } from "react-router-dom";
import { toast } from "react-toastify";

// Import icones
import { RiLoginCircleLine } from "react-icons/ri";

// Importando o componente de alerta
import { AlertMessage } from "../../helpers/AlertMessage.jsx";

export function Login() {
  const navigate = useNavigate();

  const userMode = {
    email: "Admin",
    password: "admin.123",
  };

  async function handleLogin(event) {
    event.preventDefault();
    const email = event.target.email.value;
    const password = event.target.password.value;
    if (!email || !password) {
      toast.error("Por favor, preencha todos os campos.");
      return;
    }
    if (email === userMode.email && password === userMode.password) {
      toast.success("Login bem-sucedido!");
      setTimeout(() => {
        navigate("/home");
      }, 2000);
      // Redirecionar para a página de funcionários ou dashboard
    } else {
      toast.error("Email ou senha incorretos. Tente novamente.");
    }
  }

  return (
    <>
      <AlertMessage />
      <div className="Login">
        <div className="container">
          <div className="logo">
            <span id="span-titulo">Login</span>
            <RiLoginCircleLine id="icone-login" />
          </div>
          <form className="form-login" onSubmit={handleLogin}>
            <input
              id="input-email"
              type="text"
              placeholder="Digite seu email"
              name="email"
            />
            <input
              id="input-password"
              type="password"
              placeholder="Digite sua senha"
              name="password"
            />
            <button id="button-login" type="submit">
              Entrar
            </button>
          </form>
        </div>
      </div>
    </>
  );
}
