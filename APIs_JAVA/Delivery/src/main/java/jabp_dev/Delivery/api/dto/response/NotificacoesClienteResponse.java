package jabp_dev.Delivery.api.dto.response;

public record NotificacoesClienteResponse(
        Long pedidoId,
        String status,
        String notificacao,
        Boolean visualizado
) {
}
