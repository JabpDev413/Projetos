package jabp_dev.Delivery.api.dto.request;

import java.math.BigDecimal;

public record GerarPixRequest(
        String descricao,
        BigDecimal valor
) {
}
