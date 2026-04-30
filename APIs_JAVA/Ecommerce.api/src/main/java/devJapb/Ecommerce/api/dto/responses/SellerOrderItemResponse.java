package devJapb.Ecommerce.api.dto.responses;

public record SellerOrderItemResponse(
        Long itemId,
        String productName,
        String productDescription,
        String productPrice,
        String tamanho,
        String image,
        String category
) {
}
