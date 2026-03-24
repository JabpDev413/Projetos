package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.response.NotificacaoResponse;
import jabp_dev.Delivery.api.dto.response.entregador.CoordenadasRequest;
import jabp_dev.Delivery.api.dto.response.entregador.EntregadorManagerDto;
import jabp_dev.Delivery.api.entity.Pedido;
import jabp_dev.Delivery.api.entity.PedidosRecusadosEntregador;
import jabp_dev.Delivery.api.entity.Usuario;
import jabp_dev.Delivery.api.exception.ErrorException;
import jabp_dev.Delivery.api.repositorios.PedidoRepository;
import jabp_dev.Delivery.api.repositorios.PedidosRecusadosEntregadorRepository;
import jabp_dev.Delivery.api.repositorios.UsuarioRepository;
import jabp_dev.Delivery.utils.UtilsService;
import org.apache.logging.log4j.util.PropertySource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Lazy;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.*;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;

@Service
public class DespachoService {

    @Autowired
    private UtilsService utilsService;
    @Autowired
    private GeocodeService geocodeService;
    @Autowired
    private PedidoRepository pedidoRepository;
    @Autowired
    private EntregadorManager entregadorManager;
    @Autowired
    @Lazy
    private WebSocketService webSocketService;
    @Autowired
    UsuarioRepository usuarioRepository;
    @Autowired
    private PedidosRecusadosEntregadorRepository pedidosRecusadosEntregadorRepository;

    @Autowired
    private final ScheduledExecutorService scheduler = Executors.newScheduledThreadPool(5);



    @Async
    public void despacharPedido(Long pedidoId) throws IOException {

        Optional<Usuario> usuario = usuarioRepository.buscarAdmin();
        Map<EntregadorManagerDto, CoordenadasRequest> online = entregadorManager.getEntregadorOnlie();
        // 1. Converte a String de endereço do pedido em Coordenadas
        String coordendasLoja = usuario.get().getCoordenadas();
        String entregador = "";


        if (online.isEmpty()){
            NotificacaoResponse notificacaoResponse = new NotificacaoResponse(
                    "Nenhum entregador online",
                    "NOTIFICACAO_ADMIN",
                    0L,
                    new ArrayList<>()
            );
            webSocketService.sendMessage(notificacaoResponse, "Admin");
            return;
        }

        Optional<Pedido> pedidoAtual = pedidoRepository.findById(pedidoId);

        String[] partes = coordendasLoja.split(",");
        String[] partesP = pedidoAtual.get().getCliente().getCoordenadas().split(",");

        // 2. Converte para Double removendo espaços em branco extras
        double latLoja = Double.parseDouble(partes[0].trim());
        double lngLoja = Double.parseDouble(partes[1].trim());

        double latPAtual = Double.parseDouble(partesP[0].trim());
        double lngPAtual = Double.parseDouble(partesP[1].trim());

        List<Long> idsParaDespachar = buscarPedidosProximos(pedidoId, latPAtual,lngPAtual);
//        Object payloadFinal = (idsParaDespachar.size() == 1) ? pedidoId : idsParaDespachar;
        List<Long> payloadFinal = idsParaDespachar;


        List<EntregadorManagerDto> candidatos = online.entrySet().stream()
                // Filtra por distância (7km) E se o status é EXATAMENTE "DISPONIVEL"
                .filter(e -> "ONLINE".equals(e.getKey().status()) &&
                        calcularDistancia(latLoja, lngLoja, e.getValue().latitude(), e.getValue().longitude()) <= 7.0)
                .sorted(Comparator.comparingDouble(e ->
                        calcularDistancia(latLoja, lngLoja, e.getValue().latitude(), e.getValue().longitude())))
                .map(Map.Entry::getKey)
                .toList();

        // 4. Fluxo de convite (igual ao anterior)
        for (EntregadorManagerDto emailEntregador : candidatos) {
            NotificacaoResponse notificacaoResponse = new NotificacaoResponse(
                    "Novo pedido",
                    "NOTIFICACAO_ENTREGADOR",
                    0L,
                    payloadFinal
            );
            webSocketService.sendMessage(notificacaoResponse,emailEntregador.entregador());
            System.out.println("Convite enviado para: " + emailEntregador);

            boolean aceito = esperarAceite(pedidoId);
            System.err.println("esperarAceite " + aceito);
            if (aceito) {
                System.out.println("O entregador " + emailEntregador + " aceitou o pedido!");
                // Para o loop, pois o pedido já tem dono
                return;
            }
            else{
                System.err.println("O entregador " + emailEntregador + " não aceitou o pedido!");
                NotificacaoResponse notificacaoResponseCancelado = new NotificacaoResponse(
                        "Pedido indisponível",
                        "NOTIFICACAO_ENTREGADOR",
                        0L,
                        new ArrayList<>()
                );

                webSocketService.sendMessage(notificacaoResponseCancelado,emailEntregador.entregador());
                entregadorManager.mudaStatusEntregador(emailEntregador.entregador(), "BLOQUEADO");
                salvarPedidoRecusadosEntregador(emailEntregador,payloadFinal);
                agendarDesbloqueio();
            }
        }
    }

