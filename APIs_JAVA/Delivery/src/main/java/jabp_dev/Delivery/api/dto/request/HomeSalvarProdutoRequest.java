package jabp_dev.Delivery.api.dto.request;

public record HomeSalvarProdutoRequest(
        String foto,
        String nome,
        String descricao,
        Double preco,
        Double tamanho,
        String um,
        Long categoria,
        Boolean promocao,
        Double precoPromocional,
        Boolean ativo




) {
}
