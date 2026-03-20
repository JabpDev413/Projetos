package jabp_dev.Delivery.api.dto.response.entregador;

public record NotificacaoEntregadorResponse(
        Long pedidoId,
        String notificacao,
        String type
) {
}
