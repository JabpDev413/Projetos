package jabp_dev.Delivery.api.dto.response;

public record PromocaoResponse(
        Long id,
        String nome,
        String descricao,
        Double precoOriginal,
        Double precoPromocional,
        String foto
) {
}
