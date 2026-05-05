package devJapb.Ecommerce.api.dto.responses;

public record SellerOrderDb(
        Long id,
        String orderNumber,
        String data,
        Double valueTotal,
        String status,
        String paymentMethod,
        String customerName,
        String customerAddress,
        String orderItens // JSON vindo como String via ::text
) {
}
