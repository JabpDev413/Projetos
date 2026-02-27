package jabp_dev.Delivery.api.dto.response;

public record MetodosPagamentoResponse(
        Long id,
        String metodo,
        String sigla
) {
}
