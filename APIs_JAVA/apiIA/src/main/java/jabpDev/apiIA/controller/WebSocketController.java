package jabpDev.apiIA.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import jabpDev.apiIA.dto.request.chat.WebSocketRequestDTO;
import jabpDev.apiIA.dto.response.chat.WebSocketResponseDTO;
import jabpDev.apiIA.entity.Usuario;
import jabpDev.apiIA.utils.UtilsServices;
import lombok.AllArgsConstructor;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.socket.CloseStatus;
import org.springframework.web.socket.TextMessage;
import org.springframework.web.socket.WebSocketSession;
import org.springframework.web.socket.handler.TextWebSocketHandler;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@RestController
@AllArgsConstructor
@MessageMapping("/messages")
public class WebSocketController extends TextWebSocketHandler {

    private UtilsServices utilsServices;
    private ObjectMapper objectMapper = new ObjectMapper();
    private WebSocketService webSocketService;


    @Override
    public void afterConnectionEstablished(WebSocketSession socketSession) throws IOException{
        Usuario usuario = utilsServices.getUsuario();
        socketSession.regitrarSession(usuario.getId(), socketSession);
        WebSocketResponseDTO socketResponseDTO = new WebSocketResponseDTO(
                "status",
                "Conectado"
        );
        socketSession.sendMessage(new TextMessage(socketResponseDTO.toString()));
    }

    @Override
    public void handleTextMessage(WebSocketSession socketSession, TextMessage message) throws IOException{
        Usuario usuario = utilsServices.getUsuario();
        WebSocketRequestDTO socketRequestDTO = objectMapper.readValue(message.getPayload(), WebSocketRequestDTO.class);
        if (socketRequestDTO.from().equals("IA")){
            WebSocketResponseDTO socketResponseDTO = new WebSocketResponseDTO(
                    usuario.getUsuario(),
                    socketRequestDTO.conteudo()
            );
            webSocketService.sendMessage(socketResponseDTO);
        }
    }

    @Override
    public void afterConnectionClosed(WebSocketSession socketSession, CloseStatus closeStatus){
        Usuario usuario = utilsServices.getUsuario();
        webSocketService.removeSession(usuario.getId());
    }
}
