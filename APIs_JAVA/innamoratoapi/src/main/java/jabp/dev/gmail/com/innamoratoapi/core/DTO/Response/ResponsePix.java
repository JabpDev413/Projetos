package jabp.dev.gmail.com.innamoratoapi.core.DTO.Response;

public record ResponsePix(
        String qrCodeBase64,
        String qrCode,
        Long paymentId
) {
}
