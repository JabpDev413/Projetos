package devJapb.Ecommerce.api.dto.responses;

import java.util.List;

public record SellerOrderResponse(
        Long id,
        String orderNumber,
        String data,
        Double valueTotal,
        String status,
        String paymentMethod,
        String customerName,
        String customerAddress,
        List<SellerOrderItemResponse> orderItens

) {
}


