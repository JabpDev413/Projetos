package jabp_dev.Delivery.api.dto.response.entregador;

public record EntregadorPedidoProdutoResponse(
        Long id,
        Long codigo,
        Double valor,
        String cliente,
        Long quantidadeItens,
        String status,
        String endereco,
        Double taxaEntrega,
        String coordenadas

) {
}
