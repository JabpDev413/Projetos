package devJapb.Ecommerce.api.dto.responses;

import com.fasterxml.jackson.annotation.JsonProperty;

public record SellerOrderItemResponse(
        @JsonProperty("itemid")
        Long itemId,
        @JsonProperty("productname")
        String productName,
        @JsonProperty("productdescription")
        String productDescription,
        @JsonProperty("productprice")
        String productPrice, // O jackson converterá o número para String automaticamente
        String tamanho,      // Já está em minúsculo no JSON, não precisa de anotação
        String image,        // Já está em minúsculo no JSON
        String category
) {
}
