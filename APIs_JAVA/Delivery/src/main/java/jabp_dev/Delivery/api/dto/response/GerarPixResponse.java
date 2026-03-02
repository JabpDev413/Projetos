package jabp_dev.Delivery.api.dto.response;

public record GerarPixResponse(
        String qrCodeBase64,
        String qrCode,
        Long paymentoId
) {
}
