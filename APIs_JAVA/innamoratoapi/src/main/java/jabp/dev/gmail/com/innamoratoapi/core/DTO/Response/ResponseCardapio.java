package jabp.dev.gmail.com.innamoratoapi.core.DTO.Response;

public record ResponseCardapio(
        Long id,
        String nome,
        Long totalModalidade,
        Long totalprodutos
) {
}
