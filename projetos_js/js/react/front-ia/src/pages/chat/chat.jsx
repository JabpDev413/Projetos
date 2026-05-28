import "./chat.css";

import { useState, useEffect } from "react";
import { toast } from "react-toastify";

/**Imports Icones */
import { FaCode } from "react-icons/fa6";
import { FaPlus } from "react-icons/fa6";
import { IoChatbubbleOutline } from "react-icons/io5";
import { IoTrashOutline } from "react-icons/io5";
import { FaBars } from "react-icons/fa6";
import { IoSend } from "react-icons/io5";

/**Imports components */
import { DivComponent } from "../../components/DivComponent.jsx";
import { ButtomComponent } from "../../components/ButtomComponent.jsx";
import { MessageInfo } from "../../helpers/MessageInfo.jsx";

/**Repositorio */
import { novaConversa, buscarConversar } from "../chat/ChatRepository.js";

export function Chat() {
  const [selecionado, setSelecionado] = useState(null);
  const [menuOpen, setMenuOpen] = useState(false);
  const [message, setMessage] = useState({ messagens: [] });
  const [conversaSelecionada, setConversaSelecionada] = useState({});

  let [conversas, setConversas] = useState([]);

  function isSelecionado(conversa) {
    setSelecionado(conversa.id);
    setMessage(conversa);
    setConversaSelecionada(conversa);
  }

  const mensagensOrdenadas = [...message.messagens].sort((a, b) => {
    const dataA = new Date(
      a.dtMsg.split("/").reverse().join("-") + "T" + a.hrMsh,
    );

    const dataB = new Date(
      b.dtMsg.split("/").reverse().join("-") + "T" + b.hrMsh,
    );

    return dataA - dataB;
  });

  function excluirConversa(id) {
    setConversas((prev) => prev.filter((conversa) => conversa.id !== id));
  }

  async function criarConversa() {
    const nova = await novaConversa();

    setConversas((prev) => [nova, ...prev]);

    setSelecionado(nova.id);
  }

  useEffect(() => {
    const load = async () => {
      try {
        let conver = await buscarConversar();
        setConversas(conver);
      } catch (err) {
        console.error(err);
      }
    };

    load();
  }, []);

  return (
    <>
      <MessageInfo />
      <DivComponent className="div-chat-page">
        {/**area menu */}
        <DivComponent className={`div-menu ${menuOpen ? "open" : ""}`}>
          <DivComponent className="div-titulo">
            <div id="div-ico">
              <FaCode className="ico-code" />
            </div>
            <DivComponent className="div-cabecalho">
              <h2 id="h2-titulo">Agente de IA</h2>
              <h3 id="h3-titulo">suporte e desenvolvimento</h3>
            </DivComponent>
          </DivComponent>
          <br />
          <ButtomComponent className="btn-nova-conv" onClick={criarConversa}>
            <FaPlus />
            Nova conversa
          </ButtomComponent>
          <br />
          <br />
          <h3 id="h3-conversas">Conversas</h3>
          {conversas.map((conversa) => (
            <DivComponent
              key={conversa.id}
              className={`div-conversas ${selecionado === conversa.id ? "active" : ""}`}
              onClick={() => isSelecionado(conversa)}
            >
              <IoChatbubbleOutline id="ico-msg" />

              <DivComponent className="div-p">
                <p id="p-titulo">{conversa.titulo}</p>
                <p id="p-dt-hr">
                  {conversa.data} - {conversa.hora}
                </p>
              </DivComponent>
              <IoTrashOutline
                id="ico-lixeira"
                onClick={(e) => {
                  e.stopPropagation();
                  excluirConversa(conversa.id);
                }}
              />
            </DivComponent>
          ))}
          <DivComponent className="div-foot">
            <p id="p-versao">V 1.0</p>
          </DivComponent>
        </DivComponent>

        <DivComponent className="div-chat">
          {/** area header chat */}
          <DivComponent
            className="div-chat-header"
            onClick={() => setMenuOpen(!menuOpen)}
          >
            <FaBars
              className="ico-menu-mobile"
              onClick={() => setMenuOpen(!menuOpen)}
            />
            <h2 id="h2-header-chat">{conversaSelecionada.titulo}</h2>
          </DivComponent>
          {/** area chat content */}
          <DivComponent className="div-chat-content">
            {mensagensOrdenadas.map((msg, index) => (
              <div
                key={index}
                className={`div-msg ${msg.eu ? "msg-user" : "msg-ia"}`}
              >
                {msg.eu || msg.ia}
              </div>
            ))}
          </DivComponent>
          {/** area chat msg */}
          <DivComponent className="div-input-msg">
            <DivComponent className="input-wrapper">
              <textarea
                className="input-msg"
                placeholder="Digite algo para começar"
                onKeyDown={(e) => {
                  if (e.key === "Enter" && !e.shiftKey) {
                    e.preventDefault();

                    //   enviarMensagem();
                  }
                }}
              />
              <ButtomComponent className="btn-enviar">
                <IoSend />
              </ButtomComponent>
            </DivComponent>
          </DivComponent>
        </DivComponent>
      </DivComponent>
    </>
  );
}
