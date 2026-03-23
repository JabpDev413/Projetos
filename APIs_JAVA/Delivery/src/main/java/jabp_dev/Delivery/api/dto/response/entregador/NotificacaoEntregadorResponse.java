package jabp_dev.Delivery.api.dto.response.entregador;

import java.util.List;

public record NotificacaoEntregadorResponse(
        List<Long> idsPedidos,
        String notificacao,
        String type
) {
}
