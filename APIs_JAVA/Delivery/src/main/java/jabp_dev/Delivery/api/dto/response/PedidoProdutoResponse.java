package jabp_dev.Delivery.api.dto.response;

public record PedidoProdutoResponse(
        Long produtoId,
        String produtoNome,
        String produtosDescricao,
        Integer quantidade
) {
}
