package jabp_dev.Delivery.api.dto.response;

public record ProdutoResponse(
        Long id,
        String nome,
        String descricao,
        Double preco,
        String foto
){}
