package jabp_dev.Delivery.api.dto.request;

public record ClienteCriarPedidoRequest(
        Long produtoId,
        int quantidade,
        Double preco
) {
}
