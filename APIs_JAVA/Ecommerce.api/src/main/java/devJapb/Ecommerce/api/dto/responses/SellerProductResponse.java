package devJapb.Ecommerce.api.dto.responses;

public record SellerProductResponse(
        Long id,
        String name,
        String description,
        Double price,
        String tamanho,
        Integer stock,
        String imageName,
        Long category,
        Long store,
        Boolean promocao,
        Double precoPromocional,
        Integer avaliacao,
        Integer vendas,
        Boolean status
) {
}
