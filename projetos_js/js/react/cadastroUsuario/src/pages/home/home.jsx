import "../../pages/home/home_style.css";
import Lixera from "../../assets/hero.png";

import { registerUser } from "./home_repository.js";
import { toast } from "react-toastify";
import { useState } from "react";
import { useNavigate } from "react-router-dom";

import { Input } from "./components/Input.jsx";
import { MessageInfo } from "../../helpers/message_info.jsx";

function App() {
  const [userModel, setUserModel] = useState({
    name: "",
    role: "",
    avatar: "",
    email: "",
    password: "",
    taxId: "",
    token: "",
    nameStore: "",
    ativeStore: false,
    endereco: "",
  });
  const navigate = useNavigate();

  async function handleSubmit(event) {
    event.preventDefault();
    try {
      const updatedUserModel = {
        ...userModel,
        name: event.target.nome.value,
        role: event.target.tipoUsuario.value === "CUSTOMER" ? true : false,
        email: event.target.email.value,
        password: event.target.password.value,
        taxId: event.target.taxId.value,
      };
      console.log("Usuario a ser enviado pra a api", updatedUserModel);
      const registeredUser = await registerUser(updatedUserModel);
      localStorage.setItem("token", registeredUser.token);
      localStorage.setItem("usuario", JSON.stringify(registeredUser));
      setUserModel(registeredUser);
      await toast.success("Usuário cadastrado!");
      if (registeredUser.token.length > 0) {
        navigate("/dashboard", {
          state: { successMessage: "Usuário cadastrado com sucesso!" },
        });
      }
    } catch (error) {
      throw toast.error(
        error.response?.data?.message || "Error registering user",
      );
    }
  }

  return (
    <>
      <MessageInfo />
      <div className="container">
        <form onSubmit={handleSubmit}>
          <h1>Cadastro</h1>
          <Input placeholder="Nome" type="text" name="nome" />
          <div id="div-radios">
            <label htmlFor="">
              <input
                placeholder="Tipo usuario"
                type="radio"
                name="tipoUsuario"
                id="radio-client"
                value={"CUSTOMER"}
              />
              Cliente
            </label>
            <label htmlFor="">
              <input
                type="radio"
                name="tipoUsuario"
                id="radio-seller"
                value={"SELLER"}
              />
              Vendedor
            </label>
          </div>
          <Input placeholder="Email" type="email" name="email" />
          <Input placeholder="password" type="password" name="password" />
          <Input placeholder="CPF/CNPJ" type="text" name="taxId" />
          <button className="btn-salvar" type="submit">
            Salvar
            <i className="fa-solid fa-check"></i>
          </button>
        </form>
        <div className="card-container">
          <div className="card">
            <p> Name: {userModel.email} </p>
            <p>Role</p>
            <p>Avatar</p>
            <p>email</p>
            <p>TaxId</p>
            <p>token</p>
            <p>nameStore</p>
            <p>ativeStore</p>
            <p>Endereco</p>
          </div>
          <button id="button-card">
            <img src={Lixera} alt="" id="image-card" />
          </button>
        </div>
      </div>
    </>
  );
}

export default App;
