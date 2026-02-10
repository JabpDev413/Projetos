package jabp.dev.gmail.com.innamoratoapi.core.DTO.Response;

public record ResponseCardapioProduto(
        Long id,
        String nome,
        Float preco,
        String descricao,
        boolean ativo
) {
}
