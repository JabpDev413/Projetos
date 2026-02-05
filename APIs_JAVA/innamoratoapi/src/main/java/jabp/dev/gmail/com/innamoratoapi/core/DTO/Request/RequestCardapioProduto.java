package jabp.dev.gmail.com.innamoratoapi.core.DTO.Request;

public record RequestCardapioProduto(
        Long idCardapio,
        Long idModalidade,
        String nome,
        Float  preco,
        String foto,
        String descricao,
        boolean ativo
) {
}
