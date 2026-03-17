package jabp_dev.Delivery.api.dto.request;

public record MetodosPagamentoRequest(
        Long id,
        String nome,
        Boolean ativo
) {
}
