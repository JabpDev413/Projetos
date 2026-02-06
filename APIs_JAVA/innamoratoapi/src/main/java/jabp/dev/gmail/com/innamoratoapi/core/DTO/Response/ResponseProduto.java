package jabp.dev.gmail.com.innamoratoapi.core.DTO.Response;

public record ResponseProduto(
        Long idProduto,
        String nome,
        String descricao,
        Float preco
) {
}
