package jabp_dev.Delivery.api.dto.response.adm;

public record ProdutosResponse(
        Long id,
        String nome,
        String descricao,
        String categoria,
        Double preco,
        Double precoPromocao,
        String um,
        Double quantidade,
        Boolean ativo,
        Boolean promocao
) {
}
