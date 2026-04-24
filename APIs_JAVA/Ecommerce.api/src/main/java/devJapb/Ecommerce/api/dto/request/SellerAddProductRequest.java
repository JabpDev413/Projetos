package devJapb.Ecommerce.api.dto.request;

public record SellerAddProductRequest(
        Long id,
        String image,
        String nome,
        String descricao,
        Double preco,
        String tamanho,
        String categoria,
        Boolean promocao,
        Integer estoque,
        Double precoPromocao,
        Boolean status
) {
}
