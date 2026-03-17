package jabp_dev.Delivery.api.dto.response.adm;

public record AdmMetodosPagamentoResponse(
        Long id,
        String metodo,
        Boolean ativo
) {
}
