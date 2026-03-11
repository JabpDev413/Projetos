package jabp_dev.Delivery.api.dto.response.adm;

import java.util.List;

public record AdmPedidoPorStatusResponse(
        String status,
        List<AdmPedidoResponse> pedidos
) {
}
