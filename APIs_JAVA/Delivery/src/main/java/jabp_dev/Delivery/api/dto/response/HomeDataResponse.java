package jabp_dev.Delivery.api.dto.response;

import java.util.List;
import java.util.Map;

public record HomeDataResponse(
        List<CategoriaResponse> produtosCategoria,
        List<PromocaoResponse> produtosPromocoes
) {
}

