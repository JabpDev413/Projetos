package jabp_dev.Delivery.api.dto.response;

public record NotificacaoResponse(
        String notificacao,
        String type,
        Long pedidoId

) {
}
