package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.response.NotificacaoResponse;
import jabp_dev.Delivery.api.entity.Notificacao;
import jabp_dev.Delivery.api.entity.Usuario;
import jabp_dev.Delivery.api.exception.ErrorException;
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
        Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(usuario);
        if (usuarioOptional.isPresent()){
            Usuario user = usuarioOptional.get();
            if (user.getAdm()){
                usuariosList.put(user.getNome(),socketSession);
                System.out.println("Usuario conectado nome: " + user.getNome());
            }else{
                usuariosList.put(user.getEmail(),socketSession);
                System.out.println("Usuario conectado email: " + user.getEmail());
            }
        }else{
            throw new ErrorException("Problema ao conectar usuário");
        }

    }

    public void removerUsuarioSession(String usuario){
        Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(usuario);
        if (usuarioOptional.isPresent()){
            Usuario user = usuarioOptional.get();
            if (user.getAdm()){
                usuariosList.remove(user.getNome());
            }else{
                usuariosList.remove(user.getEmail());
            }
        }else{
            throw new ErrorException("Usuário não conectado");
        }

    }

    public void sendMessage(NotificacaoResponse notificacaoResponse, String usuario) throws IOException {
        System.out.println("Notificacao enviada para: " + usuario);
        try{
            String user = "";
            if (usuario.equals("Admin")){
                Optional<Usuario> usuarioOptional = usuarioRepository.findByNome(usuario);
                user = usuarioOptional.get().getNome();
            }else{
                Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(usuario);
                user = usuarioOptional.get().getEmail();
            }
            System.out.println("Notificacao enviada para user: " + user);
            WebSocketSession socketSession = usuariosList.get(user);
            System.out.println("socketSession: " + socketSession.isOpen());
            ObjectMapper objectMapper = new ObjectMapper();
            String json = objectMapper.writeValueAsString(notificacaoResponse);
            if (socketSession != null && socketSession.isOpen()) {
                System.out.println("socketSession open: ");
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

        if (usuarioFrom.getAdm()){
            Optional<Usuario> usuarioOptionalTo = usuarioRepository.findByNome(usuarioTo);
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
        }else{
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
}
