package jabp.dev.gmail.com.innamoratoapi.core.controllers;


import jabp.dev.gmail.com.innamoratoapi.core.DTO.Request.RequestMessage;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponseMessage;
import jabp.dev.gmail.com.innamoratoapi.core.Exceptions.CustomException;
import jabp.dev.gmail.com.innamoratoapi.core.services.ServicosGeral;
import jabp.dev.gmail.com.innamoratoapi.core.services.WebSocketService;
import lombok.AllArgsConstructor;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.socket.CloseStatus;
import org.springframework.web.socket.TextMessage;
import org.springframework.web.socket.WebSocketSession;
import org.springframework.web.socket.handler.TextWebSocketHandler;
import tools.jackson.databind.ObjectMapper;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

@RestController
@AllArgsConstructor
@MessageMapping("/chat")
public class WebSocketController extends TextWebSocketHandler {


    private ObjectMapper objectMapper = new ObjectMapper();
    private ServicosGeral servicosGeral;
    private WebSocketService webSocketService;


    @Override
    public void afterConnectionEstablished(WebSocketSession socketSession)throws Exception{
        try{
            String usuario = servicosGeral.getTokenFromHeaders(socketSession);
            webSocketService.registrarUsuarioSession(usuario, socketSession);
            ObjectMapper objectMapper = new ObjectMapper();
            Map<String, String> connected = new HashMap<>();
            connected.put("status", "connected");
            String json = objectMapper.writeValueAsString(connected);
            socketSession.sendMessage(new TextMessage(json));
        }catch (Exception e){
            System.out.println("Conexão não estabelecida, afterConnectionEstablished: " + e.getMessage());
            return;
        }
    }

    @Override
    public void handleTextMessage(WebSocketSession socketSession, TextMessage message)throws Exception{
        try{
            String usuario = servicosGeral.getTokenFromHeaders(socketSession);
            RequestMessage requestMessage = objectMapper.readValue(message.getPayload(), RequestMessage.class);
            ResponseMessage responseMessage = new ResponseMessage(
                    usuario,
                    requestMessage.notificacao()
            );
            webSocketService.sendMessage(responseMessage, requestMessage.usuarioTo());
        }catch (Exception e){
            System.out.println("Problema ao enviar notificação, handleTextMessage: " + e.getMessage());
            throw new CustomException("Erro ao enviar notificação");
        }
    }

    @Override
    public void afterConnectionClosed(WebSocketSession socketSession, CloseStatus closeStatus)throws Exception{
        String usuario = servicosGeral.getTokenFromHeaders(socketSession);
        webSocketService.removerUsuarioSession(usuario);
    }
}
