package jabp_dev.Delivery.api.dto.response.adm;

import java.util.List;

public record ProdutosCategoriasResponse(
        List<ProdutosResponse> produtos,
        List<CategoriasResponse> categorias
) {
}
