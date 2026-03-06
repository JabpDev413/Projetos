package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.response.NotificacaoResponse;
import jabp_dev.Delivery.api.entity.Notificacao;
import jabp_dev.Delivery.api.entity.Usuario;
import jabp_dev.Delivery.api.repositorios.NotificacaoRepository;
import jabp_dev.Delivery.api.repositorios.UsuarioRepository;
import jabp_dev.Delivery.utils.UtilsService;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.web.socket.TextMessage;
import org.springframework.web.socket.WebSocketSession;
import tools.jackson.databind.ObjectMapper;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.Optional;
import java.util.concurrent.ConcurrentHashMap;

@Service
@AllArgsConstructor
public class WebSocketService {

    private static ConcurrentHashMap<String, WebSocketSession> usuariosList = new ConcurrentHashMap<>();
    private NotificacaoRepository notificacaoRepository;
    private UtilsService utilsService;
    private UsuarioRepository usuarioRepository;

    public void registrarUsuarioSession(String usuario, WebSocketSession socketSession){
        usuariosList.put(usuario,socketSession);
    }

    public void removerUsuarioSession(String usuario){
        usuariosList.remove(usuario);
    }

    public void sendMessage(NotificacaoResponse notificacaoResponse, String usuario) throws IOException {
        try{
            WebSocketSession socketSession = usuariosList.get(usuario);
            ObjectMapper objectMapper = new ObjectMapper();
            String json = objectMapper.writeValueAsString(notificacaoResponse);
            if (socketSession != null && socketSession.isOpen()) {
                socketSession.sendMessage(new TextMessage(json));
                salvarNotificacao(socketSession.getId(), notificacaoResponse.notificacao());
            }else{
                salvarNotificacao(socketSession.getId(), notificacaoResponse.notificacao());
            }
        }catch (IOException ignored){
            return;
        }
    }

    private void salvarNotificacao(String usuarioTo, String notificacao){
        Usuario usuarioFrom = utilsService.getUsuario();
        Optional<Usuario> usuarioOptionalTo = usuarioRepository.findByEmail(usuarioTo);
        if (usuarioOptionalTo.isPresent()){
            Notificacao notificacaoNova = Notificacao.builder()
                    .usuarioFrom(usuarioFrom)
                    .usuarioTo(usuarioOptionalTo.get())
                    .notificacao(notificacao)
                    .dataTime(LocalDateTime.now())
                    .visualizado(false)
                    .build();
            notificacaoRepository.save(notificacaoNova);
        }
    }
}
