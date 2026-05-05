package devJapb.Ecommerce.api.dto.request;

public record SellerSendOrderRequest(
        Long orderId,
        String orderNumber
) {
}