    private double calcularDistancia(double lat1, double lon1, double lat2, double lon2) {
        double R = 6371; // Raio da Terra em km
        double dLat = Math.toRadians(lat2 - lat1);
        double dLon = Math.toRadians(lon2 - lon1);
        double a = Math.sin(dLat / 2) * Math.sin(dLat / 2) +
                Math.cos(Math.toRadians(lat1)) * Math.cos(Math.toRadians(lat2)) *
                        Math.sin(dLon / 2) * Math.sin(dLon / 2);
        double c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
        return R * c;
    }

    private boolean esperarAceite(Long pedidoId) {
        try {
            for (int i = 0; i < 6; i++) {
                Thread.sleep(5000);
                Pedido p = pedidoRepository.findById(pedidoId).orElse(null);
                if (p != null && p.getEntregador() != null) return true;
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
        return false;
    }

    private List<Long> buscarPedidosProximos(Long pedidoId, double latBase, double lngBase){
        List<Long> grupoIds = new ArrayList<>();
        grupoIds.add(pedidoId);

        List<Pedido> outrosPedidos = pedidoRepository.buscarPedidosProntos("Pronto").stream()
                .filter(p -> !p.getId().equals(pedidoId))
                .toList();

        for(Pedido p : outrosPedidos){
            if (grupoIds.size() >= 5) break;

            String[] partes = p.getCliente().getCoordenadas().split(",");

            // 2. Converte para Double removendo espaços em branco extras
            double latP = Double.parseDouble(partes[0].trim());
            double lngP = Double.parseDouble(partes[1].trim());

            double dist = calcularDistancia(latBase, lngBase, latP, lngP);

            if (dist <= 1.5){
                grupoIds.add(p.getId());
            }
        }
        return grupoIds;
    }

    private void agendarDesbloqueio() {
        scheduler.schedule(() -> {
            EntregadorManagerDto entregadorBloquado = entregadorManager.getEntregadorBloqueado();

            if ("BLOQUEADO".equals(entregadorBloquado.status())) {
                entregadorManager.mudaStatusEntregador(entregadorBloquado.entregador(), "DISPONIVEL");
                System.out.println("Entregador " + entregadorBloquado.entregador() + " liberado!");
            }
        }, 5, TimeUnit.MINUTES);
    }

    private void salvarPedidoRecusadosEntregador(EntregadorManagerDto entregadoDto, List<Long> idsPedidos){
        Optional<Usuario> entregador = usuarioRepository.findByEmail(entregadoDto.entregador());
        for (Long pedidoId : idsPedidos){
            Optional<Pedido> pedido = pedidoRepository.findById(pedidoId);
            if (pedido.isPresent()){
                PedidosRecusadosEntregador recusa = PedidosRecusadosEntregador.builder()
                        .entregador(entregador.orElse(null))
                        .pedido(pedido.get())
                        .dataCancelamento(LocalDateTime.now())
                        .build();
                pedidosRecusadosEntregadorRepository.save(recusa);
            }
        }
    }
}
