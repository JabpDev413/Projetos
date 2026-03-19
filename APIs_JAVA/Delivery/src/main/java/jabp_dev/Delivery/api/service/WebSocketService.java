package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.response.NotificacaoResponse;
import jabp_dev.Delivery.api.entity.Notificacao;
import jabp_dev.Delivery.api.entity.Pedido;
import jabp_dev.Delivery.api.entity.Usuario;
import jabp_dev.Delivery.api.enuns.TipoUsuario;
import jabp_dev.Delivery.api.exception.ErrorException;
import jabp_dev.Delivery.api.repositorios.NotificacaoRepository;
import jabp_dev.Delivery.api.repositorios.PedidoRepository;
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
    private PedidoRepository pedidoRepository;

    public void registrarUsuarioSession(String usuario, WebSocketSession socketSession){
        Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(usuario);
        if (usuarioOptional.isPresent()){
            Usuario user = usuarioOptional.get();
            if (user.getTipo().equals(TipoUsuario.ADMIN)){
                usuariosList.put(user.getNome(),socketSession);
                System.out.println("ADMIN conectado nome: " + user.getNome());
            }else{
                usuariosList.put(user.getEmail(),socketSession);
                if (user.getTipo().equals(TipoUsuario.CLIENTE)){
                    System.out.println("CLIENTE conectado email: " + user.getEmail());
                }else{
                    System.out.println("ENTREGADOR conectado email: " + user.getEmail());
                }
            }
        }else{
            throw new ErrorException("Problema ao conectar usuário");
        }

    }

    public void removerUsuarioSession(String usuario){
        Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(usuario);
        if (usuarioOptional.isPresent()){
            Usuario user = usuarioOptional.get();
            if (user.getTipo().equals(TipoUsuario.ADMIN)){
                usuariosList.remove(user.getNome());
            }else{
                usuariosList.remove(user.getEmail());
            }
        }else{
            throw new ErrorException("Usuário não conectado");
        }

    }

    public void sendMessage(NotificacaoResponse notificacaoResponse, String usuario) throws IOException {
        try{
            String user = "";
            if (usuario.equals("ADMIN")){
                Optional<Usuario> usuarioOptional = usuarioRepository.findByNome(usuario);
                user = usuarioOptional.get().getNome();
            }else{
                Optional<Pedido> pedidoOptional = pedidoRepository.findById(Long.parseLong(usuario));

                Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(pedidoOptional.get().getCliente().getEmail());
                user = usuarioOptional.get().getEmail();
            }
            System.out.println("Notificacao enviada para: " + user);
            WebSocketSession socketSession = usuariosList.get(user);
            ObjectMapper objectMapper = new ObjectMapper();
            String json = objectMapper.writeValueAsString(notificacaoResponse);
            if (socketSession != null && socketSession.isOpen()) {
                socketSession.sendMessage(new TextMessage(json));
                salvarNotificacao(user, notificacaoResponse.notificacao());
            }else{
                salvarNotificacao(user, notificacaoResponse.notificacao());
            }
        }catch (IOException ignored){
            return;
        }
    }

    private void salvarNotificacao(String usuarioTo, String notificacao) {
        Optional<Usuario> destinatario = usuarioRepository.findByEmail(usuarioTo);
        Notificacao notificacaoNova = Notificacao.builder()
                .usuarioTo(destinatario.get())
                .notificacao(notificacao)
                .dataTime(LocalDateTime.now())
                .visualizado(false)
                .pedido(pedidoRepository.findByCliente(destinatario.get()).get())
                .build();
            try {
                System.out.println("to: " + destinatario.get().getEmail());
                notificacaoRepository.save(notificacaoNova);
            } catch (Exception e) {
                // Isso evita que o erro de ID duplicado (Sequence) derrube o WebSocket
                System.err.println("Erro ao salvar notificação no banco: " + e.getMessage());
            }
        }
    }

