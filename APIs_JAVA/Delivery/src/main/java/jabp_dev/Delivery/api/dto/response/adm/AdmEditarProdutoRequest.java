package jabp_dev.Delivery.api.dto.response.adm;

public record AdmEditarProdutoRequest(
        Long id,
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
