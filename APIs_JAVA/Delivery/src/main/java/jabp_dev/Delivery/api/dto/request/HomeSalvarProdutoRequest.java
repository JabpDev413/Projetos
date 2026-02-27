package jabp_dev.Delivery.api.dto.request;

public record HomeSalvarProdutoRequest(
        String nome,
        String descricao,
        Boolean ativo,
        String image,
        Double quantidade,
        Long categoria,
        Double preco,
        String um
) {
}
