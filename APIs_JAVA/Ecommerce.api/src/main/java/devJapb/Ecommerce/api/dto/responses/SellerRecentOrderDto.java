package devJapb.Ecommerce.api.dto.responses;

public record SellerRecentOrderDto(
        String orderNumber,
        String status,
        String customerName,
        Double value
) {
}
