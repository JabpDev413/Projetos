package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.response.NotificacaoResponse;
import jabp_dev.Delivery.api.dto.response.entregador.CoordenadasRequest;
import jabp_dev.Delivery.api.dto.response.entregador.EntregadorManagerDto;
import jabp_dev.Delivery.api.dto.response.entregador.NotificacaoEntregadorResponse;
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
import java.util.ArrayList;
import java.util.Map;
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

    private DespachoService despachoService;

    public void registrarUsuarioSession(String usuario, WebSocketSession socketSession) {
        Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(usuario);
        if (usuarioOptional.isPresent()) {
            Usuario user = usuarioOptional.get();
            if (user.getTipo().equals(TipoUsuario.ADMIN)) {
                usuariosList.put(user.getNome(), socketSession);
                System.out.println("ADMIN conectado nome: " + user.getNome());
            } else {
                usuariosList.put(user.getEmail(), socketSession);
                if (user.getTipo().equals(TipoUsuario.CLIENTE)) {
                    System.out.println("CLIENTE conectado email: " + user.getEmail());
                } else {
                    System.out.println("ENTREGADOR conectado email: " + user.getEmail());
                }
            }
        } else {
            throw new ErrorException("Problema ao conectar usuário");
        }

    }

    public void removerUsuarioSession(String usuario) {
        Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(usuario);
        if (usuarioOptional.isPresent()) {
            Usuario user = usuarioOptional.get();
            if (user.getTipo().equals(TipoUsuario.ADMIN)) {
                usuariosList.remove(user.getNome());
            } else {
                usuariosList.remove(user.getEmail());
            }
        } else {
            throw new ErrorException("Usuário não conectado");
        }

    }

    public void sendMessage(NotificacaoResponse notificacaoResponse, String usuario) throws IOException {
        try {
            System.out.println("Usuario q entra no sendMessage: " + usuario);
            String user = "";
            if ("NOTIFICACAO_ADMIN".equals(notificacaoResponse.type())) {
                Optional<Usuario> usuarioOptional = usuarioRepository.buscarAdmin();
                user = usuarioOptional.get().getNome();
                WebSocketSession socketSession = usuariosList.get(user);
                ObjectMapper objectMapper = new ObjectMapper();
                String json = objectMapper.writeValueAsString(notificacaoResponse);
                if (socketSession != null && socketSession.isOpen()) {
                    System.err.println("Notificacao enviada para: " + user);
                    socketSession.sendMessage(new TextMessage(json));
                    salvarNotificacao(user, notificacaoResponse.notificacao());
                } else {
                    System.err.println("Notificacao gravada no banco para: " + user);
                    salvarNotificacao(user, notificacaoResponse.notificacao());
                }
            } else if("NOTIFICACAO_CLIENTE".equals(notificacaoResponse.type())) {
                Optional<Pedido> pedidoOptional = pedidoRepository.findById((notificacaoResponse.pedidoId()));

                Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(pedidoOptional.get().getCliente().getEmail());
                user = usuarioOptional.get().getEmail();
                System.out.println("Notificacao enviada para: " + user);
                WebSocketSession socketSession = usuariosList.get(user);
                ObjectMapper objectMapper = new ObjectMapper();
                String json = objectMapper.writeValueAsString(notificacaoResponse);
                if (socketSession != null && socketSession.isOpen()) {
                    socketSession.sendMessage(new TextMessage(json));
                    salvarNotificacao(user, notificacaoResponse.notificacao());
                } else {
                    salvarNotificacao(user, notificacaoResponse.notificacao());
                }
            }else if("NOVO_PEDIDO".equals(notificacaoResponse.type())){
                Optional<Pedido> pedidoOptional = pedidoRepository.findById((notificacaoResponse.pedidoId()));

                Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(pedidoOptional.get().getCliente().getEmail());
                user = usuarioOptional.get().getEmail();
                System.out.println("Notificacao enviada para: " + user);
                WebSocketSession socketSession = usuariosList.get(user);
                ObjectMapper objectMapper = new ObjectMapper();
                String json = objectMapper.writeValueAsString(notificacaoResponse);
                if (socketSession != null && socketSession.isOpen()) {
                    socketSession.sendMessage(new TextMessage(json));
                    salvarNotificacao(user, notificacaoResponse.notificacao());
                } else {
                    salvarNotificacao(user, notificacaoResponse.notificacao());
                }
                despachoService.despacharPedido(notificacaoResponse.pedidoId());
            }else if("NOTIFICACAO_ENTREGADOR".equals(notificacaoResponse.type())){

                WebSocketSession socketSession = usuariosList.get(usuario);
                NotificacaoEntregadorResponse response = new NotificacaoEntregadorResponse(
                        notificacaoResponse.idsPedidos(),
                        notificacaoResponse.notificacao(),
                        notificacaoResponse.type()

                );
                ObjectMapper objectMapper = new ObjectMapper();
                String json = objectMapper.writeValueAsString(response);
                System.out.println("Notificacao enviada para: " + usuario);
                socketSession.sendMessage(new TextMessage(json));
                salvarNotificacao(usuario, notificacaoResponse.notificacao());
            }else if ("LOCATION_MOTO".equals(notificacaoResponse.type())){
                Optional<Pedido> pedidoOptional = pedidoRepository.findById(notificacaoResponse.pedidoId());
                if (pedidoOptional.isPresent()){
                    Pedido pedido = pedidoOptional.get();
                    if (pedido.getStatus().equals("Caminho")){
                        WebSocketSession socketSession = usuariosList.get(pedido.getCliente().getEmail());
                        NotificacaoResponse response = new NotificacaoResponse(
                                notificacaoResponse.notificacao(),
                                "LOCATION_MOTO",
                                pedido.getId(),
                                new ArrayList<>()
                        );
                        ObjectMapper objectMapper = new ObjectMapper();
                        String json = objectMapper.writeValueAsString(response);
                        System.out.println("Notificacao enviada para: " + pedido.getCliente().getEmail());
                        if (socketSession != null && socketSession.isOpen()){
                            socketSession.sendMessage(new TextMessage(json));
                            salvarNotificacao(pedido.getCliente().getEmail(), notificacaoResponse.type());
                        }else{
                            salvarNotificacao(pedido.getCliente().getEmail(), notificacaoResponse.type());
                        }

                    }
                }
            }else if("FINALIZADO".equals(notificacaoResponse.type())){
                Optional<Pedido> optionalPedido = pedidoRepository.findById(notificacaoResponse.pedidoId());
                if (optionalPedido.isPresent()){
                    Pedido pedido = optionalPedido.get();
                    WebSocketSession socketSessionCliente = usuariosList.get(pedido.getCliente().getEmail());
                    WebSocketSession socketSessionAdmin = usuariosList.get("Admin");
                    NotificacaoResponse response = new NotificacaoResponse(
                            "Pedido finalizado",
                            "FINALIZADO",
                            pedido.getId(),
                            new ArrayList<>()
                    );
                    ObjectMapper objectMapper = new ObjectMapper();
                    String json = objectMapper.writeValueAsString(response);
                    System.out.println("Notificacao enviada para: " + pedido.getCliente().getEmail());
                    if (socketSessionCliente != null && socketSessionCliente.isOpen()){
                        socketSessionCliente.sendMessage(new TextMessage(json));
                        socketSessionAdmin.sendMessage(new TextMessage(json));
                        salvarNotificacao(pedido.getCliente().getEmail(), notificacaoResponse.notificacao());
                    }else{
                        salvarNotificacao(pedido.getCliente().getEmail(), notificacaoResponse.notificacao());
                    }
                }
            }else{
                WebSocketSession socketSessionAdmin = usuariosList.get("Admin");
                ObjectMapper objectMapper = new ObjectMapper();
                String json = objectMapper.writeValueAsString(notificacaoResponse);
                if (socketSessionAdmin != null && socketSessionAdmin.isOpen()){
                    socketSessionAdmin.sendMessage(new TextMessage(json));
                    socketSessionAdmin.sendMessage(new TextMessage(json));
                    salvarNotificacao("Admin", notificacaoResponse.notificacao());
                }else{
                    salvarNotificacao("Admin", notificacaoResponse.notificacao());
                }
            }
        } catch (IOException ignored) {
            return;
        }
    }

    public void sendMessageEntregador(NotificacaoResponse notificacaoResponse, String usuario) throws IOException {
        try {
            System.out.println("Usuario q entra no sendMessage: " + usuario);
            String user = "";
            if ("NOTIFICACAO_ADMIN".equals(notificacaoResponse.type())) {
                Optional<Usuario> usuarioOptional = usuarioRepository.buscarAdmin();
                user = usuarioOptional.get().getEmail();
                System.out.println("Notificacao enviada para: " + user);
                WebSocketSession socketSession = usuariosList.get(user);
                ObjectMapper objectMapper = new ObjectMapper();
                String json = objectMapper.writeValueAsString(notificacaoResponse);
                if (socketSession != null && socketSession.isOpen()) {
                    socketSession.sendMessage(new TextMessage(json));
                    salvarNotificacao(user, notificacaoResponse.notificacao());
                } else {
                    salvarNotificacao(user, notificacaoResponse.notificacao());
                }
            } else if("NOTIFICACAO_CLIENTE".equals(notificacaoResponse.type())) {
                Optional<Pedido> pedidoOptional = pedidoRepository.findById((notificacaoResponse.pedidoId()));

                Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(pedidoOptional.get().getCliente().getEmail());
                user = usuarioOptional.get().getEmail();
                System.out.println("Notificacao enviada para: " + user);
                WebSocketSession socketSession = usuariosList.get(user);
                ObjectMapper objectMapper = new ObjectMapper();
                String json = objectMapper.writeValueAsString(notificacaoResponse);
                if (socketSession != null && socketSession.isOpen()) {
                    socketSession.sendMessage(new TextMessage(json));
                    salvarNotificacao(user, notificacaoResponse.notificacao());
                } else {
                    salvarNotificacao(user, notificacaoResponse.notificacao());
                }
            }else if("NOVO_PEDIDO".equals(notificacaoResponse.type())){
                despachoService.despacharPedido(notificacaoResponse.pedidoId());
            }else if("NOTIFICACAO_ENTREGADOR".equals(notificacaoResponse.type())){

                WebSocketSession socketSession = usuariosList.get(usuario);
                NotificacaoEntregadorResponse response = new NotificacaoEntregadorResponse(
                        notificacaoResponse.idsPedidos(),
                        notificacaoResponse.notificacao(),
                        notificacaoResponse.type()
                );
                ObjectMapper objectMapper = new ObjectMapper();
                String json = objectMapper.writeValueAsString(response);
                System.out.println("Notificacao enviada para: " + usuario);
                socketSession.sendMessage(new TextMessage(json));
                salvarNotificacao(usuario, notificacaoResponse.notificacao());
            }
        } catch (IOException ignored) {
            return;
        }
    }

    private void salvarNotificacao(String usuarioTo, String notificacao) {
        Optional<Usuario> destinatario = usuarioRepository.findByEmail(usuarioTo);

        if (destinatario.isPresent()) {
            // CORREÇÃO: Usar findTop... para pegar apenas o pedido mais recente
            // Isso evita o erro de "48 results were returned"
            Optional<Pedido> ultimoPedido = pedidoRepository.findTopByClienteOrderByIdDesc(destinatario.get());

            if (ultimoPedido.isPresent()) {
                Notificacao notificacaoNova = Notificacao.builder()
                        .usuarioTo(destinatario.get())
                        .notificacao(notificacao)
                        .dataTime(LocalDateTime.now())
                        .visualizado(false)
                        .pedido(ultimoPedido.get()) // Associa ao último pedido do cliente
                        .build();
                try {
                    System.out.println("Salvando notificação para: " + destinatario.get().getEmail());
                    notificacaoRepository.save(notificacaoNova);
                } catch (Exception e) {
                    System.err.println("Erro ao salvar notificação no banco: " + e.getMessage());
                }
            } else {
                System.err.println("Notificação não salva: Nenhum pedido encontrado para o cliente.");
            }
        }
    }

}

