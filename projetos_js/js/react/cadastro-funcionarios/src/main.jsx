import "./index.css";

// Importando as páginas
import { App } from "./pages/App.jsx";
import { Login } from "./pages/login/Login.jsx";
import { Home } from "./pages/home/Home.jsx";

// Importando o React Router
import { BrowserRouter, Routes, Route } from "react-router-dom";
import { createRoot } from "react-dom/client";

createRoot(document.getElementById("root")).render(
  <BrowserRouter>
    <Routes>
      <Route path="/" element={<App />} />
      <Route path="/login" element={<Login />} />
      <Route path="/home" element={<Home />} />
    </Routes>
  </BrowserRouter>,
);
