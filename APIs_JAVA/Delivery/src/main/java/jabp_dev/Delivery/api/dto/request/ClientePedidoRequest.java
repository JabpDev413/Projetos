package jabp_dev.Delivery.api.dto.request;

import java.util.List;

public record ClientePedidoRequest(
        Double subtotal,
        Double taxaEntrega,
        Double troco,
        Long metodoPegamento,
        Boolean entregar,
        String endereco,
        String observacoes,
        List<ClienteCriarPedidoRequest> sacola
) {
}
