package jabp_dev.Delivery.api.dto.response;

import java.util.List;

public record NotificacaoResponse(
        String notificacao,
        String type,
        Long pedidoId,
        List<Long> idsPedidos

) {
}
