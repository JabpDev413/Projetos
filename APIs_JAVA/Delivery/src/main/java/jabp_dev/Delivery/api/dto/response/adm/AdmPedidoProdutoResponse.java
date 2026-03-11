package jabp_dev.Delivery.api.dto.response.adm;

public record AdmPedidoProdutoResponse(
        Long produtoId,
        String produtoNome,
        Integer quantidade,
        Double preco
) {
}
