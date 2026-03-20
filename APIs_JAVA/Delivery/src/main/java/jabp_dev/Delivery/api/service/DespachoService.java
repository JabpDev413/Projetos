package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.response.NotificacaoResponse;
import jabp_dev.Delivery.api.dto.response.entregador.CoordenadasRequest;
import jabp_dev.Delivery.api.dto.response.entregador.EntregadorManagerDto;
import jabp_dev.Delivery.api.entity.Pedido;
import jabp_dev.Delivery.api.entity.Usuario;
import jabp_dev.Delivery.api.repositorios.PedidoRepository;
import jabp_dev.Delivery.api.repositorios.UsuarioRepository;
import jabp_dev.Delivery.utils.UtilsService;
import org.apache.logging.log4j.util.PropertySource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Lazy;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.Optional;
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


    @Async
    public void despacharPedido(Long pedidoId) throws IOException {

        Optional<Usuario> usuario = usuarioRepository.buscarAdmin();
        Map<EntregadorManagerDto, CoordenadasRequest> online = entregadorManager.getEntregadorOnlie();
        // 1. Converte a String de endereço do pedido em Coordenadas
        String coordendasLoja = usuario.get().getCoordenadas();
        String entregador = "";

        String[] partes = coordendasLoja.split(",");

        // 2. Converte para Double removendo espaços em branco extras
        double latLoja = Double.parseDouble(partes[0].trim());
        double lngLoja = Double.parseDouble(partes[1].trim());


        List<EntregadorManagerDto> candidatos = online.entrySet().stream()
                // Filtra por distância (7km) E se o status é EXATAMENTE "DISPONIVEL"
                .filter(e -> "DISPONIVEL".equals(e.getKey().status()) &&
                        calcularDistancia(latLoja, lngLoja, e.getValue().latitude(), e.getValue().longitude()) <= 7.0)
                .sorted(Comparator.comparingDouble(e ->
                        calcularDistancia(latLoja, lngLoja, e.getValue().latitude(), e.getValue().longitude())))
                .map(Map.Entry::getKey)
                .toList();

        // 4. Fluxo de convite (igual ao anterior)
        for (EntregadorManagerDto emailEntregador : candidatos) {
            if ("DISPONIVEL".equals(emailEntregador.status())){
                entregador = emailEntregador.entregador();
                boolean aceito = esperarAceite(pedidoId);

                if (aceito) {
                    System.out.println("O entregador " + emailEntregador + " aceitou o pedido!");
                    // Para o loop, pois o pedido já tem dono
                    return;
                }
            }else{
                entregador = "";
            }
        }
        NotificacaoResponse notificacaoResponse = new NotificacaoResponse(
                "Novo pedido",
                "NOTIFICACAO_ENTREGADOR",
                pedidoId
        );
        webSocketService.sendMessage(notificacaoResponse,entregador);
        esperarAceite(pedidoId);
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
}
