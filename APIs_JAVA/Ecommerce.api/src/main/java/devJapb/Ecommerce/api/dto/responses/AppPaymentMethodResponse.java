package devJapb.Ecommerce.api.dto.responses;

public record AppPaymentMethodResponse(
        Long id,
        String nome,
        String descricao,
        Boolean ative
) {
}
