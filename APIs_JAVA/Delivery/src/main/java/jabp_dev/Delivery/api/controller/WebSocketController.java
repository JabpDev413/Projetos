package jabp_dev.Delivery.api.controller;

import jabp_dev.Delivery.api.dto.request.NotificacaoRequest;
import jabp_dev.Delivery.api.dto.response.NotificacaoResponse;
import jabp_dev.Delivery.api.service.EntregadorManager;
import jabp_dev.Delivery.api.service.WebSocketService;
import jabp_dev.Delivery.utils.UtilsService;
import lombok.AllArgsConstructor;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.socket.CloseStatus;
import org.springframework.web.socket.TextMessage;
import org.springframework.web.socket.WebSocketSession;
import org.springframework.web.socket.handler.TextWebSocketHandler;
import tools.jackson.databind.ObjectMapper;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

@RestController
@AllArgsConstructor
@MessageMapping("/notificacao")
public class WebSocketController extends TextWebSocketHandler {

    private WebSocketService webSocketService;
    private ObjectMapper objectMapper = new ObjectMapper();
    private UtilsService utilsService;
    private EntregadorManager entregadorManager;

    @Override
    public void afterConnectionEstablished(WebSocketSession socketSession) throws IOException {
            String usuario = utilsService.getTokenForHeaders(socketSession);
            webSocketService.registrarUsuarioSession(usuario, socketSession);
            Map<String, String> connected = new HashMap<>();
            connected.put("status", "connected");
            String json = objectMapper.writeValueAsString(connected);
            socketSession.sendMessage(new TextMessage(json));
    }

    @Override
    public void handleTextMessage(WebSocketSession socketSession, TextMessage notificacao) throws IOException {

        String usuarioLogado = utilsService.getTokenForHeaders(socketSession);
        NotificacaoRequest requestNotificacao = objectMapper.readValue(notificacao.getPayload(), NotificacaoRequest.class);
        System.out.println("handleTextMessage: " + requestNotificacao);
        if ("LOCATION".equals(requestNotificacao.type())){
            entregadorManager.atualizarLocalizacao(usuarioLogado, "ONLINE", requestNotificacao.lat(), requestNotificacao.lng());
            System.out.println("Entregador " + usuarioLogado + " está em: " + requestNotificacao.lat() + ", " + requestNotificacao.lng());
        }else if("NOTIFICACAO_CLIENTE".equals(requestNotificacao.type())){
            NotificacaoResponse notificacaoResponse = new NotificacaoResponse(
                    requestNotificacao.notificacao(),
                    requestNotificacao.type(),
                    0L,
                    new ArrayList<>()


            );
            webSocketService.sendMessage(notificacaoResponse, requestNotificacao.usuarioTo());
        }else if("NOTIFICACAO_ENTREGADOR".equals(requestNotificacao.type())){

            NotificacaoResponse notificacaoResponse = new NotificacaoResponse(
                    requestNotificacao.notificacao(),
                    requestNotificacao.type(),
                    requestNotificacao.pedidoId(),
                    new ArrayList<>()

            );
            webSocketService.sendMessage(notificacaoResponse, requestNotificacao.usuarioTo());
        }else if("OFFLINE".equals(requestNotificacao.type()) || "EMROTA".equals(requestNotificacao.type())){
            System.out.println("Entregador " + usuarioLogado + "esta " + requestNotificacao.type());
            entregadorManager.mudaStatusEntregador(usuarioLogado, requestNotificacao.type());
            System.out.println("Entregador offline: " + entregadorManager.getEntregadorOffline());
        }else if("NOTIFICACAO_ADMIN".equals(requestNotificacao.type())){
            NotificacaoResponse notificacaoResponse = new NotificacaoResponse(
                    requestNotificacao.notificacao(),
                    requestNotificacao.type(),
                    0L,
                    new ArrayList<>()
            );
            webSocketService.sendMessage(notificacaoResponse, requestNotificacao.usuarioTo());

        }else if("LOCATION_UPDATE".equals(requestNotificacao.type())){
            entregadorManager.atualizarLocalizacao(usuarioLogado, "EMROTA", requestNotificacao.lat(), requestNotificacao.lng());
            System.out.println("Entregador " + usuarioLogado + " está em: "+ requestNotificacao.type() + " na posição: " + requestNotificacao.lat() + ", " + requestNotificacao.lng());
            NotificacaoResponse notificacaoResponse = new NotificacaoResponse(
                    requestNotificacao.lat() + ", " + requestNotificacao.lng(),
                    "LOCATION_MOTO",
                    requestNotificacao.pedidoId(),
                    new ArrayList<>()
            );
            webSocketService.sendMessage(notificacaoResponse, "");
        }
        else{
            NotificacaoResponse notificacaoResponse = new NotificacaoResponse(
                    requestNotificacao.notificacao(),
                    requestNotificacao.type(),
                    requestNotificacao.pedidoId(),
                    new ArrayList<>()

            );
            webSocketService.sendMessage(notificacaoResponse, requestNotificacao.usuarioTo());
        }
    }

    @Override
    public void afterConnectionClosed(WebSocketSession socketSession, CloseStatus closeStatus){
        String usuario = utilsService.getTokenForHeaders(socketSession);
        entregadorManager.removerEntregador(usuario);
        webSocketService.removerUsuarioSession(usuario);
    }
}
