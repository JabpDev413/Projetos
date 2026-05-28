package jabpDev.apiIA.service.chat;

import jabpDev.apiIA.dto.response.chat.MessageResponseDTO;
import jabpDev.apiIA.dto.response.chat.WebSocketResponseDTO;
import jabpDev.apiIA.entity.Usuario;
import jabpDev.apiIA.exception.ErrorException;
import jabpDev.apiIA.utils.UtilsServices;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.web.socket.TextMessage;
import org.springframework.web.socket.WebSocketSession;

import java.io.IOException;
import java.util.concurrent.ConcurrentHashMap;

@Service
@AllArgsConstructor
public class WebSocketService {


    private static ConcurrentHashMap<Long, WebSocketSession> usuariosList = new ConcurrentHashMap<>();
    private ChatService chatService;
    private UtilsServices utilsServices;


    public void regitrarSession(Long usuarioId, WebSocketSession socketSession){
        usuariosList.put(usuarioId, socketSession);
    }

    public void removeSession(Long usuarioId){
        usuariosList.remove(usuarioId);
    }

    public void sendMessageIA(WebSocketResponseDTO socketResponseDTO){
        try {
            MessageResponseDTO messageResponseDTO = chatService.conversarIa(socketResponseDTO);
            WebSocketSession webSocketSession = usuariosList.get(socketResponseDTO.usuarioId());
            webSocketSession.sendMessage(new TextMessage(messageResponseDTO.toString()));
        } catch (IOException e) {
            System.err.println("sendMessageIA: " + e.getMessage());
            throw new ErrorException("Não foi possível conversar com a IA");
        } catch (Exception e) {
            System.err.println("sendMessageIA: " + e.getMessage());
            throw new ErrorException("Não foi possível conversar com a IA");
        }
    }
}
