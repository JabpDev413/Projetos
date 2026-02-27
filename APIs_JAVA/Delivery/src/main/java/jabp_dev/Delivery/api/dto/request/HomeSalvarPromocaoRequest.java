package jabp_dev.Delivery.api.dto.request;

public record HomeSalvarPromocaoRequest(
        Long produto,
        Double preco,
        Boolean ativa,
        Long produtoAdicional
) {
}
