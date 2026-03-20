package jabp_dev.Delivery.api.dto.request;

public record NotificacaoRequest(
        String usuarioTo, String notificacao, Double lat, Double lng, String type, Long pedidoId
) {
}
