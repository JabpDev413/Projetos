package jabp_dev.Delivery.api.dto.response;

import java.util.List;

public record CategoriaResponse(
        String categoria,
        String icone,
        List<ProdutoResponse> produtos
) {
}
