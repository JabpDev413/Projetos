package jabp.dev.gmail.com.innamoratoapi.core.services;


import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponseMessage;
import jabp.dev.gmail.com.innamoratoapi.core.Exceptions.CustomException;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.web.socket.TextMessage;
import org.springframework.web.socket.WebSocketSession;
import tools.jackson.databind.ObjectMapper;

import java.util.concurrent.ConcurrentHashMap;

@Service
@AllArgsConstructor
public class WebSocketService {

    private static ConcurrentHashMap<String, WebSocketSession> usuarios = new ConcurrentHashMap<>();

    public void registrarUsuarioSession(String usuarioId, WebSocketSession socketSession)throws Exception{
        try{
            usuarios.put(usuarioId, socketSession);
        }catch (Exception e){
            System.out.println("Conexão não estabelecida: " + e.getMessage());
            throw new CustomException("Sem conexão");
        }
    }
    public void removerUsuarioSession(String usuarioId)throws Exception{
        try{
            usuarios.remove(usuarioId);
        }catch (Exception e ){
            System.out.println("Conexão não encerrada: " + e.getMessage());
        }
    }
    public void sendMessage(ResponseMessage message, String usuarioTo)throws Exception{
        try{
            WebSocketSession socketSessionTo = usuarios.get(usuarioTo);
            ObjectMapper objectMapper = new ObjectMapper();
            String json = objectMapper.writeValueAsString(message);
            if (socketSessionTo != null && socketSessionTo.isOpen()){
                socketSessionTo.sendMessage(new TextMessage(json));
            }else{
                return;
            }
        }catch (Exception e){
            System.out.println(e.getMessage());
            throw new CustomException("Não foi possível enviar a notificação");
        }
    }
}
