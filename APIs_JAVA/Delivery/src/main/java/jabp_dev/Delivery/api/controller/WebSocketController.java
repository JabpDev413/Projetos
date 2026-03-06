package jabp_dev.Delivery.api.controller;

import jabp_dev.Delivery.api.dto.request.NotificacaoRequest;
import jabp_dev.Delivery.api.dto.response.NotificacaoResponse;
import jabp_dev.Delivery.api.entity.Usuario;
import jabp_dev.Delivery.api.exception.ErrorException;
import jabp_dev.Delivery.api.service.WebSocketService;
import jabp_dev.Delivery.utils.UtilsService;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.socket.CloseStatus;
import org.springframework.web.socket.TextMessage;
import org.springframework.web.socket.WebSocketSession;
import org.springframework.web.socket.handler.TextWebSocketHandler;
import tools.jackson.databind.ObjectMapper;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@RestController
@AllArgsConstructor
@RequestMapping("/notificacao")
public class WebSocketController extends TextWebSocketHandler {

    private WebSocketService webSocketService;
    private ObjectMapper objectMapper = new ObjectMapper();
    private UtilsService utilsService;

    @Override
    public void afterConnectionEstablished(WebSocketSession socketSession) throws IOException {
        try{
            String usuario = utilsService.getTokenForHeaders(socketSession);
            webSocketService.registrarUsuarioSession(usuario, socketSession);
            Map<String, String> connected = new HashMap<>();
            connected.put("status", "connected");
            String json = objectMapper.writeValueAsString(connected);
            socketSession.sendMessage(new TextMessage(json));
        }catch (IOException e){
            throw new ErrorException("Problemas de conexão");
        }
    }

    @Override
    public void handleTextMessage(WebSocketSession socketSession, TextMessage notificacao) throws IOException {
        String usuario = utilsService.getTokenForHeaders(socketSession);
        NotificacaoRequest requestNotificacao = objectMapper.readValue(notificacao.getPayload(), NotificacaoRequest.class);
        NotificacaoResponse notificacaoResponse = new NotificacaoResponse(
                requestNotificacao.notificacao()
        );
        webSocketService.sendMessage(notificacaoResponse, requestNotificacao.usuarioTo());
    }

    @Override
    public void afterConnectionClosed(WebSocketSession socketSession, CloseStatus closeStatus){
        String usuario = utilsService.getTokenForHeaders(socketSession);
        webSocketService.removerUsuarioSession(usuario);
    }
}
